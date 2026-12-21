# Graph Report - password-prompt-startup-a3b92c  (2026-12-21)

## Corpus Check
- 83 files · ~207,567 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 13 file(s) not represented in the graph (top: (none) 4, .plist 2, .pbxproj 1)

## Summary
- 1662 nodes · 3402 edges · 88 communities (71 shown, 17 thin omitted)
- Extraction: 91% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 289 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `96833093`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- FaceIdentity
- EnrollmentSweepDirection
- FaceLabController
- FaceUnlockCoordinator
- NotchOverlayView
- GeometryLiveness
- EnrollmentRingView
- LivenessCue
- CameraManager
- OnboardingController
- Glance
- SettingsTab
- ArcFaceEmbedder
- LoopingVideoHostView
- NotchShape
- GlanceSettings
- EnrollmentPose
- LandmarkGeometry
- RecognitionSettingsPage
- LivenessFrame
- UpdatePresentationDelegate
- CameraSettingsPage
- GeneralSettingsPage
- SettingsSidebar
- SpaceKeyMonitor
- LandmarkPoint
- OnboardingStep
- CameraFrame
- AppEnvironment
- NotchOverlayController
- PillButton
- SettingsCaption
- DetectedFace
- SecureCredentialManager
- EnrollmentTarget
- TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)
- SettingsSteppedSliderRowContent
- POCController
- AppDelegate
- LocalizedError
- .start
- 9A452291-54E8-4856-A7F4-5689FBE74773
- AppearanceAdaptiveVisualEffectView
- SwiftUI
- MinimalUnlockView
- LivenessMode
- AutoLockInterval
- .back
- Bool
- View
- NotchSkyLight
- Foundation
- EnrollStepView
- SettingsControls.swift
- SettingsWindowView
- .align
- .evaluate
- convert_arcface.py
- ScanGuidance
- UnlockAnimationStyle
- LandmarkRegion
- CameraPreviewView
- .observeScanWindow
- LockMonitor
- String
- ScanAnimationHostView
- PageStateKind
- LaunchAtLogin
- OnboardingStepViews.swift
- GlareSample
- SecureCredentialError
- LiveScanPreviewView
- UpdaterController
- .detect
- SettingsSlider
- CameraPermissionState
- ScanOutcome
- glanceApp
- .commitEnrollment
- Phase
- KeystrokeError
- CameraPermission
- GlanceTheme
- SettingsMetrics

## God Nodes (most connected - your core abstractions)
1. `OnboardingController` - 82 edges
2. `NotchOverlayView` - 46 edges
3. `FaceLabController` - 43 edges
4. `FaceIdentity` - 39 edges
5. `FaceUnlockCoordinator` - 38 edges
6. `NotchOverlayController` - 38 edges
7. `GlanceSettings` - 37 edges
8. `LivenessCue` - 33 edges
9. `LivenessFrame` - 32 edges
10. `EnrollmentPose` - 30 edges

## Surprising Connections (you probably didn't know these)
- `YourFaceIcon.svg (face outline glyph for 'your face' UI)` --references--> `Face unlock`  [AMBIGUOUS]
  glance/Assets.xcassets/YourFaceIcon.imageset/YourFaceIcon.svg → README.md
- `MenuBarIcon.svg (menu bar glyph: stylized face with 17-eyes)` --references--> `Glance`  [INFERRED]
  glance/Assets.xcassets/MenuBarIcon.imageset/MenuBarIcon.svg → README.md
- `appicon.png (macOS app icon asset)` --references--> `Glance`  [EXTRACTED]
  glance/Assets.xcassets/appicon.imageset/appicon.png → README.md
- `Rectangle 6.svg (rounded-rect background layer of icon)` --conceptually_related_to--> `App icon (appicon.png)`  [INFERRED]
  glance/glanceicon.icon/Assets/Rectangle 6.svg → README.md
- `unlockstatic.png (static frame of notch unlock animation)` --conceptually_related_to--> `Notch UI (dynamic island-style pill)`  [INFERRED]
  glance/Resources/unlockstatic.png → README.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **ArcFace ONNX to Core ML conversion pipeline** — tools_readme_convert_arcface, tools_readme_w600k_mbf_weights, tools_readme_arcface_mlpackage, tools_readme_arcface_embedder_swift, tools_readme_numerical_parity_check [EXTRACTED 1.00]
