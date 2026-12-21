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
}

struct LiveScanPreviewView: View {
    let session: AVCaptureSession
    let guidance: ScanGuidance?
    /// Width / height of the analyzed frames; nil until the first frame.
    let frameAspect: CGFloat?
    /// `FaceRecognitionPipeline.minimumProminentFaceWidth` — a fraction of
    /// frame width.
    let minimumFaceWidth: CGFloat

    var body: some View {
        GeometryReader { proxy in
            let side = min(proxy.size.width, proxy.size.height)
            let feedSide = side * (1 - LiveScanMetrics.feedInsetFraction * 2)
            ZStack {
                CameraPreviewView(session: session)
                    .frame(width: feedSide, height: feedSide)
                    .clipShape(RoundedRectangle(
                        cornerRadius: feedSide * LiveScanMetrics.feedCornerRadiusFraction,
                        style: .continuous
                    ))

                if let ringDiameter = targetRingDiameter(feedSide: feedSide) {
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
    /// feed. The preview aspect-fills a square, so the frame's shorter side
    /// spans the square and the longer one is cropped: a face `w` of frame
    /// width appears `w * max(aspect, 1)` of the square's width.
    private func targetRingDiameter(feedSide: CGFloat) -> CGFloat? {
        guard let frameAspect, minimumFaceWidth > 0 else { return nil }
        let diameter = minimumFaceWidth * max(frameAspect, 1) * feedSide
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
