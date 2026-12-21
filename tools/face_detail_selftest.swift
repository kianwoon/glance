//
//  face_detail_selftest.swift
//  glance (tools)
//
//  Offline, camera-free checks for the unlock scan's new geometry. The
//  project has no test target, so this compiles standalone against the
//  real files:
//
//      swiftc -O -parse-as-library -o /tmp/face_detail_selftest \
//        glance/CameraFrame.swift \
//        glance/FaceDetector.swift \
//        glance/ScanGuidance.swift \
//        tools/face_detail_selftest.swift \
//      && /tmp/face_detail_selftest
//
//  1. `CameraFrame.renderDetail` + `FaceDetailCrop.map`: a bright dot is
//     drawn at a known spot in a synthetic 1920x1080 "native" frame; the
//     640x360 working frame is derived from it the way the camera does. A
//     point measured on the working frame must land on the dot inside the
//     detail crop — plain, downscaled (`maxEdge` smaller than the crop) and
//     clipped at the frame edge. This is the mapping face alignment relies
//     on; if it were off, recognition would warp the wrong pixels.
//  2. `ScanFrameReading`: no face / too far / too close / off-centre /
//     usable, from synthetic Vision boxes.
//  3. `ScanGuidanceTracker`: a hint appears only after it holds for the
//     settle interval, and a single stray frame doesn't flip it.
//

import CoreGraphics
import CoreImage
import Foundation

var failures = 0
func check(_ condition: Bool, _ message: String) {
    if condition {
        print("  ok   \(message)")
    } else {
        failures += 1
        print("  FAIL \(message)")
    }
}

// MARK: - Pixel helpers

func makeContext(width: Int, height: Int) -> CGContext {
    CGContext(
        data: nil, width: width, height: height,
        bitsPerComponent: 8, bytesPerRow: 0,
        space: CGColorSpaceCreateDeviceRGB(),
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
    )!
}

/// Brightness (0...255) of the pixel at a top-left/y-down point.
func brightness(of image: CGImage, at point: CGPoint) -> Int {
    let context = makeContext(width: image.width, height: image.height)
    context.draw(image, in: CGRect(x: 0, y: 0, width: image.width, height: image.height))
    let x = min(max(Int(point.x), 0), image.width - 1)
    let y = min(max(Int(point.y), 0), image.height - 1)
    let data = context.data!.assumingMemoryBound(to: UInt8.self)
    let offset = y * context.bytesPerRow + x * 4
    return (Int(data[offset]) + Int(data[offset + 1]) + Int(data[offset + 2])) / 3
}

let nativeSize = CGSize(width: 1920, height: 1080)
let workingScale: CGFloat = 3 // 1920 -> 640, as FramePublisher's 640px long edge does
let dotRadius: CGFloat = 6

/// A native frame with one white dot at `nativeDot` (top-left/y-down).
func makeFrame(nativeDot: CGPoint) -> CameraFrame {
    let native = makeContext(width: Int(nativeSize.width), height: Int(nativeSize.height))
    native.setFillColor(CGColor(red: 0, green: 0, blue: 0, alpha: 1))
    native.fill(CGRect(origin: .zero, size: nativeSize))
    native.setFillColor(CGColor(red: 1, green: 1, blue: 1, alpha: 1))
    // CGContext is bottom-left/y-up.
    native.fillEllipse(in: CGRect(
        x: nativeDot.x - dotRadius, y: nativeSize.height - nativeDot.y - dotRadius,
        width: dotRadius * 2, height: dotRadius * 2
    ))
    let nativeImage = native.makeImage()!

    let workingSize = CGSize(width: nativeSize.width / workingScale, height: nativeSize.height / workingScale)
    let working = makeContext(width: Int(workingSize.width), height: Int(workingSize.height))
    working.interpolationQuality = .high
    working.draw(nativeImage, in: CGRect(origin: .zero, size: workingSize))

    return CameraFrame(id: 1, image: working.makeImage()!, source: CIImage(cgImage: nativeImage), sourceSize: nativeSize)
}

