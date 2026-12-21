# Graph Report - lock-when-you-leave  (2026-12-21)

## Corpus Check
- 92 files · ~213,767 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 13 file(s) not represented in the graph (top: (none) 4, .plist 2, .pbxproj 1)

## Summary
- 1786 nodes · 3677 edges · 108 communities (87 shown, 21 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 318 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `15df22d8`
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
- Float
- LoopingVideoHostView
- LiveScanPreviewView
- GlanceSettings
- EnrollmentPose
- LandmarkGeometry
- RecognitionSettingsPage
- LivenessFrame
- AwayLockIdleInterval
- CameraSettingsPage
- GeneralSettingsPage
- NotchOverlayController
- SpaceKeyMonitor
- LandmarkPoint
- OnboardingStep
- YourFaceSettingsPage
- DetectionDistanceLevel
- FaceRecognitionPipeline
- PillButton
- POCController
- .recognize
- SecureCredentialManager
- NotchWindowController
- TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)
- .body
- DetectedFace
- AppDelegate
- SecureFaceStore
- Sendable
- 9A452291-54E8-4856-A7F4-5689FBE74773
- ScanGuidance
- SwiftUI
- MinimalUnlockView
- LivenessMode
- AutoLockInterval
- String
- View
- CoreGraphics
- NotchSkyLight
- Foundation
- ArcFaceEmbedderError
- UpdatePresentationDelegate
- SettingsTabIconBadge
- CameraFrame
- .evaluate
- convert_arcface.py
- face_detail_selftest.swift
- UnlockAnimationStyle
- LandmarkRegion
- .back
- .observeScanWindow
- .isScreenActuallyLocked
- SettingsEmptyStateView
- UpdaterController
- ScanAnimationHostView
- FramePublisher
- LaunchAtLogin
- EnrollStepView
- IdentityCard
- glanceApp
- AppEnvironment
- NotchGeometry
- AwayLockSettingsSection
- CameraPermissionState
- ScanOutcome
- PitchBand
- FaceSample
- YawBand
- EnrollmentTarget
- SecureCredentialManager.swift
- .start
- IdentityRow
- LocalizedError
- Bool
- .evaluateTrigger
- .detect
- .body
- ScanMedia
- ArcFaceEmbedder
- SettingsWindowView
- KeystrokeError
- .hide
- Phase
- SecureCredentialError
- SettingsSlider
- FaceEmbedderError
- CameraPermission
- FaceEnrollmentStore.swift
- InputMonitoringAccess
- PressKind
- UpdaterController.swift

## God Nodes (most connected - your core abstractions)
1. `OnboardingController` - 82 edges
2. `NotchOverlayView` - 48 edges
3. `NotchOverlayController` - 44 edges
4. `FaceLabController` - 43 edges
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

## Communities (108 total, 21 thin omitted)

### Community 0 - "SettingsControls.swift"
Cohesion: 0.18
Nodes (16): .body, SettingsActionButton, .body, SettingsActionRow, .body, SettingsActionRowContent, .body, SettingsInfoButton (+8 more)

### Community 1 - "FaceIdentity"
Cohesion: 0.24
Nodes (4): FaceEmbedder, FaceEnrollmentStore, .activeIdentities, FaceIdentity

### Community 2 - "EnrollmentSweepDirection"
Cohesion: 0.06
Nodes (27): CyclingSweepPreview, .body, EnrollmentDirectionSweep, .body, EnrollmentSweepDirection, bottomLeft, bottomRight, down (+19 more)

### Community 3 - "FaceLabController"
Cohesion: 0.08
Nodes (21): Charts, CalibrationSample, FaceLabController, .calibrationDistributionsOverlap, .suggestedThreshold, RecognitionResult, FaceLabView, .body (+13 more)

### Community 4 - "FaceUnlockCoordinator"
Cohesion: 0.15
Nodes (5): FaceUnlockCoordinator, .isWithinRecentArmBurst, .matchThreshold, .scanWindowDuration, .showsUI

### Community 5 - "NotchOverlayView"
Cohesion: 0.07
Nodes (24): NotchOverlayView, .awayCountdown, .bottomRadius, .closedBodySize, .currentSize, .isMinimalScan, .isScanning, .minimalOpenBodySize (+16 more)

### Community 6 - "GeometryLiveness"
Cohesion: 0.17
Nodes (5): GeometryLiveness, GeometryLivenessResult, .planarReading, GeometryTuning, PairSample

