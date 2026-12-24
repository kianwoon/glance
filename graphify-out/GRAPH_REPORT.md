# Graph Report - frosty-hermann-74ffab  (2026-12-24)

## Corpus Check
- 95 files · ~217,939 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 13 file(s) not represented in the graph (top: (none) 4, .plist 2, .pbxproj 1)

## Summary
- 1858 nodes · 3855 edges · 120 communities (95 shown, 25 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 333 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `3732e4cb`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- FaceIdentity
- EnrollmentSweepDirection
- FaceLabController
- FaceUnlockCoordinator
- NotchOverlayView
- LandmarkGeometry
- EnrollmentRingView
- LivenessCue
- CameraManager
- OnboardingController
- Glance
- SettingsTab
- FaceLabView
- PillButton
- LiveScanPreviewView
- GlanceSettings
- EnrollmentPose
- LoopingVideoHostView
- RecognitionSettingsPage
- LivenessFrame
- .runCountdownThenLock
- CameraSettingsPage
- GeneralSettingsPage
- NotchShape
- SpaceKeyMonitor
- LandmarkPoint
- Content
- YourFaceSettingsPage
- DetectionDistanceLevel
- SecureCredentialManager
- .finish
- POCController
- FaceRecognitionPipeline
- .save
- NotchOverlayController
- TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)
- SettingsGroup
- .installSessionKey
- AppDelegate
- LocalizedError
- PresenceProbe
- 9A452291-54E8-4856-A7F4-5689FBE74773
- ScanGuidance
- SwiftUI
- AppearanceAdaptiveVisualEffectView
- NotchGeometry
- AutoLockInterval
- SecureFaceStore
- Bool
- GlareSample
- NotchSkyLight
- Foundation
- ArcFaceEmbedder
- AnimatedCheckmark
- View
- CameraFrame
- .evaluate
- convert_arcface.py
- face_detail_selftest.swift
- UnlockAnimationStyle
- CoreGraphics
- .back
- ScanFrameReading
- .isScreenActuallyLocked
- PasswordSettingsPage
- CameraPreviewView
- ScanAnimationHostView
- FramePublisher
- LaunchAtLogin
- EnrollStepView
- IdentityCard
- .main
- LivenessMode
- UpdatePresentationDelegate
- String
- AboutSettingsPage
- CameraPermissionState
- ScanOutcome
- PitchBand
- QualityTier
- OnlyMeFrameVerdict
- EnrollmentTarget
- OnboardingMetrics
- CameraDeviceCatalog
- IdentityRow
- KeychainError
- OnboardingStep
- SettingsMetrics
- SettingsControls.swift
- .detect
- SettingsWindowView
- CaseIterable
- UpdaterController
- SecureCredentialError
- .play
- PresenceCheckResult
- .detectFaces
- .evaluateTrigger
- .observeScanWindow
- MinimalUnlockView
- SettingsSlider
- ScanMedia
- glanceApp
- YawBand
- PageState
- NotchPanelStyle
- UnlockTrigger
- .recognize
- OnboardingMetrics.swift
- AwayLockSettingsPage
- Silent keychain reads on ACL-gated items need kSecUseAuthenticationUIFail
- FrameVerdict
- .identitiesSection
- WindowConfiguringView
- CameraPermission
- .contains
- InputMonitoringAccess

## God Nodes (most connected - your core abstractions)
1. `OnboardingController` - 82 edges
2. `NotchOverlayView` - 48 edges
3. `NotchOverlayController` - 44 edges
4. `FaceLabController` - 43 edges
5. `GlanceSettings` - 43 edges
6. `FaceIdentity` - 40 edges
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

## Communities (120 total, 25 thin omitted)

### Community 0 - "String"
Cohesion: 0.16
Nodes (16): .body, .body, SettingsActionButton, .body, SettingsActionRow, .body, SettingsActionRowContent, .body (+8 more)

### Community 1 - "FaceIdentity"
Cohesion: 0.23
Nodes (5): FaceEmbedder, FaceEnrollmentStore, .activeIdentities, FaceIdentity, FaceSample

### Community 2 - "EnrollmentSweepDirection"
Cohesion: 0.06
Nodes (27): CyclingSweepPreview, .body, EnrollmentDirectionSweep, .body, EnrollmentSweepDirection, bottomLeft, bottomRight, down (+19 more)

