# Graph Report - lock-when-you-leave  (2026-12-21)

## Corpus Check
- 92 files · ~213,572 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 13 file(s) not represented in the graph (top: (none) 4, .plist 2, .pbxproj 1)

## Summary
- 1785 nodes · 3671 edges · 95 communities (79 shown, 16 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 318 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `e5599ed1`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- SettingsControls.swift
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
- LiveScanPreviewView
- GlanceSettings
- EnrollmentPose
- LandmarkGeometry
- DetectionDistanceLevel
- LivenessFrame
- AwayLockIdleInterval
- CameraSettingsPage
- .body
- AppearanceAdaptiveVisualEffectView
- SpaceKeyMonitor
- LandmarkPoint
- OnboardingStep
- YourFaceSettingsPage
- NotchShape
- .runCountdownThenLock
- PillButton
- PasswordSettingsPage
- FaceRecognitionPipeline
- SecureCredentialManager
- NotchOverlayController
- TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)
- SettingsCaption
- KeystrokeInjector
- AppDelegate
- LocalizedError
- Sendable
- 9A452291-54E8-4856-A7F4-5689FBE74773
- CameraPreviewView
- SwiftUI
- MinimalUnlockView
- LivenessMode
- AutoLockInterval
- .commitEnrollment
- Bool
- GlareCueExtractor
- NotchSkyLight
- Foundation
- .main
- UpdatePresentationDelegate
- View
- CameraFrame
- .evaluate
- convert_arcface.py
- ScanGuidance
- UnlockAnimationStyle
- LandmarkRegion
- AnimatedCheckmark
- .observeScanWindow
- .isScreenActuallyLocked
- SettingsEmptyStateView
- UpdaterController
- ScanAnimationHostView
- FramePublisher
- LaunchAtLogin
- OnboardingStepViews.swift
- IdentityCard
- glanceApp
- AppEnvironment
- AwayLockCountdown
- AwayLockSettingsSection
- CameraPermissionState
- ScanOutcome
- PitchBand
- QualityTier
- YawBand
- String
- SpaceKeyMonitor.swift
- .start
- FaceSample
- GlanceTheme
- POCController
- SettingsMetrics
- .body
- SessionAutoLocker
- SettingsWindowView
- KeystrokeError
- SettingsSidebar

## God Nodes (most connected - your core abstractions)
1. `OnboardingController` - 82 edges
2. `NotchOverlayView` - 48 edges
3. `FaceLabController` - 43 edges
4. `NotchOverlayController` - 43 edges
5. `GlanceSettings` - 43 edges
6. `FaceIdentity` - 39 edges
7. `FaceUnlockCoordinator` - 38 edges
8. `LivenessCue` - 33 edges
9. `LivenessFrame` - 32 edges
10. `CameraManager` - 31 edges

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

## Communities (95 total, 16 thin omitted)

### Community 0 - "SettingsControls.swift"
Cohesion: 0.14
Nodes (17): SettingsActionButton, .body, SettingsActionRow, .body, SettingsActionRowContent, .body, SettingsInfoButton, .body (+9 more)

### Community 1 - "FaceIdentity"
Cohesion: 0.24
Nodes (4): FaceEmbedder, FaceEnrollmentStore, .activeIdentities, FaceIdentity

### Community 2 - "EnrollmentSweepDirection"
Cohesion: 0.06
Nodes (27): CyclingSweepPreview, .body, EnrollmentDirectionSweep, .body, EnrollmentSweepDirection, bottomLeft, bottomRight, down (+19 more)

### Community 3 - "FaceLabController"
Cohesion: 0.08
Nodes (21): CalibrationSample, FaceLabController, .calibrationDistributionsOverlap, .suggestedThreshold, RecognitionResult, FaceLabView, .body, .calibrationSection (+13 more)

### Community 4 - "FaceUnlockCoordinator"
Cohesion: 0.13
Nodes (6): FaceUnlockCoordinator, .isEnabled, .isWithinRecentArmBurst, .matchThreshold, .scanWindowDuration, .showsUI

### Community 5 - "NotchOverlayView"
Cohesion: 0.06
Nodes (24): NotchOverlayView, .awayCountdown, .bottomRadius, .closedBodySize, .currentSize, .isMinimalScan, .isScanning, .minimalOpenBodySize (+16 more)

### Community 6 - "GeometryLiveness"
Cohesion: 0.18
Nodes (5): GeometryLiveness, GeometryLivenessResult, .planarReading, GeometryTuning, PairSample