### Community 7 - "EnrollmentRingView"
Cohesion: 0.11
Nodes (12): AnimatedCheckmark, .body, CheckmarkShape, EnrollmentRingView, .body, .diameter, .isComplete, .radius (+4 more)

### Community 8 - "LivenessCue"
Cohesion: 0.10
Nodes (25): .decisionStrip, LivenessCue, blink, depthPose, deviceDetected, .explanation, flatVs3D, glossGlare (+17 more)

### Community 10 - "OnboardingController"
Cohesion: 0.10
Nodes (12): NavDirection, backward, forward, OnboardingController, .bothPermissionsGranted, .enrollmentInstruction, .isFirstRunFlow, .nameStepPrimaryTitle (+4 more)

### Community 11 - "Glance"
Cohesion: 0.08
Nodes (20): appicon.png (macOS app icon asset), Group 2.svg (large blue face-glyph for icon composition), Rectangle 6.svg (rounded-rect background layer of icon), glance-logo.svg (rounded-square logo: blue face over white rounded rect), unlockstatic.png (static frame of notch unlock animation), MenuBarIcon.svg (menu bar glyph: stylized face with 17-eyes), App icon (appicon.png), ArcFace-based Core ML model (+12 more)

### Community 12 - "SettingsTab"
Cohesion: 0.08
Nodes (21): SettingsSidebar, .body, .sessionLockIndicator, .sessionLockLabel, SettingsSection, authentication, debug, glance (+13 more)

### Community 14 - "LoopingVideoHostView"
Cohesion: 0.06
Nodes (14): CameraPreviewView, PreviewHostView, LoopingVideoHostView, LoopingVideoView, GlanceLogoView, .body, UnlockGlyphView, .body (+6 more)

### Community 15 - "LiveScanPreviewView"
Cohesion: 0.09
Nodes (13): AutoFraming, LiveScanMetrics, LiveScanPreviewView, .body, .bracketColor, .isWarning, .ringColor, ScanCornerBrackets (+5 more)

### Community 16 - "GlanceSettings"
Cohesion: 0.07
Nodes (27): GlanceSettings, .autoLockInterval, .autoRetryOnce, .awayLockEnabled, .awayLockIdleInterval, .awayLockPresenceMode, .builtInDisplayCameraID, .defaultCameraID (+19 more)

### Community 17 - "EnrollmentPose"
Cohesion: 0.11
Nodes (17): CollectedSample, EnrollmentPose, bottom, bottomLeft, bottomRight, center, .compassAngle, .instruction (+9 more)

### Community 18 - "LandmarkGeometry"
Cohesion: 0.11
Nodes (9): AlignedFace, AlignmentTier, fivePoint, paddedCrop, twoPoint, FaceAligner, Homography, LandmarkGeometry (+1 more)

### Community 19 - "RecognitionSettingsPage"
Cohesion: 0.12
Nodes (14): MatchConfidenceLevel, lessStrict, moreStrict, .sliderIndex, standard, .threshold, .title, RecognitionSettingsPage (+6 more)

### Community 20 - "LivenessFrame"
Cohesion: 0.15
Nodes (5): GlareSample, CueReading, LivenessCues, LivenessFrame, LivenessScoring

### Community 21 - "AwayLockIdleInterval"
Cohesion: 0.05
Nodes (30): AwayLockCountdownView, .body, AwayLockCountdown, AwayLockMonitor, AwayLockIdleInterval, .duration, fiveMinutes, .id (+22 more)

### Community 22 - "CameraSettingsPage"
Cohesion: 0.18
Nodes (5): CameraDevice, CameraSettingsPage, .body, .isSessionUnlocked, .lockedState

### Community 23 - "GeneralSettingsPage"
Cohesion: 0.22
Nodes (7): NSScreen, .stableDisplayID, GeneralSettingsPage, .displayLabel, .hasInheritedXcodePermission, .needsInputMonitoring, NamedScreen

### Community 24 - "NotchOverlayController"
Cohesion: 0.19
Nodes (4): NotchOverlayController, .isMinimalExpandedForGuidance, .media, .scanTimeoutDuration

### Community 25 - "SpaceKeyMonitor"
Cohesion: 0.18
Nodes (3): SpaceKeyMonitor, .inputMonitoringAccess, .isLaunchedByXcode

### Community 26 - "LandmarkPoint"
Cohesion: 0.31
Nodes (11): .template, LandmarkPoint, baseTemplate(), depthTemplate(), gaussian(), generateLiveSequence(), generatePlanarSequence(), generateStillLiveSequence() (+3 more)