- **Face unlock flow (enroll, match, liveness, type password)** — readme_face_unlock, readme_face_embedding, readme_liveness_checks, readme_accessibility_password_typing, readme_keychain_aes_key [EXTRACTED 1.00]
- **Glance brand icon asset family** — glance_glanceicon_icon_assets_group_2_svg, glance_glanceicon_icon_assets_rectangle_6_svg, glance_resources_glance_logo_svg, glance_assets_xcassets_appicon_imageset_appicon, menu_bar_icon_imageset_menubaricon [INFERRED 0.85]

## Communities (88 total, 17 thin omitted)

### Community 0 - "String"
Cohesion: 0.21
Nodes (13): .body, SettingsActionButton, .body, SettingsActionRow, .body, SettingsActionRowContent, .body, SettingsInfoButton (+5 more)

### Community 1 - "FaceIdentity"
Cohesion: 0.05
Nodes (37): FaceEmbedder, FaceEnrollmentStore, .activeIdentities, FaceIdentity, FaceSample, .qualityTier, QualityTier, fair (+29 more)

### Community 2 - "EnrollmentSweepDirection"
Cohesion: 0.06
Nodes (27): CyclingSweepPreview, .body, EnrollmentDirectionSweep, .body, EnrollmentSweepDirection, bottomLeft, bottomRight, down (+19 more)

### Community 3 - "FaceLabController"
Cohesion: 0.07
Nodes (22): CalibrationSample, FaceLabController, .calibrationDistributionsOverlap, .suggestedThreshold, RecognitionResult, FaceLabView, .body, .calibrationSection (+14 more)

### Community 4 - "FaceUnlockCoordinator"
Cohesion: 0.13
Nodes (5): FaceUnlockCoordinator, .isWithinRecentArmBurst, .matchThreshold, .scanWindowDuration, .showsUI

### Community 5 - "NotchOverlayView"
Cohesion: 0.05
Nodes (27): NotchOverlayView, .body, .bottomRadius, .closedBodySize, .currentSize, .isMinimalScan, .isScanning, .minimalOpenBodySize (+19 more)

### Community 6 - "GeometryLiveness"
Cohesion: 0.18
Nodes (5): GeometryLiveness, GeometryLivenessResult, .planarReading, GeometryTuning, PairSample

### Community 7 - "EnrollmentRingView"
Cohesion: 0.23
Nodes (5): EnrollmentRingView, .body, .diameter, .isComplete, .radius

### Community 8 - "LivenessCue"
Cohesion: 0.10
Nodes (24): LivenessCue, blink, depthPose, deviceDetected, .explanation, flatVs3D, glossGlare, .id (+16 more)

### Community 10 - "OnboardingController"
Cohesion: 0.09
Nodes (13): NavDirection, backward, forward, OnboardingController, .bothPermissionsGranted, .enrollmentInstruction, .enrollmentMinimumFaceWidth, .isFirstRunFlow (+5 more)

### Community 11 - "Glance"
Cohesion: 0.08
Nodes (20): appicon.png (macOS app icon asset), Group 2.svg (large blue face-glyph for icon composition), Rectangle 6.svg (rounded-rect background layer of icon), glance-logo.svg (rounded-square logo: blue face over white rounded rect), unlockstatic.png (static frame of notch unlock animation), MenuBarIcon.svg (menu bar glyph: stylized face with 17-eyes), App icon (appicon.png), ArcFace-based Core ML model (+12 more)

### Community 12 - "SettingsTab"
Cohesion: 0.10
Nodes (18): .body, SettingsSection, authentication, debug, glance, SettingsTab, about, .badgeGradientColors (+10 more)

### Community 13 - "ArcFaceEmbedder"
Cohesion: 0.11
Nodes (10): CoreML, CoreVideo, ArcFaceEmbedder, ArcFaceEmbedderError, .errorDescription, modelLoadFailed, modelNotFound, pixelBufferCreationFailed (+2 more)

### Community 14 - "LoopingVideoHostView"
Cohesion: 0.18
Nodes (3): LoopingVideoHostView, LoopingVideoView, .body

### Community 15 - "NotchShape"
Cohesion: 0.11
Nodes (9): ScanCornerBrackets, BottomCorners, ContinuousCorner, NotchShape, .animatableData, Segment, AnimatedCheckmark, .body (+1 more)

### Community 16 - "GlanceSettings"
Cohesion: 0.07
Nodes (24): GlanceSettings, .autoLockInterval, .autoRetryOnce, .builtInDisplayCameraID, .defaultCameraID, .effectiveUnlockAnimationStyle, .externalDisplayCameraID, .faceDetectionSeconds (+16 more)

### Community 17 - "EnrollmentPose"
Cohesion: 0.08
Nodes (24): EnrollmentPose, bottom, bottomLeft, bottomRight, center, .compassAngle, .instruction, left (+16 more)