### Community 7 - "EnrollmentRingView"
Cohesion: 0.23
Nodes (5): EnrollmentRingView, .body, .diameter, .isComplete, .radius

### Community 8 - "LivenessCue"
Cohesion: 0.10
Nodes (24): LivenessCue, blink, depthPose, deviceDetected, .explanation, flatVs3D, glossGlare, .id (+16 more)

### Community 9 - "CameraManager"
Cohesion: 0.16
Nodes (6): CameraManager, CameraPermission, denied, granted, notDetermined, SessionStartResult

### Community 10 - "OnboardingController"
Cohesion: 0.08
Nodes (15): NavDirection, backward, forward, OnboardingController, .bothPermissionsGranted, .enrollmentInstruction, .isFirstRunFlow, .nameStepPrimaryTitle (+7 more)

### Community 11 - "Glance"
Cohesion: 0.08
Nodes (20): appicon.png (macOS app icon asset), Group 2.svg (large blue face-glyph for icon composition), Rectangle 6.svg (rounded-rect background layer of icon), glance-logo.svg (rounded-square logo: blue face over white rounded rect), unlockstatic.png (static frame of notch unlock animation), MenuBarIcon.svg (menu bar glyph: stylized face with 17-eyes), App icon (appicon.png), ArcFace-based Core ML model (+12 more)

### Community 12 - "SettingsTab"
Cohesion: 0.10
Nodes (18): .body, SettingsSection, authentication, debug, glance, SettingsTab, about, .badgeGradientColors (+10 more)

### Community 13 - "ArcFaceEmbedder"
Cohesion: 0.06
Nodes (16): CoreML, CoreVideo, ArcFaceEmbedder, ArcFaceEmbedderError, .errorDescription, modelLoadFailed, modelNotFound, pixelBufferCreationFailed (+8 more)

### Community 14 - "LoopingVideoHostView"
Cohesion: 0.16
Nodes (4): LoopingVideoHostView, LoopingVideoView, GlanceLogoView, .body

### Community 15 - "LiveScanPreviewView"
Cohesion: 0.13
Nodes (8): AutoFraming, LiveScanMetrics, LiveScanPreviewView, .body, .bracketColor, .isWarning, .ringColor, ScanCornerBrackets

### Community 16 - "GlanceSettings"
Cohesion: 0.07
Nodes (27): GlanceSettings, .autoLockInterval, .autoRetryOnce, .awayLockEnabled, .awayLockIdleInterval, .awayLockPresenceMode, .builtInDisplayCameraID, .defaultCameraID (+19 more)

### Community 17 - "EnrollmentPose"
Cohesion: 0.11
Nodes (17): CollectedSample, EnrollmentPose, bottom, bottomLeft, bottomRight, center, .compassAngle, .instruction (+9 more)

### Community 18 - "LandmarkGeometry"
Cohesion: 0.08
Nodes (13): AlignedFace, AlignmentTier, fivePoint, paddedCrop, twoPoint, FaceAligner, DeviceBezelDetector, DeviceBezelObservation (+5 more)

### Community 19 - "DetectionDistanceLevel"
Cohesion: 0.08
Nodes (23): DetectionDistanceLevel, close, far, .legacyFraction, .minimumFacePixels, .modelInputMultiple, standard, .sliderIndex (+15 more)

### Community 20 - "LivenessFrame"
Cohesion: 0.15
Nodes (5): GlareSample, CueReading, LivenessCues, LivenessFrame, LivenessScoring

### Community 21 - "AwayLockIdleInterval"
Cohesion: 0.09
Nodes (21): AwayLockIdleInterval, .duration, fiveMinutes, .id, .sliderIndex, tenMinutes, .title, twoMinutes (+13 more)

### Community 22 - "CameraSettingsPage"
Cohesion: 0.22
Nodes (4): CameraSettingsPage, .body, .isSessionUnlocked, .lockedState

### Community 23 - ".body"
Cohesion: 0.19
Nodes (8): NSScreen, .stableDisplayID, GeneralSettingsPage, .body, .displayLabel, .hasInheritedXcodePermission, .needsInputMonitoring, NamedScreen

### Community 24 - "AppearanceAdaptiveVisualEffectView"
Cohesion: 0.18
Nodes (5): AppearanceAdaptiveVisualEffectView, VisualEffectView, WindowConfigurator, WindowConfiguringView, .settingsContent