### Community 3 - "FaceLabController"
Cohesion: 0.13
Nodes (8): CalibrationSample, FaceLabController, .calibrationDistributionsOverlap, .suggestedThreshold, RecognitionResult, .body, .calibrationSection, .previewSection

### Community 4 - "FaceUnlockCoordinator"
Cohesion: 0.14
Nodes (5): FaceUnlockCoordinator, .isWithinRecentArmBurst, .matchThreshold, .scanWindowDuration, .showsUI

### Community 5 - "NotchOverlayView"
Cohesion: 0.05
Nodes (28): AwayLockCountdownView, .body, AwayLockCountdown, NotchOverlayView, .awayCountdown, .body, .bottomRadius, .closedBodySize (+20 more)

### Community 6 - "LandmarkGeometry"
Cohesion: 0.05
Nodes (25): AlignedFace, AlignmentTier, fivePoint, paddedCrop, twoPoint, FaceAligner, GeometryLiveness, GeometryLivenessResult (+17 more)

### Community 7 - "EnrollmentRingView"
Cohesion: 0.23
Nodes (5): EnrollmentRingView, .body, .diameter, .isComplete, .radius

### Community 8 - "LivenessCue"
Cohesion: 0.10
Nodes (24): LivenessCue, blink, depthPose, deviceDetected, .explanation, flatVs3D, glossGlare, .id (+16 more)

### Community 10 - "OnboardingController"
Cohesion: 0.10
Nodes (12): NavDirection, backward, forward, OnboardingController, .bothPermissionsGranted, .enrollmentInstruction, .isFirstRunFlow, .nameStepPrimaryTitle (+4 more)

### Community 11 - "Glance"
Cohesion: 0.08
Nodes (20): appicon.png (macOS app icon asset), Group 2.svg (large blue face-glyph for icon composition), Rectangle 6.svg (rounded-rect background layer of icon), glance-logo.svg (rounded-square logo: blue face over white rounded rect), unlockstatic.png (static frame of notch unlock animation), MenuBarIcon.svg (menu bar glyph: stylized face with 17-eyes), App icon (appicon.png), ArcFace-based Core ML model (+12 more)

### Community 12 - "SettingsTab"
Cohesion: 0.08
Nodes (23): SettingsSidebar, .body, .sessionLockIndicator, .sessionLockLabel, SettingsSection, authentication, debug, glance (+15 more)

### Community 13 - "FaceLabView"
Cohesion: 0.17
Nodes (10): FaceLabView, .decisionStrip, .detectionSection, .enrollmentFlowIsRunning, .geometryDiagnosticsBlock, .livenessSection, .logSection, .modelStatusSection (+2 more)

### Community 14 - "PillButton"
Cohesion: 0.14
Nodes (16): Coordinator, firstTextField(), nearestTextField(), OnboardingFieldFirstResponder, PermissionRow, .body, PillButton, .background (+8 more)

### Community 15 - "LiveScanPreviewView"
Cohesion: 0.13
Nodes (8): AutoFraming, LiveScanMetrics, LiveScanPreviewView, .body, .bracketColor, .isWarning, .ringColor, ScanCornerBrackets

### Community 16 - "GlanceSettings"
Cohesion: 0.07
Nodes (27): GlanceSettings, .autoLockInterval, .autoRetryOnce, .awayLockEnabled, .awayLockIdleInterval, .awayLockPresenceMode, .builtInDisplayCameraID, .defaultCameraID (+19 more)

### Community 17 - "EnrollmentPose"
Cohesion: 0.11
Nodes (17): CollectedSample, EnrollmentPose, bottom, bottomLeft, bottomRight, center, .compassAngle, .instruction (+9 more)

### Community 18 - "LoopingVideoHostView"
Cohesion: 0.18
Nodes (6): LoopingVideoHostView, LoopingVideoView, GlanceLogoView, .body, UnlockGlyphView, .body

### Community 19 - "RecognitionSettingsPage"
Cohesion: 0.12
Nodes (14): MatchConfidenceLevel, lessStrict, moreStrict, .sliderIndex, standard, .threshold, .title, RecognitionSettingsPage (+6 more)

### Community 20 - "LivenessFrame"
Cohesion: 0.20
Nodes (5): CueReading, LivenessCues, LivenessFrame, LivenessScoring, GlareCueProbe