### Community 18 - "LandmarkGeometry"
Cohesion: 0.30
Nodes (3): Homography, LandmarkGeometry, SimilarityNorm

### Community 19 - "RecognitionSettingsPage"
Cohesion: 0.09
Nodes (21): DetectionDistanceLevel, close, far, .minimumFaceWidth, .sliderIndex, standard, .title, MatchConfidenceLevel (+13 more)

### Community 20 - "LivenessFrame"
Cohesion: 0.21
Nodes (5): CueReading, LivenessCues, LivenessFrame, LivenessScoring, GlareCueProbe

### Community 22 - "CameraSettingsPage"
Cohesion: 0.18
Nodes (5): CameraDevice, CameraSettingsPage, .body, .isSessionUnlocked, .lockedState

### Community 23 - "GeneralSettingsPage"
Cohesion: 0.19
Nodes (8): NSScreen, .stableDisplayID, GeneralSettingsPage, .body, .displayLabel, .hasInheritedXcodePermission, .needsInputMonitoring, NamedScreen

### Community 24 - "SettingsSidebar"
Cohesion: 0.33
Nodes (3): SettingsSidebar, .sessionLockIndicator, .sessionLockLabel

### Community 25 - "SpaceKeyMonitor"
Cohesion: 0.13
Nodes (7): InputMonitoringAccess, denied, granted, notDetermined, SpaceKeyMonitor, .inputMonitoringAccess, .isLaunchedByXcode

### Community 26 - "LandmarkPoint"
Cohesion: 0.31
Nodes (11): .template, LandmarkPoint, baseTemplate(), depthTemplate(), gaussian(), generateLiveSequence(), generatePlanarSequence(), generateStillLiveSequence() (+3 more)

### Community 27 - "OnboardingStep"
Cohesion: 0.07
Nodes (23): NotchGeometry, .style, EnvironmentValues, NotchPanelStyle, notch, pill, .currentGeometry, OnboardingStep (+15 more)

### Community 29 - "AppEnvironment"
Cohesion: 0.25
Nodes (3): AppEnvironment, AboutSettingsPage, .versionString

### Community 30 - "NotchOverlayController"
Cohesion: 0.07
Nodes (11): .isEnabled, NotchOverlayController, .isMinimalExpandedForGuidance, .media, .scanTimeoutDuration, NotchWindow, .canBecomeKey, .canBecomeMain (+3 more)

### Community 31 - "PillButton"
Cohesion: 0.14
Nodes (16): Coordinator, firstTextField(), nearestTextField(), OnboardingFieldFirstResponder, PermissionRow, .body, PillButton, .background (+8 more)

### Community 32 - "SettingsCaption"
Cohesion: 0.28
Nodes (8): .noPasswordState, .unlockedState, SettingsCaption, .body, SettingsEmptyStateView, .body, SettingsPrimaryButton, .body

### Community 33 - "DetectedFace"
Cohesion: 0.07
Nodes (12): DetectedFace, FaceDetector, FaceEmbedderError, .errorDescription, noObservation, unsupportedElementType, FaceEmbedding, VisionFeaturePrintEmbedder (+4 more)

### Community 34 - "SecureCredentialManager"
Cohesion: 0.07
Nodes (20): KeychainError, accessControlFailed, authenticationFailed, .errorDescription, itemNotFound, osStatus, unexpectedData, KeychainManager (+12 more)

### Community 35 - "EnrollmentTarget"
Cohesion: 0.15
Nodes (8): EnrollFrameOutcome, noFace, ready, tooFar, EnrollmentTarget, .identityID, newIdentity, replacing

### Community 36 - "TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)"
Cohesion: 0.29
Nodes (6): Acceptance gate (end-to-end), Fix, Fix, Pattern 1 — stale TCC identities block Input Monitoring forever, Pattern 2 — signing recipe that makes TCC grants survive rebuilds (no Apple account), TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)

### Community 37 - "SettingsSteppedSliderRowContent"
Cohesion: 0.18
Nodes (10): .unlockedState, .unlockedState, GlanceToggle, .body, SettingsGroupDivider, .body, SettingsSectionTitle, .body (+2 more)

### Community 38 - "POCController"
Cohesion: 0.06
Nodes (13): KeystrokeInjector, POCController, SessionAutoLocker, PageState, locked, noPassword, unlocked, PasswordSettingsPage (+5 more)

### Community 40 - "LocalizedError"
Cohesion: 0.14
Nodes (10): FaceEnrollmentStoreError, .errorDescription, storeUnreadable, FaceRecognitionPipelineError, alignmentFailed, .errorDescription, noFaceDetected, SecureFaceStoreError (+2 more)