### Community 25 - "SpaceKeyMonitor"
Cohesion: 0.13
Nodes (7): InputMonitoringAccess, denied, granted, notDetermined, SpaceKeyMonitor, .inputMonitoringAccess, .isLaunchedByXcode

### Community 26 - "LandmarkPoint"
Cohesion: 0.31
Nodes (11): .template, LandmarkPoint, baseTemplate(), depthTemplate(), gaussian(), generateLiveSequence(), generatePlanarSequence(), generateStillLiveSequence() (+3 more)

### Community 27 - "OnboardingStep"
Cohesion: 0.06
Nodes (27): Content, awayCountdown, onboarding, scan, EnvironmentValues, NotchPanelStyle, notch, pill (+19 more)

### Community 28 - "YourFaceSettingsPage"
Cohesion: 0.11
Nodes (13): PageStateKind, enrolled, locked, notEnrolled, unreadable, YourFaceSettingsPage, .body, .enrolledState (+5 more)

### Community 29 - "NotchShape"
Cohesion: 0.27
Nodes (5): BottomCorners, ContinuousCorner, NotchShape, .animatableData, Segment

### Community 30 - ".runCountdownThenLock"
Cohesion: 0.22
Nodes (3): AwayLockMonitor, AwayLockLog, ScreenLocker

### Community 31 - "PillButton"
Cohesion: 0.14
Nodes (16): Coordinator, firstTextField(), nearestTextField(), OnboardingFieldFirstResponder, PermissionRow, .body, PillButton, .background (+8 more)

### Community 32 - "PasswordSettingsPage"
Cohesion: 0.14
Nodes (10): PageState, locked, noPassword, unlocked, PasswordSettingsPage, .body, .isSessionUnlocked, .lockedState (+2 more)

### Community 33 - "FaceRecognitionPipeline"
Cohesion: 0.08
Nodes (15): PresenceProbe, DetectedFace, FaceDetector, FaceRecognitionPipeline, .minimumProminentFacePixels, FaceRecognitionPipelineError, alignmentFailed, .errorDescription (+7 more)

### Community 34 - "SecureCredentialManager"
Cohesion: 0.06
Nodes (29): CryptoKit, KeychainError, accessControlFailed, authenticationFailed, .errorDescription, itemNotFound, osStatus, unexpectedData (+21 more)

### Community 35 - "NotchOverlayController"
Cohesion: 0.05
Nodes (21): NotchGeometry, .style, NotchOverlayController, .isMinimalExpandedForGuidance, .media, .scanTimeoutDuration, Phase, awayCountdown (+13 more)

### Community 36 - "TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)"
Cohesion: 0.29
Nodes (6): Acceptance gate (end-to-end), Fix, Fix, Pattern 1 — stale TCC identities block Input Monitoring forever, Pattern 2 — signing recipe that makes TCC grants survive rebuilds (no Apple account), TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)

### Community 37 - "SettingsCaption"
Cohesion: 0.23
Nodes (15): .body, .body, .unlockedState, .unlockedState, .body, GlanceToggle, .body, SettingsCaption (+7 more)

### Community 40 - "LocalizedError"
Cohesion: 0.13
Nodes (8): FaceEnrollmentStoreError, .errorDescription, storeUnreadable, SecureFaceStore, .exists, SecureFaceStoreError, .errorDescription, sessionLocked

### Community 41 - "Sendable"
Cohesion: 0.40
Nodes (4): FrameVerdict, counts, noFace, unrecognized

### Community 42 - "9A452291-54E8-4856-A7F4-5689FBE74773"
Cohesion: 0.14
Nodes (13): author, description, name, path, author, description, name, path (+5 more)

### Community 43 - "CameraPreviewView"
Cohesion: 0.19
Nodes (3): CameraPreviewView, PreviewHostView, .previewArea

### Community 44 - "SwiftUI"
Cohesion: 0.29
Nodes (4): AppKit, AVFoundation, Charts, SwiftUI

### Community 46 - "LivenessMode"
Cohesion: 0.18
Nodes (7): LivenessAnalyzer, LivenessMode, heavy, .id, light, .summary, .title

### Community 47 - "AutoLockInterval"
Cohesion: 0.18
Nodes (9): AutoLockInterval, .duration, fourteenDays, .id, oneDay, sevenDays, .sliderIndex, thirtyDays (+1 more)

### Community 48 - ".commitEnrollment"
Cohesion: 0.29
Nodes (3): NameStepView, .body, .trimmedName

