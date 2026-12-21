//
//  CameraFrame.swift
//  glance
//
//  One captured frame, and the native-resolution "detail" crops cut from
//  it. Kept out of CameraManager.swift (which drags in AVFoundation session
//  management and app settings) so `tools/face_detail_selftest.swift` can
//  compile these exact types standalone and check the crop geometry.
//

import CoreGraphics
import CoreImage

/// The newest camera frame, in both the downscaled form Vision detection
/// runs on and the native-resolution source it was derived from. `source`
/// is a `CIImage` — Core Image's lazy recipe representation, not rendered
/// pixels — but it wraps the capture `CVPixelBuffer`, which it retains from
/// AVFoundation's small buffer pool. Keep frames short-lived: only the latest
/// frame (`CameraManager.currentFrame`) and any in-flight recognition should
/// hold one, or the pool starves and capture stalls. Pixels are only rendered
/// when something calls `renderDetail` (or `CameraManager.renderCrop`).
struct CameraFrame {
    let id: UInt64
    let image: CGImage
    let source: CIImage
    let sourceSize: CGSize
}

/// A sharp crop from a frame's native-resolution `source`, plus the region
/// of the downscaled working `image` it covers (top-left/y-down pixels).
nonisolated struct FaceDetailCrop {
    let image: CGImage
    let workingRect: CGRect

    /// Maps a point in working-frame pixels into `image`'s pixels.
    func map(_ point: CGPoint) -> CGPoint {
        CGPoint(
            x: (point.x - workingRect.minX) * CGFloat(image.width) / workingRect.width,
            y: (point.y - workingRect.minY) * CGFloat(image.height) / workingRect.height
        )
    }
}

extension CameraFrame {
    /// Renders `imageRect` (in `image`'s top-left/y-down pixel space — the
    /// same space as `DetectedFace.boundingBox`) grown by `marginFraction`
    /// of its size on each side, from the undownscaled `source`, at most
    /// `maxEdge` on its long edge. Also returns the region the crop actually
    /// covers in `image`'s pixel space (after clipping to the frame), so
    /// geometry measured on the working frame — landmarks, boxes — can be
    /// mapped into the sharper crop. This is how recognition "zooms in": the
    /// detail was always in the capture, the 640px working frame just threw
    /// it away. `nonisolated` so the background recognition tasks can call it.
    nonisolated func renderDetail(around imageRect: CGRect, marginFraction: CGFloat, maxEdge: CGFloat) -> FaceDetailCrop? {
        let workingWidth = CGFloat(image.width)
        let workingHeight = CGFloat(image.height)
        guard workingWidth > 0, workingHeight > 0 else { return nil }
        let scaleX = sourceSize.width / workingWidth
        let scaleY = sourceSize.height / workingHeight

        let expanded = imageRect.insetBy(dx: -imageRect.width * marginFraction, dy: -imageRect.height * marginFraction)

        // `imageRect` is top-left/y-down; Core Image's coordinate space is
        // bottom-left/y-up. Same flip as `FaceDetector.convertToImageSpace`,
        // applied in reverse.
        let nativeX = expanded.origin.x * scaleX
        let nativeWidth = expanded.width * scaleX
        let nativeHeight = expanded.height * scaleY
        let nativeY = sourceSize.height - (expanded.origin.y + expanded.height) * scaleY
        var nativeRect = CGRect(x: nativeX, y: nativeY, width: nativeWidth, height: nativeHeight)

        nativeRect = nativeRect.intersection(CGRect(origin: .zero, size: sourceSize))
        guard !nativeRect.isEmpty else { return nil }

        var cropped = source.cropped(to: nativeRect)
            .transformed(by: CGAffineTransform(translationX: -nativeRect.minX, y: -nativeRect.minY))
        let longEdge = max(nativeRect.width, nativeRect.height)
        if longEdge > maxEdge {
            let scale = maxEdge / longEdge
            cropped = cropped.transformed(by: CGAffineTransform(scaleX: scale, y: scale))
        }

        guard let rendered = Self.detailRenderContext.createCGImage(cropped, from: cropped.extent) else { return nil }
        // The clipped native rect, back in working-frame top-left/y-down
        // pixels — the exact region `rendered` shows.
        let workingRect = CGRect(
            x: nativeRect.minX / scaleX,
            y: (sourceSize.height - nativeRect.maxY) / scaleY,
            width: nativeRect.width / scaleX,
            height: nativeRect.height / scaleY
        )
        return FaceDetailCrop(image: rendered, workingRect: workingRect)
    }

    /// Shared across calls — a `CIContext` is expensive to create and safe
    /// to reuse concurrently.
    private nonisolated static let detailRenderContext = CIContext()
}