### Community 27 - "OnboardingStep"
Cohesion: 0.06
Nodes (27): Content, awayCountdown, onboarding, scan, EnvironmentValues, NotchPanelStyle, notch, pill (+19 more)

### Community 28 - "YourFaceSettingsPage"
Cohesion: 0.11
Nodes (13): PageStateKind, enrolled, locked, notEnrolled, unreadable, YourFaceSettingsPage, .body, .enrolledState (+5 more)

### Community 29 - "DetectionDistanceLevel"
Cohesion: 0.15
Nodes (9): DetectionDistanceLevel, close, far, .legacyFraction, .minimumFacePixels, .modelInputMultiple, standard, .sliderIndex (+1 more)

### Community 30 - "FaceRecognitionPipeline"
Cohesion: 0.26
Nodes (3): PresenceProbe, FaceRecognitionPipeline, .minimumProminentFacePixels

### Community 31 - "PillButton"
Cohesion: 0.14
Nodes (16): Coordinator, firstTextField(), nearestTextField(), OnboardingFieldFirstResponder, PermissionRow, .body, PillButton, .background (+8 more)

### Community 32 - "POCController"
Cohesion: 0.06
Nodes (13): KeystrokeInjector, POCController, SessionAutoLocker, PageState, locked, noPassword, unlocked, PasswordSettingsPage (+5 more)

### Community 33 - ".recognize"
Cohesion: 0.20
Nodes (6): FaceRecognitionResult, ScoredIdentity, EnrollFrameOutcome, noFace, ready, tooFar

### Community 34 - "SecureCredentialManager"
Cohesion: 0.07
Nodes (20): KeychainError, accessControlFailed, authenticationFailed, .errorDescription, itemNotFound, osStatus, unexpectedData, KeychainManager (+12 more)

### Community 35 - "NotchWindowController"
Cohesion: 0.12
Nodes (6): NotchWindow, .canBecomeKey, .canBecomeMain, NotchWindowController, .contentView, .isVisible

### Community 36 - "TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)"
Cohesion: 0.29
Nodes (6): Acceptance gate (end-to-end), Fix, Fix, Pattern 1 — stale TCC identities block Input Monitoring forever, Pattern 2 — signing recipe that makes TCC grants survive rebuilds (no Apple account), TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)

### Community 37 - ".body"
Cohesion: 0.17
Nodes (17): .body, .unlockedState, .body, .unlockedState, .body, GlanceToggle, .body, SettingsCaption (+9 more)

### Community 41 - "Sendable"
Cohesion: 0.40
Nodes (4): FrameVerdict, counts, noFace, unrecognized

### Community 42 - "9A452291-54E8-4856-A7F4-5689FBE74773"
Cohesion: 0.14
Nodes (13): author, description, name, path, author, description, name, path (+5 more)

### Community 43 - "ScanGuidance"
Cohesion: 0.20
Nodes (8): ScanGuidance, centerFace, faceCamera, .isDistanceProblem, .message, moveBack, moveCloser, ScanGuidanceTracker

### Community 44 - "SwiftUI"
Cohesion: 0.21
Nodes (5): AppKit, AVFoundation, Font, GlanceTheme, SwiftUI

### Community 45 - "MinimalUnlockView"
Cohesion: 0.25
Nodes (4): ScanGuidanceLabel, .body, MinimalUnlockView, .scanContent

### Community 46 - "LivenessMode"
Cohesion: 0.18
Nodes (7): LivenessAnalyzer, LivenessMode, heavy, .id, light, .summary, .title

### Community 47 - "AutoLockInterval"
Cohesion: 0.18
Nodes (9): AutoLockInterval, .duration, fourteenDays, .id, oneDay, sevenDays, .sliderIndex, thirtyDays (+1 more)

### Community 48 - "String"
Cohesion: 0.28
Nodes (3): NameStepView, .body, .trimmedName

### Community 49 - "View"
Cohesion: 0.18
Nodes (11): View, LivenessModePicker, .body, SettingsOptionCard, .body, SettingsOptionRow, .body, UnlockAnimationPicker (+3 more)

### Community 50 - "CoreGraphics"
Cohesion: 0.15
Nodes (6): CoreGraphics, GlareCueExtractor, LivenessFeatureExtractor, ImageIO, GlareCueProbe, Vision