### Community 49 - "Bool"
Cohesion: 0.15
Nodes (10): LivenessModePicker, .body, SettingsOptionRow, .body, SettingsOptionTile, .body, UnlockAnimationPicker, .body (+2 more)

### Community 51 - "NotchSkyLight"
Cohesion: 0.22
Nodes (3): NotchSkyLight, SkyLightSpaceLevel, notificationCenterAtScreenLock

### Community 52 - "Foundation"
Cohesion: 0.19
Nodes (7): ApplicationServices, CoreGraphics, Foundation, ImageIO, Observation, os, GlareCueProbe

### Community 53 - ".main"
Cohesion: 0.27
Nodes (3): AwayLockSchedule, AwayLockSelfTest, check()

### Community 55 - "View"
Cohesion: 0.16
Nodes (11): View, HoldToConfirmButton, .body, SettingsOptionCard, .body, SettingsTabIconBadge, .body, .glyph (+3 more)

### Community 56 - "CameraFrame"
Cohesion: 0.16
Nodes (3): CoreImage, CameraFrame, FaceDetailCrop

### Community 58 - "convert_arcface.py"
Cohesion: 0.24
Nodes (5): convert_to_coreml(), fail(), locate_or_download_onnx(), main(), verify_parity()

### Community 59 - "ScanGuidance"
Cohesion: 0.10
Nodes (17): ScanGuidanceLabel, .body, .scanContent, ScanGuidance, centerFace, faceCamera, .isDistanceProblem, .message (+9 more)

### Community 60 - "UnlockAnimationStyle"
Cohesion: 0.10
Nodes (14): CameraDevice, UnlockAnimationStyle, .id, minimal, none, original, .title, UnlockTrigger (+6 more)

### Community 61 - "LandmarkRegion"
Cohesion: 0.18
Nodes (11): LandmarkRegion, faceContour, innerLips, leftEye, leftEyebrow, medianLine, nose, noseCrest (+3 more)

### Community 62 - "AnimatedCheckmark"
Cohesion: 0.20
Nodes (5): AnimatedCheckmark, .body, CheckmarkShape, CompleteStepView, .body

### Community 63 - ".observeScanWindow"
Cohesion: 0.17
Nodes (9): ScanFrameReading, .guidance, noFace, offCenter, tooClose, tooFar, usable, ScanStats (+1 more)

### Community 64 - ".isScreenActuallyLocked"
Cohesion: 0.18
Nodes (6): LockEventKind, screenLocked, screenUnlocked, wake, willSleep, LockMonitor

### Community 65 - "SettingsEmptyStateView"
Cohesion: 0.20
Nodes (8): .noPasswordState, .unlockedState, SettingsEmptyStateView, .body, SettingsPrimaryButton, .body, SettingsSteppedSliderRowContent, .body

### Community 66 - "UpdaterController"
Cohesion: 0.18
Nodes (5): UpdaterController, .automaticallyChecksForUpdates, .isPresentingUpdateUI, .isUpdateCapableBuild, .updatesDisabledReason

### Community 67 - "ScanAnimationHostView"
Cohesion: 0.15
Nodes (9): .body, .scanMedia, ScanAnimationHostView, ScanAnimationView, ScanMedia, failure, idle, success (+1 more)

### Community 69 - "LaunchAtLogin"
Cohesion: 0.40
Nodes (3): LaunchAtLogin, .isEnabled, ServiceManagement

### Community 70 - "OnboardingStepViews.swift"
Cohesion: 0.11
Nodes (19): .body, EnrollmentCloseButton, .body, EnrollmentTooFarChevron, .body, EnrollStepView, .body, .cameraCluster (+11 more)

### Community 71 - "IdentityCard"
Cohesion: 0.16
Nodes (11): IdentityCard, .namePill, .poorCount, .qualityCaption, .ratedCount, PillActionButton, .body, PillIconButton (+3 more)

### Community 72 - "glanceApp"
Cohesion: 0.25
Nodes (3): glanceApp, .body, .settingsWindow

### Community 73 - "AppEnvironment"
Cohesion: 0.25
Nodes (3): AppEnvironment, AboutSettingsPage, .versionString

### Community 74 - "AwayLockCountdown"
Cohesion: 0.32
Nodes (3): AwayLockCountdownView, .body, AwayLockCountdown

### Community 75 - "AwayLockSettingsSection"
Cohesion: 0.33
Nodes (3): AwayLockSettingsSection, .hasEnrolledFace, .presenceCaption

