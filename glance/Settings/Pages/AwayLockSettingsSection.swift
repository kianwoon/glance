//
//  AwayLockSettingsSection.swift
//  glance
//
//  The "Lock when you leave" section of the General page — see
//  `AwayLockPolicy.swift` for how the feature decides.
//

import SwiftUI

struct AwayLockSettingsSection: View {
    @Bindable private var settings = GlanceSettings.shared

    /// "Only me" needs someone to recognize.
    private var hasEnrolledFace: Bool {
        !FaceEnrollmentStore.shared.activeIdentities.isEmpty
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            SettingsSectionTitle(text: "Lock when you leave")
            SettingsGroup {
                SettingsRowContent(
                    title: "Lock my Mac when I leave",
                    subtitle: "After the keyboard and mouse sit idle, glance checks the camera and locks if you're gone.",
                    info: "The camera turns on for a few seconds only when you've been idle — not while you're working. A 10-second countdown shows in the notch first; touch the keyboard or mouse to cancel."
                ) {
                    GlanceToggle(isOn: $settings.awayLockEnabled)
                }
                SettingsGroupDivider()
                Group {
                    SettingsSteppedSliderRowContent(
                        title: "Check after idle for",
                        valueLabel: settings.awayLockIdleInterval.title,
                        index: Binding(
                            get: { settings.awayLockIdleInterval.sliderIndex },
                            set: { settings.awayLockIdleInterval = .from(sliderIndex: $0) }
                        ),
                        stopCount: AwayLockIdleInterval.allCases.count
                    )
                    SettingsGroupDivider()
                    SettingsSteppedSliderRowContent(
                        title: "Stay unlocked for",
                        valueLabel: settings.awayLockPresenceMode.title,
                        index: Binding(
                            get: { settings.awayLockPresenceMode.sliderIndex },
                            set: { newValue in
                                let mode = AwayLockPresenceMode.from(sliderIndex: newValue)
                                // "Only me" with nobody enrolled could never
                                // recognize anyone — keep it unselectable.
                                settings.awayLockPresenceMode = (mode == .onlyMe && !hasEnrolledFace) ? .anyFace : mode
                            }
                        ),
                        stopCount: AwayLockPresenceMode.allCases.count
                    )
                }
                .opacity(settings.awayLockEnabled ? 1 : 0.4)
                .disabled(!settings.awayLockEnabled)
            }
            if settings.awayLockEnabled {
                SettingsCaption(text: presenceCaption)
            }
        }
    }

    private var presenceCaption: String {
        switch settings.awayLockPresenceMode {
        case .anyFace:
            return hasEnrolledFace
                ? "Any face in view keeps your Mac unlocked."
                : "Any face in view keeps your Mac unlocked. Add your face to use \"Only me\"."
        case .onlyMe:
            return "Locks if someone else is at your Mac. If recognition misses you, it may lock while you're there."
        }
    }
}