func checkMapping(_ name: String, nativeDot: CGPoint, boxSide: CGFloat, marginFraction: CGFloat, maxEdge: CGFloat) {
    let frame = makeFrame(nativeDot: nativeDot)
    let workingDot = CGPoint(x: nativeDot.x / workingScale, y: nativeDot.y / workingScale)
    let box = CGRect(x: workingDot.x - boxSide / 2, y: workingDot.y - boxSide / 2, width: boxSide, height: boxSide)
    guard let detail = frame.renderDetail(around: box, marginFraction: marginFraction, maxEdge: maxEdge) else {
        check(false, "\(name): renderDetail returned nil")
        return
    }
    let mapped = detail.map(workingDot)
    let onDot = brightness(of: detail.image, at: mapped)
    // Well clear of the dot, scaled into crop pixels.
    let cropPerWorking = CGFloat(detail.image.width) / detail.workingRect.width
    let awayDistance = dotRadius * 3 / workingScale * cropPerWorking
    let away = CGPoint(x: mapped.x + awayDistance, y: mapped.y + awayDistance)
    let offDot = brightness(of: detail.image, at: away)
    check(onDot > 200, "\(name): mapped point lands on the dot (brightness \(onDot), crop \(detail.image.width)x\(detail.image.height))")
    check(offDot < 60, "\(name): a point beside it is background (brightness \(offDot))")
    check(CGFloat(max(detail.image.width, detail.image.height)) <= maxEdge + 1, "\(name): crop respects maxEdge \(Int(maxEdge))")
}

// Wrapped in `@main`: with several files on the `swiftc` line, top-level
// statements are only allowed in a file named main.swift.
@main
enum FaceDetailSelfTest {
static func main() {
print("1. Detail crop mapping")
checkMapping("centre", nativeDot: CGPoint(x: 1200, y: 300), boxSide: 60, marginFraction: 0.5, maxEdge: 448)
checkMapping("downscaled", nativeDot: CGPoint(x: 700, y: 650), boxSide: 150, marginFraction: 0.5, maxEdge: 120)
checkMapping("clipped at edge", nativeDot: CGPoint(x: 20, y: 1060), boxSide: 60, marginFraction: 0.5, maxEdge: 448)
// The crop must carry more pixels per working pixel than the working frame
// itself whenever the native source is larger — that's the whole point.
do {
    let frame = makeFrame(nativeDot: CGPoint(x: 960, y: 540))
    let box = CGRect(x: 300, y: 160, width: 40, height: 40)
    let detail = frame.renderDetail(around: box, marginFraction: 0.5, maxEdge: 448)!
    let density = CGFloat(detail.image.width) / detail.workingRect.width
    check(abs(density - workingScale) < 0.05, "small face: crop has \(String(format: "%.2f", density))x the working frame's pixels")
}

// MARK: - ScanFrameReading

func face(_ box: CGRect) -> DetectedFace {
    DetectedFace(
        boundingBox: .zero, normalizedBoundingBox: box, quality: nil,
        yaw: nil, roll: nil, pitch: nil, landmarks: nil, imageSize: nativeSize
    )
}

print("2. Frame reading")
let inside = face(CGRect(x: 0.4, y: 0.3, width: 0.25, height: 0.4))
check(ScanFrameReading(faces: [], selected: nil) == .noFace, "no faces -> noFace")
check(ScanFrameReading(faces: [face(CGRect(x: 0.4, y: 0.4, width: 0.12, height: 0.2))], selected: nil)
      == .tooFar(largestWidth: 0.12), "faces but none selected -> tooFar with widest width")
check(ScanFrameReading(faces: [inside], selected: inside) == .usable, "face inside frame -> usable")
let tall = face(CGRect(x: 0.3, y: -0.1, width: 0.4, height: 1.2))
check(ScanFrameReading(faces: [tall], selected: tall) == .tooClose, "face past top and bottom -> tooClose")
let leftEdge = face(CGRect(x: -0.05, y: 0.3, width: 0.3, height: 0.4))
check(ScanFrameReading(faces: [leftEdge], selected: leftEdge) == .offCenter, "face past one edge -> offCenter")

// MARK: - ScanGuidanceTracker

print("3. Hint debounce")
var tracker = ScanGuidanceTracker(settleInterval: 0.8)
let t0 = Date(timeIntervalSinceReferenceDate: 0)
_ = tracker.observe(.tooFar(largestWidth: 0.1), at: t0)
check(tracker.displayed == nil, "a fresh reading is not shown immediately")
_ = tracker.observe(.tooFar(largestWidth: 0.1), at: t0.addingTimeInterval(0.5))
check(tracker.displayed == nil, "still hidden before the settle interval")
let changed = tracker.observe(.tooFar(largestWidth: 0.1), at: t0.addingTimeInterval(0.9))
check(changed && tracker.displayed == .moveCloser, "shown once it has held for the interval")
_ = tracker.observe(.usable, at: t0.addingTimeInterval(1.0))
_ = tracker.observe(.tooFar(largestWidth: 0.1), at: t0.addingTimeInterval(1.1))
check(tracker.displayed == .moveCloser, "one stray usable frame does not clear it")
_ = tracker.observe(.usable, at: t0.addingTimeInterval(1.2))
_ = tracker.observe(.usable, at: t0.addingTimeInterval(2.1))
check(tracker.displayed == nil, "clears after usable frames hold for the interval")

print(failures == 0 ? "PASS" : "FAILED: \(failures)")
exit(failures == 0 ? 0 : 1)
}
}