### Community 77 - "CameraPermissionState"
Cohesion: 0.50
Nodes (4): CameraPermissionState, denied, granted, notDetermined

### Community 78 - "ScanOutcome"
Cohesion: 0.33
Nodes (6): ScanOutcome, consistentlyWrongFace, injectionFailed, matched, noResolution, spoofSuspected

### Community 79 - "PitchBand"
Cohesion: 0.50
Nodes (4): PitchBand, down, none, up

### Community 80 - "QualityTier"
Cohesion: 0.40
Nodes (5): QualityTier, fair, good, poor, unrated

### Community 81 - "YawBand"
Cohesion: 0.50
Nodes (4): YawBand, left, none, right

### Community 82 - "String"
Cohesion: 0.13
Nodes (9): EnrollmentTarget, .identityID, newIdentity, replacing, .identitiesHeader, .notEnrolledState, PressKind, keyboard (+1 more)

### Community 85 - "FaceSample"
Cohesion: 0.21
Nodes (6): FaceSample, .qualityTier, IdentityRow, .body, .posesCaptured, .body

### Community 94 - "SettingsWindowView"
Cohesion: 0.24
Nodes (7): HeaderAction, HeaderTrailingActionKey, .defaultValue, SettingsWindowView, .body, .contentPage, .pageBody

### Community 95 - "KeystrokeError"
Cohesion: 0.33
Nodes (5): KeystrokeError, aborted, accessibilityNotGranted, .errorDescription, eventCreationFailed

### Community 97 - "SettingsSidebar"
Cohesion: 0.25
Nodes (3): SettingsSidebar, .sessionLockIndicator, .sessionLockLabel

## Ambiguous Edges - Review These
- `YourFaceIcon.svg (face outline glyph for 'your face' UI)` → `Face unlock`  [AMBIGUOUS]
  glance/Assets.xcassets/YourFaceIcon.imageset/YourFaceIcon.svg · relation: references

## Knowledge Gaps
- **406 isolated node(s):** `CoreML`, `CoreVideo`, `modelNotFound`, `modelLoadFailed`, `pixelBufferCreationFailed` (+401 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 690 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **16 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `View` connect `View` to `SettingsControls.swift`, `EnrollmentSweepDirection`, `FaceLabController`, `NotchOverlayView`, `EnrollmentRingView`, `OnboardingController`, `SettingsTab`, `LoopingVideoHostView`, `LiveScanPreviewView`, `DetectionDistanceLevel`, `CameraSettingsPage`, `.body`, `OnboardingStep`, `YourFaceSettingsPage`, `PillButton`, `PasswordSettingsPage`, `SettingsCaption`, `MinimalUnlockView`, `.commitEnrollment`, `Bool`, `ScanGuidance`, `AnimatedCheckmark`, `SettingsEmptyStateView`, `OnboardingStepViews.swift`, `IdentityCard`, `AppEnvironment`, `AwayLockCountdown`, `AwayLockSettingsSection`, `FaceSample`, `SettingsWindowView`, `SettingsSidebar`?**
  _High betweenness centrality (0.189) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `OnboardingController` (e.g. with `.isLit()` and `CameraManager`) actually correct?**
  _`OnboardingController` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `CoreML`, `CoreVideo`, `modelNotFound` to the rest of the system?**
  _406 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `SettingsControls.swift` be split into smaller, more focused modules?**
  _Cohesion score 0.14130434782608695 - nodes in this community are weakly interconnected._
- **Why does `OnboardingController` connect `OnboardingController` to `FaceRecognitionPipeline`, `EnrollmentSweepDirection`, `NotchOverlayController`, `SecureCredentialManager`, `NotchOverlayView`, `KeystrokeInjector`, `EnrollmentRingView`, `SettingsEmptyStateView`, `CameraManager`, `OnboardingStepViews.swift`, `SwiftUI`, `CameraPermissionState`, `.commitEnrollment`, `EnrollmentPose`, `String`, `OnboardingStep`, `YourFaceSettingsPage`?**
  _High betweenness centrality (0.135) - this node is a cross-community bridge._
- **Are the 7 inferred relationships involving `FaceLabController` (e.g. with `AppEnvironment` and `CameraManager`) actually correct?**
  _`FaceLabController` has 7 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `YourFaceIcon.svg (face outline glyph for 'your face' UI)` and `Face unlock`?**
  _Edge tagged AMBIGUOUS (relation: references) - confidence is low._