### Community 51 - "NotchSkyLight"
Cohesion: 0.22
Nodes (3): NotchSkyLight, SkyLightSpaceLevel, notificationCenterAtScreenLock

### Community 52 - "Foundation"
Cohesion: 0.29
Nodes (4): ApplicationServices, Foundation, Observation, os

### Community 53 - "ArcFaceEmbedderError"
Cohesion: 0.18
Nodes (9): CoreML, CoreVideo, ArcFaceEmbedderError, .errorDescription, modelLoadFailed, modelNotFound, pixelBufferCreationFailed, unexpectedInputSize (+1 more)

### Community 55 - "SettingsTabIconBadge"
Cohesion: 0.25
Nodes (6): HoldToConfirmButton, .body, SettingsTabIconBadge, .body, .glyph, .header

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
Cohesion: 0.14
Nodes (13): UnlockAnimationStyle, .id, minimal, none, original, .title, UnlockTrigger, .iconName (+5 more)

### Community 61 - "LandmarkRegion"
Cohesion: 0.18
Nodes (11): LandmarkRegion, faceContour, innerLips, leftEye, leftEyebrow, medianLine, nose, noseCrest (+3 more)

### Community 62 - ".back"
Cohesion: 0.16
Nodes (10): .body, CompleteStepView, IntroStepView, .body, PasswordStepView, .body, PermissionsStepView, .body (+2 more)

### Community 63 - ".observeScanWindow"
Cohesion: 0.17
Nodes (9): ScanFrameReading, .guidance, noFace, offCenter, tooClose, tooFar, usable, ScanStats (+1 more)

### Community 65 - "SettingsEmptyStateView"
Cohesion: 0.33
Nodes (6): .noPasswordState, .unlockedState, SettingsEmptyStateView, .body, SettingsPrimaryButton, .body

### Community 66 - "UpdaterController"
Cohesion: 0.18
Nodes (5): UpdaterController, .automaticallyChecksForUpdates, .isPresentingUpdateUI, .isUpdateCapableBuild, .updatesDisabledReason

### Community 69 - "LaunchAtLogin"
Cohesion: 0.40
Nodes (3): LaunchAtLogin, .isEnabled, ServiceManagement

### Community 70 - "EnrollStepView"
Cohesion: 0.18
Nodes (8): EnrollmentCloseButton, .body, EnrollStepView, .body, .cameraTopPadding, .guidedInstructionLabel, .instructionLabel, .showsCloseButton

### Community 71 - "IdentityCard"
Cohesion: 0.21
Nodes (9): IdentityCard, .namePill, .poorCount, .qualityCaption, .ratedCount, PillActionButton, .body, PillIconButton (+1 more)

### Community 72 - "glanceApp"
Cohesion: 0.25
Nodes (3): glanceApp, .body, .settingsWindow

### Community 73 - "AppEnvironment"
Cohesion: 0.25
Nodes (3): AppEnvironment, AboutSettingsPage, .versionString

### Community 74 - "NotchGeometry"
Cohesion: 0.24
Nodes (3): NotchGeometry, .style, .currentGeometry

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

### Community 80 - "FaceSample"
Cohesion: 0.18
Nodes (10): FaceSample, .qualityTier, QualityTier, fair, good, poor, unrated, QualityTickStrip (+2 more)

### Community 81 - "YawBand"
Cohesion: 0.50
Nodes (4): YawBand, left, none, right

### Community 82 - "EnrollmentTarget"
Cohesion: 0.16
Nodes (6): EnrollmentTarget, .identityID, newIdentity, replacing, .identitiesHeader, .notEnrolledState

### Community 83 - "SecureCredentialManager.swift"
Cohesion: 0.29
Nodes (4): CryptoKit, Notification.Name, IOKit.hid, OSLog

### Community 85 - "IdentityRow"
Cohesion: 0.38
Nodes (3): IdentityRow, .body, .posesCaptured

### Community 86 - "LocalizedError"
Cohesion: 0.20
Nodes (7): FaceRecognitionPipelineError, alignmentFailed, .errorDescription, noFaceDetected, SecureFaceStoreError, .errorDescription, sessionLocked

### Community 88 - "Bool"
Cohesion: 0.16
Nodes (5): SettingsOptionTile, .body, UnlockTriggerPicker, .body, SettingsMetrics

### Community 89 - ".evaluateTrigger"
Cohesion: 0.22
Nodes (5): LockEventKind, screenLocked, screenUnlocked, wake, willSleep

