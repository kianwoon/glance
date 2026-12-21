//
//  AwayLockCountdownView.swift
//  glance
//
//  The notch panel shown before "Lock when you leave" locks the screen.
//

import SwiftUI

struct AwayLockCountdownView: View {
    let countdown: AwayLockCountdown
    /// Space to leave at the top for the physical notch (notch style).
    let topInset: CGFloat

    var body: some View {
        HStack(spacing: NotchGeometry.awayCountdownSpacing) {
            Image(systemName: "lock.fill")
                .font(.system(size: NotchGeometry.awayCountdownIconSize, weight: .semibold))
                .foregroundStyle(GlanceTheme.statusWarning)
            VStack(alignment: .leading, spacing: 2) {
                Text("Locking in \(countdown.secondsRemaining)s")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(.white)
                    .monospacedDigit()
                    .contentTransition(.numericText(countsDown: true))
                    .animation(.default, value: countdown.secondsRemaining)
                Text("Move the mouse to stay unlocked")
                    .font(.system(size: 11))
                    .foregroundStyle(.white.opacity(0.6))
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, NotchGeometry.awayCountdownHorizontalInset)
        .padding(.top, topInset)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
