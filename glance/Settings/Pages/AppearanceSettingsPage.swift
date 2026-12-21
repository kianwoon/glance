//
//  AppearanceSettingsPage.swift
//  glance
//
//  What a scan looks like in the notch: the unlock animation and the live
//  camera view. The style rows only appear while the animation is on —
//  neither does anything without it.
//

import SwiftUI

struct AppearanceSettingsPage: View {
    @Bindable private var settings = GlanceSettings.shared

    var body: some View {
        SettingsGroup {
            SettingsRowContent(title: "Show animation") {
                GlanceToggle(isOn: $settings.showUnlockAnimation)
            }
            if settings.showUnlockAnimation {
                SettingsGroupDivider()
                UnlockAnimationPicker(selection: $settings.unlockAnimationStyle)
                SettingsGroupDivider()
                SettingsRowContent(
                    title: "Show camera while scanning",
                    subtitle: "Your face inside the scan frame, with a hint if you're too close or too far.",
                    info: "Shown on the lock screen, so anyone at your Mac while it's locked can see the camera view during a scan."
                ) {
                    GlanceToggle(isOn: $settings.showCameraPreview)
                }
            }
        }
        .animation(SettingsMetrics.stateTransitionAnimation, value: settings.showUnlockAnimation)
    }
}
