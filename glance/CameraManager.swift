//
//  CameraManager.swift
//  glance
//
//  Milestone A: owns the AVCaptureSession and publishes the newest camera
//  frame as a CGImage. Runs entirely on-device — no network involved.
//

@preconcurrency import AVFoundation
import CoreImage
import Observation
import os

enum CameraPermission {
    case notDetermined
    case granted
    case denied
}

/// The newest camera frame, in both the downscaled form Vision detection
/// runs on and the native-resolution source it was derived from. `source`
/// is a `CIImage` — Core Image's lazy recipe representation, not rendered
/// pixels — but it wraps the capture `CVPixelBuffer`, which it retains from
/// AVFoundation's small buffer pool. Keep frames short-lived: only the latest
/// frame (`CameraManager.currentFrame`) and any in-flight recognition should
/// hold one, or the pool starves and capture stalls. Pixels are only rendered
/// when something calls `CameraManager.renderCrop`.
struct CameraFrame {
    let id: UInt64
    let image: CGImage
    let source: CIImage
    let sourceSize: CGSize
}

@Observable
@MainActor
final class CameraManager: NSObject {
    private(set) var permission: CameraPermission = .notDetermined
    private(set) var isRunning: Bool = false
    private(set) var currentFrame: CameraFrame?
    private(set) var errorMessage: String?

    /// Exposed read-only so `CameraPreviewView` can attach an
    /// `AVCaptureVideoPreviewLayer` to the same session this manager drives.
    let session = AVCaptureSession()
    private let videoOutput = AVCaptureVideoDataOutput()
    private let sessionQueue = DispatchQueue(label: "com.jonathan.glance.camera.session")

    /// Handed to the delegate outside the actor; only ever touched via `Task { @MainActor ... }`.
    private let framePublisher = FramePublisher()

    /// Bumped by every `start()` and `stop()`. Frames are stamped with the
    /// generation the publisher was told at capture time, and `publish`
    /// drops any whose stamp is stale, so a `Task` queued before `stop()`
    /// can't land afterwards and seed the next scan with an old image.
    private var captureGeneration = 0
    private nonisolated static let log = Logger(subsystem: "com.jonathan.glance", category: "camera")

    private static let minimumCaptureFrameRate: Float64 = 24
    private static let maximumCaptureLongEdge: Int32 = 1920
    private static let cameraStartFailureMessage = "Camera couldn't start — it may be in use by another app."
    private static let cameraInterruptedMessage = "Camera was interrupted — it may be in use by another app."
    private static let cameraNoDeviceMessage = "No camera device found."

    /// Notification observer tokens; removed in `deinit`.
    private nonisolated(unsafe) var notificationObservers: [NSObjectProtocol] = []

    override init() {
        super.init()
        framePublisher.owner = self
        observeSessionFailures()
    }

    deinit {
        for observer in notificationObservers {
            NotificationCenter.default.removeObserver(observer)
        }
    }

    /// Runtime errors and interruptions stop the session without going
    /// through `start()`/`stop()`; surface them so a scan reports a camera
    /// problem instead of waiting out the window as "No face detected."
    private func observeSessionFailures() {
        let center = NotificationCenter.default
        let runtimeError = center.addObserver(
            forName: AVCaptureSession.runtimeErrorNotification, object: session, queue: .main
        ) { [weak self] note in
            let detail = (note.userInfo?[AVCaptureSessionErrorKey] as? NSError)?.localizedDescription
            MainActor.assumeIsolated {
                self?.handleSessionFailure(
                    "Camera stopped unexpectedly" + (detail.map { ": \($0)" } ?? ".")
                )
            }
        }
        let interrupted = center.addObserver(
            forName: AVCaptureSession.wasInterruptedNotification, object: session, queue: .main
        ) { [weak self] _ in
            MainActor.assumeIsolated {
                self?.handleSessionFailure(Self.cameraInterruptedMessage)
            }
        }
        notificationObservers = [runtimeError, interrupted]
    }

    private func handleSessionFailure(_ message: String) {
        errorMessage = message
        isRunning = false
    }