### Community 21 - ".runCountdownThenLock"
Cohesion: 0.23
Nodes (3): AwayLockMonitor, AwayLockLog, ScreenLocker

### Community 22 - "CameraSettingsPage"
Cohesion: 0.18
Nodes (5): CameraDevice, CameraSettingsPage, .body, .isSessionUnlocked, .lockedState

### Community 23 - "GeneralSettingsPage"
Cohesion: 0.17
Nodes (10): NSScreen, .stableDisplayID, GeneralSettingsPage, .body, .displayLabel, .hasInheritedXcodePermission, .needsInputMonitoring, NamedScreen (+2 more)

### Community 24 - "NotchShape"
Cohesion: 0.27
Nodes (5): BottomCorners, ContinuousCorner, NotchShape, .animatableData, Segment

### Community 25 - "SpaceKeyMonitor"
Cohesion: 0.14
Nodes (6): PressKind, keyboard, mouseButton, SpaceKeyMonitor, .inputMonitoringAccess, .isLaunchedByXcode

### Community 26 - "LandmarkPoint"
Cohesion: 0.31
Nodes (11): .template, LandmarkPoint, baseTemplate(), depthTemplate(), gaussian(), generateLiveSequence(), generatePlanarSequence(), generateStillLiveSequence() (+3 more)

### Community 27 - "Content"
Cohesion: 0.18
Nodes (7): Content, awayCountdown, onboarding, scan, OffsetBlurOpacity, OnboardingNotchView, .stepTransition

### Community 28 - "YourFaceSettingsPage"
Cohesion: 0.12
Nodes (13): PageStateKind, enrolled, locked, notEnrolled, unreadable, YourFaceSettingsPage, .body, .enrolledState (+5 more)

### Community 29 - "DetectionDistanceLevel"
Cohesion: 0.15
Nodes (9): DetectionDistanceLevel, close, far, .legacyFraction, .minimumFacePixels, .modelInputMultiple, standard, .sliderIndex (+1 more)

### Community 30 - "SecureCredentialManager"
Cohesion: 0.27
Nodes (3): SecureCredentialManager, .isSessionUnlocked, .lastActivityAt

### Community 32 - "POCController"
Cohesion: 0.07
Nodes (9): KeystrokeError, aborted, accessibilityNotGranted, .errorDescription, eventCreationFailed, KeystrokeInjector, .isAccessibilityGranted, POCController (+1 more)

### Community 33 - "FaceRecognitionPipeline"
Cohesion: 0.23
Nodes (4): DetectedFace, FaceRecognitionPipeline, .minimumProminentFacePixels, FaceRecognitionResult

### Community 34 - ".save"
Cohesion: 0.25
Nodes (3): KeychainManager, .enforcesAccessControl, .hasSessionEncryptedData

### Community 35 - "NotchOverlayController"
Cohesion: 0.06
Nodes (19): .isEnabled, NotchOverlayController, .isMinimalExpandedForGuidance, .media, .scanTimeoutDuration, Phase, awayCountdown, closed (+11 more)

### Community 36 - "TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)"
Cohesion: 0.29
Nodes (6): Acceptance gate (end-to-end), Fix, Fix, Pattern 1 — stale TCC identities block Input Monitoring forever, Pattern 2 — signing recipe that makes TCC grants survive rebuilds (no Apple account), TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)

### Community 37 - "SettingsGroup"
Cohesion: 0.18
Nodes (14): AppearanceSettingsPage, .body, .unlockedState, .unlockedState, .body, GlanceToggle, .body, SettingsGroup (+6 more)

### Community 40 - "LocalizedError"
Cohesion: 0.22
Nodes (7): FaceEnrollmentStoreError, .errorDescription, storeUnreadable, FaceRecognitionPipelineError, alignmentFailed, .errorDescription, noFaceDetected

### Community 41 - "PresenceProbe"
Cohesion: 0.19
Nodes (5): PresenceTally, FrameReading, LookLog, .summary, PresenceProbe

### Community 42 - "9A452291-54E8-4856-A7F4-5689FBE74773"
Cohesion: 0.14
Nodes (13): author, description, name, path, author, description, name, path (+5 more)

