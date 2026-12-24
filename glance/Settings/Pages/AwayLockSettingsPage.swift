//
//  AwayLockSettingsPage.swift
//  glance
//
//  The "Lock when you leave" page — see `AwayLockPolicy.swift` for how the
//  feature decides. Its choices only appear while the feature is on.
//

import SwiftUI

struct AwayLockSettingsPage: View {
    @Bindable private var settings = GlanceSettings.shared

    /// "Only me" needs someone to recognize.
    private var hasEnrolledFace: Bool {
        !FaceEnrollmentStore.shared.activeIdentities.isEmpty
    }

    var body: some View {
        SettingsGroup {
            SettingsRowContent(
                title: "Lock my Mac when I leave",
                subtitle: "After the keyboard and mouse sit idle, glance checks the camera and locks if you're gone.",
                info: "The camera turns on only when you've been idle — not while you're working. If it can't find you, glance tries your Mac's other cameras and takes a longer look before warning you. Then a 10-second countdown shows in the notch first and beeps at the end; look at the camera or touch the keyboard or mouse to cancel."
            ) {
                GlanceToggle(isOn: $settings.awayLockEnabled)
            }
            if settings.awayLockEnabled {
                SettingsGroupDivider()
                SettingsSegmentedRowContent(
                    title: "Check after idle for",
                    options: AwayLockIdleInterval.allCases,
                    selection: $settings.awayLockIdleInterval,
                    label: \.title
                )
                SettingsGroupDivider()
                SettingsSegmentedRowContent(
                    title: "Stay unlocked for",
                    options: AwayLockPresenceMode.allCases,
                    selection: Binding(
                        get: { settings.awayLockPresenceMode },
                        set: { mode in
                            // "Only me" with nobody enrolled could never
                            // recognize anyone — keep it unselectable.
                            settings.awayLockPresenceMode = (mode == .onlyMe && !hasEnrolledFace) ? .anyFace : mode
                        }
                    ),
                    label: \.title
                )
            }
        }
        .animation(SettingsMetrics.stateTransitionAnimation, value: settings.awayLockEnabled)
        if settings.awayLockEnabled {
            SettingsCaption(text: presenceCaption)
        }
    }

    private var presenceCaption: String {
        switch settings.awayLockPresenceMode {
        case .anyFace:
            return hasEnrolledFace
                ? "Any face in view keeps your Mac unlocked."
                : "Any face in view keeps your Mac unlocked. Add your face to use \"Only me\"."
        case .onlyMe:
            return "Locks if someone clearly not you is at your Mac. A face that might be you — dim light, an angle — keeps it unlocked."
        }
    }
}