    func start() async {
        let status = AVCaptureDevice.authorizationStatus(for: .video)
        switch status {
        case .authorized:
            permission = .granted
        case .notDetermined:
            let granted = await AVCaptureDevice.requestAccess(for: .video)
            permission = granted ? .granted : .denied
        default:
            permission = .denied
        }

        guard permission == .granted else {
            errorMessage = "Camera access not granted (status: \(describe(status))). " +
                (status == .restricted
                    ? "macOS reports this as *restricted* — not a simple user denial. This usually means Screen Time content restrictions or an MDM/profile policy is blocking camera access for this app; toggling it in System Settings > Privacy & Security > Camera won't help until that restriction is lifted."
                    : "Enable it in System Settings > Privacy & Security > Camera. If glance isn't listed there, quit the app, run `tccutil reset Camera com.jonathan.glance` in Terminal, then relaunch so macOS asks again.")
            return
        }

        errorMessage = nil
        captureGeneration &+= 1
        let generation = captureGeneration
        framePublisher.setGeneration(generation)
        currentFrame = nil

        // Resolved here because the catalog reads MainActor settings.
        let device = CameraDeviceCatalog.resolvedDevice()
        let result: SessionStartResult = await withCheckedContinuation { continuation in
            sessionQueue.async { [self] in
                var failure = reconfigureSession(for: device)
                if !session.isRunning {
                    session.startRunning()
                }
                let running = session.isRunning
                if !running, failure == nil {
                    failure = Self.cameraStartFailureMessage
                }
                continuation.resume(returning: SessionStartResult(isRunning: running, errorMessage: failure))
            }
        }

        // A stop() (or newer start()) during the await owns the state now.
        guard generation == captureGeneration else { return }
        isRunning = result.isRunning
        if let message = result.errorMessage {
            errorMessage = message
        }
    }

    func stop() {
        captureGeneration &+= 1
        framePublisher.setGeneration(captureGeneration)
        sessionQueue.async { [session] in
            if session.isRunning {
                session.stopRunning()
            }
        }
        isRunning = false
        currentFrame = nil
    }

    private struct SessionStartResult: Sendable {
        let isRunning: Bool
        let errorMessage: String?
    }

    private func describe(_ status: AVAuthorizationStatus) -> String {
        switch status {
        case .notDetermined: return "notDetermined"
        case .restricted: return "restricted"
        case .denied: return "denied"
        case .authorized: return "authorized"
        @unknown default: return "unknown(\(status.rawValue))"
        }
    }

    /// Session configuration state. Only touched on `sessionQueue`, so
    /// begin/commitConfiguration never races start/stopRunning.
    private nonisolated(unsafe) var isConfigured = false
    private nonisolated(unsafe) var currentInput: AVCaptureDeviceInput?

    /// Runs on `sessionQueue`. Returns an error message to surface, if any.
    private nonisolated func reconfigureSession(for device: AVCaptureDevice?) -> String? {
        configureSessionIfNeeded()
        return reconcileDevice(device)
    }

    private nonisolated func configureSessionIfNeeded() {
        guard !isConfigured else { return }
        isConfigured = true

        session.beginConfiguration()
        // `.high` is only the baseline preset — a relative "good enough for
        // video" level that several webcams/Continuity Camera resolve well
        // below their real maximum. The device's `activeFormat` is then set
        // explicitly in `selectCaptureFormat` once the input is attached,
        // which is what actually picks the capture resolution.
        session.sessionPreset = .high

        videoOutput.videoSettings = [kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA]
        videoOutput.alwaysDiscardsLateVideoFrames = true
        videoOutput.setSampleBufferDelegate(framePublisher, queue: sessionQueue)
        if session.canAddOutput(videoOutput) {
            session.addOutput(videoOutput)
        }

        session.commitConfiguration()
    }