### Community 43 - "ScanGuidance"
Cohesion: 0.19
Nodes (8): ScanGuidance, centerFace, faceCamera, .isDistanceProblem, .message, moveBack, moveCloser, ScanGuidanceTracker

### Community 44 - "SwiftUI"
Cohesion: 0.23
Nodes (5): AppKit, AVFoundation, Font, GlanceTheme, SwiftUI

### Community 45 - "AppearanceAdaptiveVisualEffectView"
Cohesion: 0.26
Nodes (4): AppearanceAdaptiveVisualEffectView, VisualEffectView, WindowConfigurator, .settingsContent

### Community 46 - "NotchGeometry"
Cohesion: 0.19
Nodes (3): NotchGeometry, .style, .currentGeometry

### Community 47 - "AutoLockInterval"
Cohesion: 0.18
Nodes (9): AutoLockInterval, .duration, fourteenDays, .id, oneDay, sevenDays, .sliderIndex, thirtyDays (+1 more)

### Community 48 - "SecureFaceStore"
Cohesion: 0.18
Nodes (5): SecureFaceStore, .exists, SecureFaceStoreError, .errorDescription, sessionLocked

### Community 49 - "Bool"
Cohesion: 0.16
Nodes (8): SettingsOptionTile, .body, UnlockAnimationPicker, .body, UnlockStillThumbnail, .body, UnlockTriggerPicker, .body

### Community 51 - "NotchSkyLight"
Cohesion: 0.22
Nodes (3): NotchSkyLight, SkyLightSpaceLevel, notificationCenterAtScreenLock

### Community 52 - "Foundation"
Cohesion: 0.20
Nodes (6): ApplicationServices, Foundation, IOKit.hid, Observation, os, OSLog

### Community 53 - "ArcFaceEmbedder"
Cohesion: 0.08
Nodes (12): CoreML, CoreVideo, ArcFaceEmbedder, ArcFaceEmbedderError, .errorDescription, modelLoadFailed, modelNotFound, pixelBufferCreationFailed (+4 more)

### Community 54 - "AnimatedCheckmark"
Cohesion: 0.20
Nodes (5): AnimatedCheckmark, .body, CheckmarkShape, CompleteStepView, .body

### Community 55 - "View"
Cohesion: 0.28
Nodes (6): View, HoldToConfirmButton, .body, SettingsTabIconBadge, .body, .glyph

### Community 56 - "CameraFrame"
Cohesion: 0.15
Nodes (3): CoreImage, CameraFrame, FaceDetailCrop

### Community 58 - "convert_arcface.py"
Cohesion: 0.24
Nodes (5): convert_to_coreml(), fail(), locate_or_download_onnx(), main(), verify_parity()

### Community 59 - "face_detail_selftest.swift"
Cohesion: 0.25
Nodes (6): brightness(), check(), checkMapping(), FaceDetailSelfTest, makeContext(), makeFrame()

### Community 60 - "UnlockAnimationStyle"
Cohesion: 0.29
Nodes (6): UnlockAnimationStyle, .id, minimal, none, original, .title

### Community 61 - "CoreGraphics"
Cohesion: 0.13
Nodes (9): CoreGraphics, FaceEmbedderError, .errorDescription, noObservation, unsupportedElementType, GlareCueExtractor, LivenessFeatureExtractor, ImageIO (+1 more)

### Community 62 - ".back"
Cohesion: 0.15
Nodes (10): .body, IntroStepView, .body, NameStepView, .body, .trimmedName, PermissionsStepView, .body (+2 more)

### Community 63 - "ScanFrameReading"
Cohesion: 0.15
Nodes (11): EnrollFrameOutcome, noFace, ready, tooFar, ScanFrameReading, .guidance, noFace, offCenter (+3 more)

### Community 65 - "PasswordSettingsPage"
Cohesion: 0.13
Nodes (12): PasswordSettingsPage, .isSessionUnlocked, .lockedState, .noPasswordState, .pageState, .unlockedState, SettingsEmptyStateView, .body (+4 more)

### Community 66 - "CameraPreviewView"
Cohesion: 0.16
Nodes (6): CameraPreviewView, PreviewHostView, EnrollmentTooFarChevron, .body, .cameraCluster, .previewArea

### Community 69 - "LaunchAtLogin"
Cohesion: 0.40
Nodes (3): LaunchAtLogin, .isEnabled, ServiceManagement

