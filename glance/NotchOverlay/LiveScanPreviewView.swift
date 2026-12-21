//
//  LiveScanPreviewView.swift
//  glance
//
//  The lock-screen scan's live view: the camera feed inside the same four
//  corner brackets the still `unlockstatic.png` draws, a dashed target ring
//  showing how big a face has to be to count, and the distance hint below.
//
//  The feed is the scan's own capture session (`CameraPreviewView`, an
//  `AVCaptureVideoPreviewLayer`), so it costs no second camera stream and
//  never re-renders SwiftUI per frame — only hint changes do.
//

import SwiftUI
import AVFoundation

/// Proportions of the marker box, as fractions of its side, matched by eye
/// to `unlockstatic.png` so swapping between the still and the live view
/// doesn't make the brackets jump.
enum LiveScanMetrics {
    static let bracketLengthFraction: CGFloat = 0.24
    static let bracketCornerRadiusFraction: CGFloat = 0.14
    static let bracketLineWidthFraction: CGFloat = 0.055
    /// The feed sits this far inside the brackets.
    static let feedInsetFraction: CGFloat = 0.09
    static let feedCornerRadiusFraction: CGFloat = 0.12
    static let targetRingLineWidth: CGFloat = 1.5
    static let targetRingDash: [CGFloat] = [4, 4]
    static let targetRingIdleOpacity: Double = 0.45
    static let hintFontSize: CGFloat = 11
    static let hintMinimumScale: CGFloat = 0.8
    static let stateAnimationDuration: Double = 0.2
    /// Auto-framing: the face's width as a share of the box, and the most
    /// the preview will zoom to get there (beyond this the image is too
    /// soft to be worth enlarging).
    static let faceFillFraction: CGFloat = 0.5
    static let maxPreviewZoom: CGFloat = 3
    static let framingAnimationDuration: Double = 0.25
}

struct LiveScanPreviewView: View {
    let session: AVCaptureSession
    let guidance: ScanGuidance?
    /// Width / height of the analyzed frames; nil until the first frame.
    let frameAspect: CGFloat?
    /// The smallest face that counts, as a fraction of frame width
    /// (`FaceRecognitionPipeline.minimumProminentWidthFraction`); 0 hides
    /// the ring.
    let minimumFaceWidth: CGFloat
    /// Read here, not by the parent, so the per-frame framing updates
    /// re-render only this view.
    let controller: NotchOverlayController

    var body: some View {
        GeometryReader { proxy in
            let side = min(proxy.size.width, proxy.size.height)
            let feedSide = side * (1 - LiveScanMetrics.feedInsetFraction * 2)
            let framing = AutoFraming(
                faceBox: controller.liveFaceBox,
                frameAspect: frameAspect,
                feedSide: feedSide
            )
            ZStack {
                // The feed is laid out larger than the box and shifted so
                // the face sits in the middle at a readable size — a
                // display-only zoom; recognition samples the full-res
                // frame on its own (`FaceRecognitionPipeline`).
                CameraPreviewView(session: session)
                    .frame(width: framing.zoomedSide, height: framing.zoomedSide)
                    .offset(framing.offset)
                    .frame(width: feedSide, height: feedSide)
                    .clipShape(RoundedRectangle(
                        cornerRadius: feedSide * LiveScanMetrics.feedCornerRadiusFraction,
                        style: .continuous
                    ))
                    .animation(.easeOut(duration: LiveScanMetrics.framingAnimationDuration), value: framing)

                if let ringDiameter = targetRingDiameter(zoomedSide: framing.zoomedSide, feedSide: feedSide) {
                    Circle()
                        .stroke(
                            ringColor,
                            style: StrokeStyle(
                                lineWidth: LiveScanMetrics.targetRingLineWidth,
                                dash: LiveScanMetrics.targetRingDash
                            )
                        )
                        .frame(width: ringDiameter, height: ringDiameter)
                }

                ScanCornerBrackets()
                    .stroke(
                        bracketColor,
                        style: StrokeStyle(
                            lineWidth: side * LiveScanMetrics.bracketLineWidthFraction,
                            lineCap: .round
                        )
                    )
                    .frame(width: side, height: side)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
            .animation(.easeInOut(duration: LiveScanMetrics.stateAnimationDuration), value: guidance)
        }
    }

    /// The smallest face that counts, drawn at the size it appears in the
    /// (zoomed) feed. The preview aspect-fills a square, so the frame's
    /// shorter side spans the square and the longer one is cropped: a face
    /// `w` of frame width appears `w * max(aspect, 1)` of the square's
    /// width. Scaling with the zoom keeps the comparison honest — a face
    /// that's too far still looks smaller than the ring.
    private func targetRingDiameter(zoomedSide: CGFloat, feedSide: CGFloat) -> CGFloat? {
        guard let frameAspect, minimumFaceWidth > 0 else { return nil }
        let diameter = minimumFaceWidth * max(frameAspect, 1) * zoomedSide
        return diameter < feedSide ? diameter : nil
    }

    private var isWarning: Bool { guidance != nil }

    private var bracketColor: Color {
        isWarning ? GlanceTheme.statusWarning : GlanceTheme.accent
    }

    private var ringColor: Color {
        guidance?.isDistanceProblem == true
            ? GlanceTheme.statusWarning
            : Color.white.opacity(LiveScanMetrics.targetRingIdleOpacity)
    }
}

/// How far to zoom and shift the aspect-filled, mirrored preview so the
/// face fills `faceFillFraction` of the box. Pure geometry: given Vision's
/// normalized box (bottom-left origin, frame coordinates), it finds where
/// that box lands in a square of side `zoomedSide` and offsets the square
/// to bring it to the centre, never so far that the box shows past the
/// feed's edge.
struct AutoFraming: Equatable {
    let zoomedSide: CGFloat
    let offset: CGSize

