//
//  AwayLockBeep.swift
//  glance
//
//  The "beep beep" played in the last seconds before "Lock when you leave"
//  locks: someone reading or looking down doesn't see the notch warning,
//  but hears this and looks up — which the camera then sees.
//
//  Generated rather than `NSSound.beep()`: the system beep follows the
//  separate alert volume, which people often turn down to zero. This plays
//  at the Mac's normal output volume (and so stays silent when muted).
//

import AppKit

@MainActor
final class AwayLockBeep {
    private let sound = NSSound(data: AwayLockBeepWave.wavData())

    /// Returns whether the sound started, for the log.
    @discardableResult
    func play() -> Bool {
        guard let sound else { return false }
        sound.stop()
        return sound.play()
    }
}

/// Two short tones as an in-memory 16-bit mono WAV file.
nonisolated enum AwayLockBeepWave {
    private static let sampleRate = 44_100
    private static let frequency = 1_000.0
    private static let toneDuration = 0.12
    private static let gapDuration = 0.09
    private static let toneCount = 2
    private static let amplitude = 0.8
    /// Fade at each end of a tone, so it doesn't click.
    private static let fadeDuration = 0.005

    static func wavData() -> Data {
        let samples = self.samples()
        let bytesPerSample = MemoryLayout<Int16>.size
        let formatChunkSize = 16
        let headerSizeAfterRIFF = 36
        let dataSize = samples.count * bytesPerSample

        var data = Data()
        func append<T: FixedWidthInteger>(_ value: T) {
            withUnsafeBytes(of: value.littleEndian) { data.append(contentsOf: $0) }
        }
        data.append(contentsOf: "RIFF".utf8)
        append(UInt32(headerSizeAfterRIFF + dataSize))
        data.append(contentsOf: "WAVEfmt ".utf8)
        append(UInt32(formatChunkSize))
        append(UInt16(1)) // PCM
        append(UInt16(1)) // mono
        append(UInt32(sampleRate))
        append(UInt32(sampleRate * bytesPerSample))
        append(UInt16(bytesPerSample))
        append(UInt16(bytesPerSample * UInt8.bitWidth))
        data.append(contentsOf: "data".utf8)
        append(UInt32(dataSize))
        samples.forEach { append($0) }
        return data
    }

    private static func samples() -> [Int16] {
        let toneLength = Int(toneDuration * Double(sampleRate))
        let fadeLength = fadeDuration * Double(sampleRate)
        let tone = (0..<toneLength).map { index -> Int16 in
            let distanceToEdge = Double(min(index, toneLength - 1 - index))
            let envelope = min(distanceToEdge / fadeLength, 1)
            let phase = 2 * Double.pi * frequency * Double(index) / Double(sampleRate)
            return Int16(sin(phase) * envelope * amplitude * Double(Int16.max))
        }
        let gap = [Int16](repeating: 0, count: Int(gapDuration * Double(sampleRate)))
        return Array(repeatElement(tone, count: toneCount).joined(separator: gap))
    }
}