### Community 70 - "EnrollStepView"
Cohesion: 0.18
Nodes (8): EnrollmentCloseButton, .body, EnrollStepView, .body, .cameraTopPadding, .guidedInstructionLabel, .instructionLabel, .showsCloseButton

### Community 71 - "IdentityCard"
Cohesion: 0.13
Nodes (12): IdentityCard, .namePill, .poorCount, .qualityCaption, .ratedCount, PillActionButton, .body, PillIconButton (+4 more)

### Community 72 - ".main"
Cohesion: 0.24
Nodes (3): AwayLockSchedule, AwayLockSelfTest, check()

### Community 73 - "LivenessMode"
Cohesion: 0.20
Nodes (7): LivenessAnalyzer, LivenessMode, heavy, .id, light, .summary, .title

### Community 75 - "String"
Cohesion: 0.16
Nodes (6): PermissionRepair, .isInputMonitoringGranted, .needsRepair, Service, accessibility, inputMonitoring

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
Cohesion: 0.33
Nodes (6): .qualityTier, QualityTier, fair, good, poor, unrated

### Community 81 - "OnlyMeFrameVerdict"
Cohesion: 0.18
Nodes (7): AwayLockBeepSchedule, OnlyMeFrameSummary, OnlyMeFrameVerdict, maybeMe, me, stranger, unclear

### Community 82 - "EnrollmentTarget"
Cohesion: 0.16
Nodes (6): EnrollmentTarget, .identityID, newIdentity, replacing, .identitiesHeader, .notEnrolledState

### Community 83 - "OnboardingMetrics"
Cohesion: 0.27
Nodes (3): OnboardingMetrics, .enrollCameraClusterDiameter, .tickWidthComplete

### Community 85 - "IdentityRow"
Cohesion: 0.28
Nodes (4): Charts, IdentityRow, .body, .posesCaptured

### Community 86 - "KeychainError"
Cohesion: 0.18
Nodes (9): KeychainError, accessControlFailed, authenticationFailed, .errorDescription, itemNotFound, osStatus, unexpectedData, LocalAuthentication (+1 more)

### Community 87 - "OnboardingStep"
Cohesion: 0.18
Nodes (11): OnboardingStep, complete, enroll, intro, name, password, permissions, preSetup (+3 more)

### Community 89 - "SettingsControls.swift"
Cohesion: 0.24
Nodes (9): LivenessModePicker, .body, SettingsOptionCard, .body, SettingsOptionRow, .body, SettingsTabIcon, asset (+1 more)

### Community 91 - "SettingsWindowView"
Cohesion: 0.24
Nodes (7): HeaderAction, HeaderTrailingActionKey, .defaultValue, SettingsWindowView, .body, .contentPage, .header

### Community 92 - "CaseIterable"
Cohesion: 0.14
Nodes (12): AwayLockIdleInterval, .duration, fiveMinutes, .id, tenMinutes, .title, twoMinutes, AwayLockPresenceMode (+4 more)

### Community 93 - "UpdaterController"
Cohesion: 0.18
Nodes (5): UpdaterController, .automaticallyChecksForUpdates, .isPresentingUpdateUI, .isUpdateCapableBuild, .updatesDisabledReason

### Community 94 - "SecureCredentialError"
Cohesion: 0.20
Nodes (9): CryptoKit, Notification.Name, SecureCredentialError, decryptionFailed, emptyPassword, encryptionFailed, .errorDescription, sessionKeyUnavailable (+1 more)

### Community 96 - "PresenceCheckResult"
Cohesion: 0.22
Nodes (9): PresenceCheckResult, interrupted, .logName, .meansAway, nobody, present, someoneElse, unavailable (+1 more)

### Community 98 - ".evaluateTrigger"
Cohesion: 0.22
Nodes (5): LockEventKind, screenLocked, screenUnlocked, wake, willSleep

### Community 100 - "MinimalUnlockView"
Cohesion: 0.22
Nodes (5): ScanGuidanceLabel, .body, MinimalUnlockView, .body, .scanContent

### Community 102 - "ScanMedia"
Cohesion: 0.22
Nodes (7): .scanMedia, ScanAnimationView, ScanMedia, failure, idle, success, .videoResourceName

### Community 103 - "glanceApp"
Cohesion: 0.25
Nodes (3): glanceApp, .body, .settingsWindow