    /// Attaches whatever `CameraDeviceCatalog` currently resolves to,
    /// replacing the existing input if the user's camera preference changed
    /// in Settings since this session was last configured. Called on every
    /// `start()` (not just the first), so switching the preferred camera
    /// takes effect the next time a scan starts rather than needing an app
    /// restart. A no-op if the resolved device hasn't changed.
    private nonisolated func reconcileDevice(_ device: AVCaptureDevice?) -> String? {
        guard let device else { return Self.cameraNoDeviceMessage }
        guard device.uniqueID != currentInput?.device.uniqueID else { return nil }

        var failure: String?
        session.beginConfiguration()
        if let currentInput {
            session.removeInput(currentInput)
        }
        if let input = try? AVCaptureDeviceInput(device: device), session.canAddInput(input) {
            session.addInput(input)
            currentInput = input
            // Non-fatal: the device still captures in its default format,
            // so a failed format lock is logged rather than aborting a scan.
            if let formatIssue = selectCaptureFormat(for: device) {
                Self.log.error("\(formatIssue, privacy: .public)")
            }
        } else {
            currentInput = nil
            failure = Self.cameraNoDeviceMessage
        }
        session.commitConfiguration()
        return failure
    }

    /// Locks the device onto the highest-resolution capture format that still
    /// delivers at least `minimumCaptureFrameRate` fps and whose long edge is
    /// at most `maximumCaptureLongEdge`; some webcams' top-resolution format
    /// runs at 15fps or less, which starves the liveness window. If no format
    /// qualifies, falls back to the plain highest-resolution format. The
    /// *working* frame Vision runs on is downscaled to
    /// `FramePublisher.maxLongEdge` right after capture, so this only changes
    /// what `CameraFrame.source` (and therefore `renderCrop`) has to work with.
    /// Returns an error message on failure.
    private nonisolated func selectCaptureFormat(for device: AVCaptureDevice) -> String? {
        func pixelCount(_ format: AVCaptureDevice.Format) -> Int {
            let dimensions = CMVideoFormatDescriptionGetDimensions(format.formatDescription)
            return Int(dimensions.width) * Int(dimensions.height)
        }
        let qualifying = device.formats.filter { format in
            let dimensions = CMVideoFormatDescriptionGetDimensions(format.formatDescription)
            let fastEnough = format.videoSupportedFrameRateRanges.contains {
                $0.maxFrameRate >= Self.minimumCaptureFrameRate
            }
            return fastEnough && max(dimensions.width, dimensions.height) <= Self.maximumCaptureLongEdge
        }
        let candidates = qualifying.isEmpty ? device.formats : qualifying
        guard let best = candidates.max(by: { pixelCount($0) < pixelCount($1) }) else { return nil }
        do {
            try device.lockForConfiguration()
            device.activeFormat = best
            device.unlockForConfiguration()
            return nil
        } catch {
            return "Couldn't select the camera's capture format: \(error.localizedDescription)"
        }
    }

    fileprivate func publish(frame: CameraFrame, generation: Int) {
        guard isRunning, generation == captureGeneration else { return }
        currentFrame = frame
    }