    init(faceBox: CGRect?, frameAspect: CGFloat?, feedSide: CGFloat) {
        guard let faceBox, let frameAspect, frameAspect > 0, faceBox.width > 0 else {
            zoomedSide = feedSide
            offset = .zero
            return
        }
        // Aspect-fill stretch along each axis, relative to the square.
        let stretchX = max(frameAspect, 1)
        let stretchY = max(1 / frameAspect, 1)
        let zoom = min(
            max(LiveScanMetrics.faceFillFraction / (faceBox.width * stretchX), 1),
            LiveScanMetrics.maxPreviewZoom
        )
        let side = feedSide * zoom
        // Face centre relative to the zoomed square's centre, in points;
        // x is mirrored (the preview layer flips horizontally), y flips
        // from Vision's bottom-left origin to SwiftUI's top-left.
        let dx = (0.5 - faceBox.midX) * stretchX * side
        let dy = (0.5 - faceBox.midY) * stretchY * side
        let slack = (side - feedSide) / 2
        zoomedSide = side
        offset = CGSize(
            width: min(max(-dx, -slack), slack),
            height: min(max(-dy, -slack), slack)
        )
    }
}

/// The hint line under the marker box.
struct ScanGuidanceLabel: View {
    let guidance: ScanGuidance

    var body: some View {
        Text(guidance.message)
            .font(.system(size: LiveScanMetrics.hintFontSize, weight: .semibold))
            .foregroundStyle(guidance.isDistanceProblem ? GlanceTheme.statusWarning : GlanceTheme.textPrimary)
            .lineLimit(1)
            .minimumScaleFactor(LiveScanMetrics.hintMinimumScale)
            .id(guidance)
            .transition(.opacity)
    }
}

/// Four rounded corner brackets filling the rect — the "marker box".
struct ScanCornerBrackets: Shape {
    func path(in rect: CGRect) -> Path {
        let side = min(rect.width, rect.height)
        let length = side * LiveScanMetrics.bracketLengthFraction
        let radius = side * LiveScanMetrics.bracketCornerRadiusFraction
        // Inset by half the stroke so the outer edge stays inside `rect`.
        let box = rect.insetBy(
            dx: side * LiveScanMetrics.bracketLineWidthFraction / 2,
            dy: side * LiveScanMetrics.bracketLineWidthFraction / 2
        )
        var path = Path()

        // Top-left
        path.move(to: CGPoint(x: box.minX, y: box.minY + length))
        path.addLine(to: CGPoint(x: box.minX, y: box.minY + radius))
        path.addQuadCurve(to: CGPoint(x: box.minX + radius, y: box.minY), control: CGPoint(x: box.minX, y: box.minY))
        path.addLine(to: CGPoint(x: box.minX + length, y: box.minY))
        // Top-right
        path.move(to: CGPoint(x: box.maxX - length, y: box.minY))
        path.addLine(to: CGPoint(x: box.maxX - radius, y: box.minY))
        path.addQuadCurve(to: CGPoint(x: box.maxX, y: box.minY + radius), control: CGPoint(x: box.maxX, y: box.minY))
        path.addLine(to: CGPoint(x: box.maxX, y: box.minY + length))
        // Bottom-right
        path.move(to: CGPoint(x: box.maxX, y: box.maxY - length))
        path.addLine(to: CGPoint(x: box.maxX, y: box.maxY - radius))
        path.addQuadCurve(to: CGPoint(x: box.maxX - radius, y: box.maxY), control: CGPoint(x: box.maxX, y: box.maxY))
        path.addLine(to: CGPoint(x: box.maxX - length, y: box.maxY))
        // Bottom-left
        path.move(to: CGPoint(x: box.minX + length, y: box.maxY))
        path.addLine(to: CGPoint(x: box.minX + radius, y: box.maxY))
        path.addQuadCurve(to: CGPoint(x: box.minX, y: box.maxY - radius), control: CGPoint(x: box.minX, y: box.maxY))
        path.addLine(to: CGPoint(x: box.minX, y: box.maxY - length))

        return path
    }
}