### Community 104 - "YawBand"
Cohesion: 0.50
Nodes (4): YawBand, left, none, right

### Community 105 - "PageState"
Cohesion: 0.50
Nodes (4): PageState, locked, noPassword, unlocked

### Community 106 - "NotchPanelStyle"
Cohesion: 0.32
Nodes (4): EnvironmentValues, NotchPanelStyle, notch, pill

### Community 107 - "UnlockTrigger"
Cohesion: 0.29
Nodes (7): UnlockTrigger, .iconName, .id, onLock, onSpace, onWake, .title

### Community 110 - "AwayLockSettingsPage"
Cohesion: 0.33
Nodes (3): AwayLockSettingsPage, .hasEnrolledFace, .presenceCaption

### Community 111 - "Silent keychain reads on ACL-gated items need kSecUseAuthenticationUIFail"
Cohesion: 0.33
Nodes (5): Acceptance gate, Fix, Pattern, Project conventions, Silent keychain reads on ACL-gated items need kSecUseAuthenticationUIFail

### Community 112 - "FrameVerdict"
Cohesion: 0.40
Nodes (5): FrameVerdict, anyFace, empty, facelessPerson, onlyMe

### Community 115 - "CameraPermission"
Cohesion: 0.50
Nodes (4): CameraPermission, denied, granted, notDetermined

### Community 118 - "InputMonitoringAccess"
Cohesion: 0.50
Nodes (4): InputMonitoringAccess, denied, granted, notDetermined

## Ambiguous Edges - Review These
- `YourFaceIcon.svg (face outline glyph for 'your face' UI)` → `Face unlock`  [AMBIGUOUS]
  glance/Assets.xcassets/YourFaceIcon.imageset/YourFaceIcon.svg · relation: references

## Knowledge Gaps
- **416 isolated node(s):** `CoreML`, `CoreVideo`, `modelNotFound`, `modelLoadFailed`, `pixelBufferCreationFailed` (+411 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 707 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **25 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `View` connect `View` to `String`, `EnrollmentSweepDirection`, `FaceLabController`, `NotchOverlayView`, `EnrollmentRingView`, `SettingsTab`, `FaceLabView`, `PillButton`, `LiveScanPreviewView`, `LoopingVideoHostView`, `RecognitionSettingsPage`, `CameraSettingsPage`, `GeneralSettingsPage`, `Content`, `YourFaceSettingsPage`, `.finish`, `SettingsGroup`, `Bool`, `AnimatedCheckmark`, `.back`, `PasswordSettingsPage`, `CameraPreviewView`, `EnrollStepView`, `IdentityCard`, `AboutSettingsPage`, `OnboardingMetrics`, `IdentityRow`, `SettingsControls.swift`, `SettingsWindowView`, `MinimalUnlockView`, `SettingsSlider`, `OnboardingMetrics.swift`, `AwayLockSettingsPage`?**
  _High betweenness centrality (0.174) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `OnboardingController` (e.g. with `.isLit()` and `CameraManager`) actually correct?**
  _`OnboardingController` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `CoreML`, `CoreVideo`, `modelNotFound` to the rest of the system?**
  _416 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `EnrollmentSweepDirection` be split into smaller, more focused modules?**
  _Cohesion score 0.060655737704918035 - nodes in this community are weakly interconnected._
- **Why does `OnboardingController` connect `OnboardingController` to `EnrollmentSweepDirection`, `NotchOverlayView`, `EnrollmentRingView`, `CameraManager`, `EnrollmentPose`, `Content`, `YourFaceSettingsPage`, `.finish`, `POCController`, `FaceRecognitionPipeline`, `NotchOverlayController`, `SwiftUI`, `.back`, `ScanFrameReading`, `PasswordSettingsPage`, `EnrollStepView`, `String`, `CameraPermissionState`, `EnrollmentTarget`, `OnboardingStep`, `NotchPanelStyle`?**
  _High betweenness centrality (0.113) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `NotchOverlayController` (e.g. with `NotchWindowController` and `ScanGuidanceTracker`) actually correct?**
  _`NotchOverlayController` has 2 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `YourFaceIcon.svg (face outline glyph for 'your face' UI)` and `Face unlock`?**
  _Edge tagged AMBIGUOUS (relation: references) - confidence is low._