    /// Renders a native-resolution crop of `imageRect` (in `frame.image`'s
    /// top-left/y-down pixel space — the same space as `DetectedFace
    /// .boundingBox`) from the undownscaled `frame.source`. Used by spoof-cue
    /// extraction, which needs pixel detail the 640px working frame throws
    /// away (screen texture, moiré, gloss). `nonisolated` and `static` so it
    /// can be called from the same background tasks that already do
    /// Vision/recognition work, without hopping back to the main actor.
    nonisolated static func renderCrop(from frame: CameraFrame, imageRect: CGRect, maxEdge: CGFloat = 448) -> CGImage? {
        let workingWidth = CGFloat(frame.image.width)
        let workingHeight = CGFloat(frame.image.height)
        guard workingWidth > 0, workingHeight > 0 else { return nil }
        let scaleX = frame.sourceSize.width / workingWidth
        let scaleY = frame.sourceSize.height / workingHeight

        // Expand ~1.3x for context around the face — device edges/bezels
        // sit just outside a tight face box, and the extra margin gives the
        // texture/moiré cues real surrounding pixels to sample.
        let expanded = imageRect.insetBy(dx: -imageRect.width * 0.15, dy: -imageRect.height * 0.15)

        // `imageRect` is top-left/y-down (matching `DetectedFace
        // .boundingBox`); Core Image's coordinate space is bottom-left/y-up.
        // Same flip as `FaceDetector.convertToImageSpace`, applied in reverse.
        let nativeX = expanded.origin.x * scaleX
        let nativeWidth = expanded.width * scaleX
        let nativeHeight = expanded.height * scaleY
        let nativeY = frame.sourceSize.height - (expanded.origin.y + expanded.height) * scaleY
        var nativeRect = CGRect(x: nativeX, y: nativeY, width: nativeWidth, height: nativeHeight)

        let sourceExtent = CGRect(origin: .zero, size: frame.sourceSize)
        nativeRect = nativeRect.intersection(sourceExtent)
        guard !nativeRect.isEmpty else { return nil }

        var cropped = frame.source.cropped(to: nativeRect)
            .transformed(by: CGAffineTransform(translationX: -nativeRect.minX, y: -nativeRect.minY))
        let longEdge = max(nativeRect.width, nativeRect.height)
        if longEdge > maxEdge {
            let scale = maxEdge / longEdge
            cropped = cropped.transformed(by: CGAffineTransform(scaleX: scale, y: scale))
        }

        return cropRenderContext.createCGImage(cropped, from: cropped.extent)
    }

    /// Shared across calls — a `CIContext` is expensive to create and safe
    /// to reuse concurrently (it's `Sendable`). `nonisolated`: a `static
    /// let` on this `@MainActor` class is otherwise itself main-actor-
    /// isolated by default, which `renderCrop` (deliberately `nonisolated`
    /// so it can run from the background tasks that already do Vision/
    /// recognition work) can't touch.
    private nonisolated static let cropRenderContext = CIContext()

    /// Sample-buffer callbacks arrive on `sessionQueue`, off the main actor.
    /// This tiny delegate does the CGImage conversion there, then hops back
    /// to the MainActor-isolated manager to publish the result.
    private nonisolated final class FramePublisher: NSObject, AVCaptureVideoDataOutputSampleBufferDelegate {
        weak var owner: CameraManager?
        private let ciContext = CIContext()
        /// Detection/embedding only ever need a modest-resolution frame —
        /// running Vision on the full sensor resolution (often 1080p+) is
        /// pure waste. This only affects the `image` half of `CameraFrame`
        /// (used for detection); the live preview renders from the capture
        /// session directly via `AVCaptureVideoPreviewLayer` and is
        /// unaffected. The undownscaled `source` is kept alongside it for
        /// callers that need native-resolution pixels (see `renderCrop`).
        private let maxLongEdge: CGFloat = 640
        private var nextFrameID: UInt64 = 0
        /// Generation told to us by `CameraManager.start()`/`stop()`; read on
        /// the capture queue, written on the main actor.
        private let generation = OSAllocatedUnfairLock<Int>(initialState: 0)

        func setGeneration(_ value: Int) {
            generation.withLock { $0 = value }
        }

        func captureOutput(
            _ output: AVCaptureOutput,
            didOutput sampleBuffer: CMSampleBuffer,
            from connection: AVCaptureConnection
        ) {
            guard let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
            let sourceImage = CIImage(cvPixelBuffer: pixelBuffer)
            let sourceExtent = sourceImage.extent
            var ciImage = sourceImage
            let longEdge = max(ciImage.extent.width, ciImage.extent.height)
            if longEdge > maxLongEdge {
                let scale = maxLongEdge / longEdge
                ciImage = ciImage.transformed(by: CGAffineTransform(scaleX: scale, y: scale))
            }
            guard let cgImage = ciContext.createCGImage(ciImage, from: ciImage.extent) else { return }

            nextFrameID &+= 1
            let frame = CameraFrame(
                id: nextFrameID,
                image: cgImage,
                source: sourceImage,
                sourceSize: sourceExtent.size
            )

            let frameGeneration = generation.withLock { $0 }
            Task { @MainActor [weak owner] in
                owner?.publish(frame: frame, generation: frameGeneration)
            }
        }
    }
}