### Community 42 - "9A452291-54E8-4856-A7F4-5689FBE74773"
Cohesion: 0.14
Nodes (13): author, description, name, path, author, description, name, path (+5 more)

### Community 43 - "AppearanceAdaptiveVisualEffectView"
Cohesion: 0.18
Nodes (5): AppearanceAdaptiveVisualEffectView, VisualEffectView, WindowConfigurator, WindowConfiguringView, .settingsContent

### Community 44 - "SwiftUI"
Cohesion: 0.27
Nodes (4): AppKit, AVFoundation, Charts, SwiftUI

### Community 46 - "LivenessMode"
Cohesion: 0.33
Nodes (6): LivenessMode, heavy, .id, light, .summary, .title

### Community 47 - "AutoLockInterval"
Cohesion: 0.18
Nodes (9): AutoLockInterval, .duration, fourteenDays, .id, oneDay, sevenDays, .sliderIndex, thirtyDays (+1 more)

### Community 49 - "Bool"
Cohesion: 0.19
Nodes (6): SettingsOptionTile, .body, UnlockAnimationPicker, .body, UnlockTriggerPicker, .body

### Community 50 - "View"
Cohesion: 0.21
Nodes (12): Content, onboarding, scan, View, LivenessModePicker, .body, SettingsGroup, .body (+4 more)

### Community 51 - "NotchSkyLight"
Cohesion: 0.22
Nodes (3): NotchSkyLight, SkyLightSpaceLevel, notificationCenterAtScreenLock

### Community 52 - "Foundation"
Cohesion: 0.16
Nodes (8): ApplicationServices, CoreGraphics, CoreImage, Foundation, GlareCueExtractor, ImageIO, Observation, os

### Community 53 - "EnrollStepView"
Cohesion: 0.14
Nodes (11): EnrollmentCloseButton, .body, EnrollmentTooFarChevron, .body, EnrollStepView, .body, .cameraCluster, .cameraTopPadding (+3 more)

### Community 54 - "SettingsControls.swift"
Cohesion: 0.16
Nodes (11): HoldToConfirmButton, .body, SettingsTabIcon, asset, system, SettingsTabIconBadge, .body, .glyph (+3 more)

### Community 55 - "SettingsWindowView"
Cohesion: 0.24
Nodes (7): HeaderAction, HeaderTrailingActionKey, .defaultValue, SettingsWindowView, .body, .contentPage, .pageBody

### Community 56 - ".align"
Cohesion: 0.22
Nodes (6): AlignedFace, AlignmentTier, fivePoint, paddedCrop, twoPoint, FaceAligner

### Community 58 - "convert_arcface.py"
Cohesion: 0.24
Nodes (5): convert_to_coreml(), fail(), locate_or_download_onnx(), main(), verify_parity()

### Community 59 - "ScanGuidance"
Cohesion: 0.15
Nodes (11): ScanGuidanceLabel, .body, .scanContent, ScanGuidance, centerFace, faceCamera, .isDistanceProblem, .message (+3 more)

### Community 60 - "UnlockAnimationStyle"
Cohesion: 0.14
Nodes (13): UnlockAnimationStyle, .id, minimal, none, original, .title, UnlockTrigger, .iconName (+5 more)

### Community 61 - "LandmarkRegion"
Cohesion: 0.13
Nodes (13): LandmarkRegion, faceContour, innerLips, leftEye, leftEyebrow, medianLine, nose, noseCrest (+5 more)

### Community 62 - "CameraPreviewView"
Cohesion: 0.19
Nodes (3): CameraPreviewView, PreviewHostView, .previewArea

### Community 63 - ".observeScanWindow"
Cohesion: 0.17
Nodes (8): ScanFrameReading, .guidance, noFace, offCenter, tooClose, tooFar, usable, ScanStats

### Community 64 - "LockMonitor"
Cohesion: 0.18
Nodes (6): LockEventKind, screenLocked, screenUnlocked, wake, willSleep, LockMonitor

### Community 65 - "String"
Cohesion: 0.19
Nodes (5): .identitiesHeader, .notEnrolledState, PressKind, keyboard, mouseButton

### Community 67 - "ScanAnimationHostView"
Cohesion: 0.15
Nodes (9): .body, .scanMedia, ScanAnimationHostView, ScanAnimationView, ScanMedia, failure, idle, success (+1 more)

### Community 68 - "PageStateKind"
Cohesion: 0.40
Nodes (5): PageStateKind, enrolled, locked, notEnrolled, unreadable