### Community 92 - "ScanMedia"
Cohesion: 0.22
Nodes (8): .body, .scanMedia, ScanAnimationView, ScanMedia, failure, idle, success, .videoResourceName

### Community 94 - "SettingsWindowView"
Cohesion: 0.24
Nodes (7): HeaderAction, HeaderTrailingActionKey, .defaultValue, SettingsWindowView, .body, .contentPage, .pageBody

### Community 95 - "KeystrokeError"
Cohesion: 0.33
Nodes (5): KeystrokeError, aborted, accessibilityNotGranted, .errorDescription, eventCreationFailed

### Community 97 - "Phase"
Cohesion: 0.25
Nodes (8): Phase, awayCountdown, closed, collapsing, failure, onboarding, scanning, success

### Community 100 - "SecureCredentialError"
Cohesion: 0.29
Nodes (7): SecureCredentialError, decryptionFailed, emptyPassword, encryptionFailed, .errorDescription, sessionKeyUnavailable, sessionLocked

### Community 102 - "FaceEmbedderError"
Cohesion: 0.40
Nodes (4): FaceEmbedderError, .errorDescription, noObservation, unsupportedElementType

### Community 103 - "CameraPermission"
Cohesion: 0.50
Nodes (4): CameraPermission, denied, granted, notDetermined

### Community 104 - "FaceEnrollmentStore.swift"
Cohesion: 0.50
Nodes (3): FaceEnrollmentStoreError, .errorDescription, storeUnreadable

### Community 105 - "InputMonitoringAccess"
Cohesion: 0.50
Nodes (4): InputMonitoringAccess, denied, granted, notDetermined

### Community 106 - "PressKind"
Cohesion: 0.67
Nodes (3): PressKind, keyboard, mouseButton

## Ambiguous Edges - Review These
- `YourFaceIcon.svg (face outline glyph for 'your face' UI)` → `Face unlock`  [AMBIGUOUS]
  glance/Assets.xcassets/YourFaceIcon.imageset/YourFaceIcon.svg · relation: references

## Knowledge Gaps
- **406 isolated node(s):** `CoreML`, `CoreVideo`, `modelNotFound`, `modelLoadFailed`, `pixelBufferCreationFailed` (+401 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 689 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **21 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `View` connect `View` to `SettingsControls.swift`, `EnrollmentSweepDirection`, `FaceLabController`, `NotchOverlayView`, `EnrollmentRingView`, `SettingsTab`, `LoopingVideoHostView`, `LiveScanPreviewView`, `RecognitionSettingsPage`, `AwayLockIdleInterval`, `CameraSettingsPage`, `GeneralSettingsPage`, `OnboardingStep`, `YourFaceSettingsPage`, `PillButton`, `POCController`, `.body`, `MinimalUnlockView`, `String`, `SettingsTabIconBadge`, `.back`, `SettingsEmptyStateView`, `EnrollStepView`, `IdentityCard`, `AppEnvironment`, `AwayLockSettingsSection`, `FaceSample`, `IdentityRow`, `Bool`, `SettingsWindowView`, `SettingsSlider`?**
  _High betweenness centrality (0.206) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `OnboardingController` (e.g. with `.isLit()` and `CameraManager`) actually correct?**
  _`OnboardingController` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `CoreML`, `CoreVideo`, `modelNotFound` to the rest of the system?**
  _406 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `EnrollmentSweepDirection` be split into smaller, more focused modules?**
  _Cohesion score 0.060655737704918035 - nodes in this community are weakly interconnected._
- **Why does `OnboardingController` connect `OnboardingController` to `POCController`, `.recognize`, `EnrollmentSweepDirection`, `.show`, `SettingsEmptyStateView`, `NotchOverlayView`, `EnrollStepView`, `EnrollmentRingView`, `CameraManager`, `SwiftUI`, `CameraPermissionState`, `String`, `EnrollmentPose`, `EnrollmentTarget`, `.back`, `OnboardingStep`, `YourFaceSettingsPage`, `FaceRecognitionPipeline`?**
  _High betweenness centrality (0.127) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `NotchOverlayController` (e.g. with `NotchWindowController` and `ScanGuidanceTracker`) actually correct?**
  _`NotchOverlayController` has 2 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `YourFaceIcon.svg (face outline glyph for 'your face' UI)` and `Face unlock`?**
  _Edge tagged AMBIGUOUS (relation: references) - confidence is low._