### Community 69 - "LaunchAtLogin"
Cohesion: 0.40
Nodes (3): LaunchAtLogin, .isEnabled, ServiceManagement

### Community 70 - "OnboardingStepViews.swift"
Cohesion: 0.16
Nodes (16): .body, CompleteStepView, .body, GlanceLogoView, IntroStepView, .body, NameStepView, .trimmedName (+8 more)

### Community 72 - "SecureCredentialError"
Cohesion: 0.14
Nodes (11): CryptoKit, Notification.Name, SecureCredentialError, decryptionFailed, emptyPassword, encryptionFailed, .errorDescription, sessionKeyUnavailable (+3 more)

### Community 73 - "LiveScanPreviewView"
Cohesion: 0.20
Nodes (6): LiveScanMetrics, LiveScanPreviewView, .body, .bracketColor, .isWarning, .ringColor

### Community 74 - "UpdaterController"
Cohesion: 0.18
Nodes (5): UpdaterController, .automaticallyChecksForUpdates, .isPresentingUpdateUI, .isUpdateCapableBuild, .updatesDisabledReason

### Community 77 - "CameraPermissionState"
Cohesion: 0.50
Nodes (4): CameraPermissionState, denied, granted, notDetermined

### Community 78 - "ScanOutcome"
Cohesion: 0.33
Nodes (6): ScanOutcome, consistentlyWrongFace, injectionFailed, matched, noResolution, spoofSuspected

### Community 79 - "glanceApp"
Cohesion: 0.25
Nodes (3): glanceApp, .body, .settingsWindow

### Community 81 - "Phase"
Cohesion: 0.29
Nodes (7): Phase, closed, collapsing, failure, onboarding, scanning, success

### Community 82 - "KeystrokeError"
Cohesion: 0.33
Nodes (5): KeystrokeError, aborted, accessibilityNotGranted, .errorDescription, eventCreationFailed

### Community 84 - "CameraPermission"
Cohesion: 0.50
Nodes (4): CameraPermission, denied, granted, notDetermined

## Ambiguous Edges - Review These
- `YourFaceIcon.svg (face outline glyph for 'your face' UI)` → `Face unlock`  [AMBIGUOUS]
  glance/Assets.xcassets/YourFaceIcon.imageset/YourFaceIcon.svg · relation: references

## Knowledge Gaps
- **374 isolated node(s):** `CoreML`, `CoreVideo`, `modelNotFound`, `modelLoadFailed`, `pixelBufferCreationFailed` (+369 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 641 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **17 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `View` connect `View` to `String`, `FaceIdentity`, `EnrollmentSweepDirection`, `FaceLabController`, `NotchOverlayView`, `EnrollmentRingView`, `SettingsTab`, `NotchShape`, `RecognitionSettingsPage`, `CameraSettingsPage`, `GeneralSettingsPage`, `SettingsSidebar`, `OnboardingStep`, `AppEnvironment`, `PillButton`, `SettingsCaption`, `SettingsSteppedSliderRowContent`, `POCController`, `MinimalUnlockView`, `Bool`, `EnrollStepView`, `SettingsControls.swift`, `SettingsWindowView`, `ScanGuidance`, `OnboardingStepViews.swift`, `LiveScanPreviewView`, `SettingsSlider`?**
  _High betweenness centrality (0.167) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `OnboardingController` (e.g. with `.isLit()` and `CameraManager`) actually correct?**
  _`OnboardingController` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `CoreML`, `CoreVideo`, `modelNotFound` to the rest of the system?**
  _374 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `FaceIdentity` be split into smaller, more focused modules?**
  _Cohesion score 0.05261261261261261 - nodes in this community are weakly interconnected._
- **Why does `OnboardingController` connect `OnboardingController` to `EnrollmentSweepDirection`, `NotchOverlayView`, `EnrollmentRingView`, `CameraManager`, `EnrollmentPose`, `OnboardingStep`, `NotchOverlayController`, `SettingsCaption`, `DetectedFace`, `EnrollmentTarget`, `POCController`, `SwiftUI`, `.back`, `View`, `EnrollStepView`, `String`, `OnboardingStepViews.swift`, `CameraPermissionState`, `.commitEnrollment`?**
  _High betweenness centrality (0.139) - this node is a cross-community bridge._
- **Are the 7 inferred relationships involving `FaceLabController` (e.g. with `AppEnvironment` and `CameraManager`) actually correct?**
  _`FaceLabController` has 7 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `YourFaceIcon.svg (face outline glyph for 'your face' UI)` and `Face unlock`?**
  _Edge tagged AMBIGUOUS (relation: references) - confidence is low._