# Graph Report - password-prompt-startup-a3b92c  (2026-12-21)

## Corpus Check
- 85 files · ~210,271 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 13 file(s) not represented in the graph (top: (none) 4, .plist 2, .pbxproj 1)

## Summary
- 1696 nodes · 3480 edges · 91 communities (79 shown, 12 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 293 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `6a02da38`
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
- RecognitionSettingsPage
- LivenessFrame
- CameraSettingsPage
- GeneralSettingsPage
- DetectionDistanceLevel
- SpaceKeyMonitor
- LandmarkPoint
- OnboardingStep
- YourFaceSettingsPage
- FaceRecognitionPipeline
- PillButton
- SettingsEmptyStateView
- DetectedFace
- SecureCredentialManager
- NotchOverlayController
- TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)
- View
- POCController
- AppDelegate
- LocalizedError
- .processEnrollFrame
- 9A452291-54E8-4856-A7F4-5689FBE74773
- .detect
- SwiftUI
- MinimalUnlockView
- LivenessMode
- AutoLockInterval
- Bool
- GlareSample
- NotchSkyLight
- Foundation
- ScanGuidance
- SettingsTabIconBadge
- AboutSettingsPage
- .align
- .evaluate
- convert_arcface.py
- face_detail_selftest.swift
- UnlockAnimationStyle
- LandmarkRegion
- FaceSample
- .observeScanWindow
- LockMonitor
- String
- ScanGuidanceTracker
- ScanAnimationHostView
- PageStateKind
- LaunchAtLogin
- OnboardingStepViews.swift
- IdentityCard
- SecureCredentialError
- NotchGeometry
- FaceEmbedder
- NotchWindowController
- LockEventKind
- CameraPermissionState
- ScanOutcome
- SecureFaceStore
- QualityTier
- Phase
- EnrollmentTarget
- NotchWindow
- IdentityRow
- PitchBand
- YawBand
- SettingsMetrics
- InputMonitoringAccess
- PressKind

## God Nodes (most connected - your core abstractions)
1. `OnboardingController` - 82 edges
2. `NotchOverlayView` - 46 edges
3. `FaceLabController` - 43 edges
4. `NotchOverlayController` - 41 edges
5. `FaceIdentity` - 39 edges
6. `FaceUnlockCoordinator` - 38 edges
7. `GlanceSettings` - 38 edges
8. `LivenessCue` - 33 edges
9. `LivenessFrame` - 32 edges
10. `CameraManager` - 30 edges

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

## Communities (91 total, 12 thin omitted)

### Community 0 - "SettingsControls.swift"
Cohesion: 0.15
Nodes (16): SettingsActionButton, .body, SettingsActionRow, .body, SettingsActionRowContent, .body, SettingsInfoButton, SettingsRow (+8 more)

### Community 1 - "FaceIdentity"
Cohesion: 0.22
Nodes (4): FaceEnrollmentStore, .activeIdentities, FaceIdentity, .enrollSection

### Community 2 - "EnrollmentSweepDirection"
Cohesion: 0.06
Nodes (27): CyclingSweepPreview, .body, EnrollmentDirectionSweep, .body, EnrollmentSweepDirection, bottomLeft, bottomRight, down (+19 more)

### Community 3 - "FaceLabController"
Cohesion: 0.08
Nodes (19): CalibrationSample, FaceLabController, .calibrationDistributionsOverlap, .suggestedThreshold, RecognitionResult, FaceLabView, .body, .calibrationSection (+11 more)

### Community 4 - "FaceUnlockCoordinator"
Cohesion: 0.13
Nodes (6): FaceUnlockCoordinator, .isEnabled, .isWithinRecentArmBurst, .matchThreshold, .scanWindowDuration, .showsUI

### Community 5 - "NotchOverlayView"
Cohesion: 0.05
Nodes (27): NotchOverlayView, .body, .bottomRadius, .closedBodySize, .currentSize, .isMinimalScan, .isScanning, .minimalOpenBodySize (+19 more)

### Community 6 - "GeometryLiveness"
Cohesion: 0.17
Nodes (5): GeometryLiveness, GeometryLivenessResult, .planarReading, GeometryTuning, PairSample

### Community 7 - "EnrollmentRingView"
Cohesion: 0.23
Nodes (5): EnrollmentRingView, .body, .diameter, .isComplete, .radius

### Community 8 - "LivenessCue"
Cohesion: 0.10
Nodes (25): CueReading, LivenessCue, blink, depthPose, deviceDetected, .explanation, flatVs3D, glossGlare (+17 more)

### Community 9 - "CameraManager"
Cohesion: 0.06
Nodes (11): CoreImage, CameraDeviceCatalog, CameraFrame, FaceDetailCrop, CameraManager, CameraPermission, denied, granted (+3 more)

### Community 10 - "OnboardingController"
Cohesion: 0.09
Nodes (13): NavDirection, backward, forward, OnboardingController, .bothPermissionsGranted, .enrollmentInstruction, .isFirstRunFlow, .nameStepPrimaryTitle (+5 more)

### Community 11 - "Glance"
Cohesion: 0.08
Nodes (20): appicon.png (macOS app icon asset), Group 2.svg (large blue face-glyph for icon composition), Rectangle 6.svg (rounded-rect background layer of icon), glance-logo.svg (rounded-square logo: blue face over white rounded rect), unlockstatic.png (static frame of notch unlock animation), MenuBarIcon.svg (menu bar glyph: stylized face with 17-eyes), App icon (appicon.png), ArcFace-based Core ML model (+12 more)

### Community 12 - "SettingsTab"
Cohesion: 0.08
Nodes (22): CameraDevice, SettingsSidebar, .body, .sessionLockIndicator, .sessionLockLabel, SettingsSection, authentication, debug (+14 more)

### Community 13 - "ArcFaceEmbedder"
Cohesion: 0.06
Nodes (16): CoreML, CoreVideo, ArcFaceEmbedder, ArcFaceEmbedderError, .errorDescription, modelLoadFailed, modelNotFound, pixelBufferCreationFailed (+8 more)

### Community 14 - "LoopingVideoHostView"
Cohesion: 0.06
Nodes (12): CameraPreviewView, PreviewHostView, LoopingVideoHostView, LoopingVideoView, .body, .body, .previewArea, AppearanceAdaptiveVisualEffectView (+4 more)

### Community 15 - "LiveScanPreviewView"
Cohesion: 0.06
Nodes (18): AutoFraming, LiveScanMetrics, LiveScanPreviewView, .body, .bracketColor, .isWarning, .ringColor, ScanCornerBrackets (+10 more)

### Community 16 - "GlanceSettings"
Cohesion: 0.08
Nodes (24): GlanceSettings, .autoLockInterval, .autoRetryOnce, .builtInDisplayCameraID, .defaultCameraID, .detectionDistance, .effectiveUnlockAnimationStyle, .externalDisplayCameraID (+16 more)

### Community 17 - "EnrollmentPose"
Cohesion: 0.11
Nodes (17): CollectedSample, EnrollmentPose, bottom, bottomLeft, bottomRight, center, .compassAngle, .instruction (+9 more)

### Community 18 - "LandmarkGeometry"
Cohesion: 0.32
Nodes (3): Homography, LandmarkGeometry, SimilarityNorm

### Community 19 - "RecognitionSettingsPage"
Cohesion: 0.11
Nodes (14): MatchConfidenceLevel, lessStrict, moreStrict, .sliderIndex, standard, .threshold, .title, RecognitionSettingsPage (+6 more)

### Community 20 - "LivenessFrame"
Cohesion: 0.20
Nodes (4): LivenessCues, LivenessFrame, LivenessScoring, GlareCueProbe

### Community 22 - "CameraSettingsPage"
Cohesion: 0.20
Nodes (4): CameraSettingsPage, .body, .isSessionUnlocked, .unlockedState

### Community 23 - "GeneralSettingsPage"
Cohesion: 0.22
Nodes (7): NSScreen, .stableDisplayID, GeneralSettingsPage, .displayLabel, .hasInheritedXcodePermission, .needsInputMonitoring, NamedScreen

### Community 24 - "DetectionDistanceLevel"
Cohesion: 0.15
Nodes (9): DetectionDistanceLevel, close, far, .legacyFraction, .minimumFacePixels, .modelInputMultiple, standard, .sliderIndex (+1 more)

### Community 25 - "SpaceKeyMonitor"
Cohesion: 0.18
Nodes (3): SpaceKeyMonitor, .inputMonitoringAccess, .isLaunchedByXcode

### Community 26 - "LandmarkPoint"
Cohesion: 0.31
Nodes (11): .template, LandmarkPoint, baseTemplate(), depthTemplate(), gaussian(), generateLiveSequence(), generatePlanarSequence(), generateStillLiveSequence() (+3 more)

### Community 27 - "OnboardingStep"
Cohesion: 0.09
Nodes (20): EnvironmentValues, NotchPanelStyle, notch, pill, OnboardingStep, complete, enroll, intro (+12 more)

### Community 28 - "YourFaceSettingsPage"
Cohesion: 0.18
Nodes (9): YourFaceSettingsPage, .body, .enrollmentFlowIsRunning, .faceEncryptedCard, .identitiesHeader, .lockedState, .notEnrolledState, .stateKind (+1 more)

### Community 29 - "FaceRecognitionPipeline"
Cohesion: 0.29
Nodes (3): FaceRecognitionPipeline, .minimumProminentFacePixels, ScoredIdentity

### Community 31 - "PillButton"
Cohesion: 0.14
Nodes (16): Coordinator, firstTextField(), nearestTextField(), OnboardingFieldFirstResponder, PermissionRow, .body, PillButton, .background (+8 more)

### Community 32 - "SettingsEmptyStateView"
Cohesion: 0.29
Nodes (7): .lockedState, .noPasswordState, .unlockedState, SettingsEmptyStateView, .body, SettingsPrimaryButton, .body

### Community 33 - "DetectedFace"
Cohesion: 0.19
Nodes (3): DetectedFace, FaceDetector, FaceRecognitionResult

### Community 34 - "SecureCredentialManager"
Cohesion: 0.07
Nodes (20): KeychainError, accessControlFailed, authenticationFailed, .errorDescription, itemNotFound, osStatus, unexpectedData, KeychainManager (+12 more)

### Community 35 - "NotchOverlayController"
Cohesion: 0.17
Nodes (4): NotchOverlayController, .isMinimalExpandedForGuidance, .media, .scanTimeoutDuration

### Community 36 - "TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)"
Cohesion: 0.29
Nodes (6): Acceptance gate (end-to-end), Fix, Fix, Pattern 1 — stale TCC identities block Input Monitoring forever, Pattern 2 — signing recipe that makes TCC grants survive rebuilds (no Apple account), TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)

### Community 37 - "View"
Cohesion: 0.14
Nodes (21): Content, onboarding, scan, View, .body, .body, .unlockedState, .body (+13 more)

### Community 38 - "POCController"
Cohesion: 0.06
Nodes (13): KeystrokeInjector, POCController, SessionAutoLocker, PageState, locked, noPassword, unlocked, PasswordSettingsPage (+5 more)

### Community 39 - "AppDelegate"
Cohesion: 0.05
Nodes (12): AppEnvironment, AppDelegate, glanceApp, .body, .settingsWindow, UpdatePresentationDelegate, UpdaterController, .automaticallyChecksForUpdates (+4 more)

### Community 40 - "LocalizedError"
Cohesion: 0.10
Nodes (15): FaceEnrollmentStoreError, .errorDescription, storeUnreadable, FaceRecognitionPipelineError, alignmentFailed, .errorDescription, noFaceDetected, KeystrokeError (+7 more)

### Community 41 - ".processEnrollFrame"
Cohesion: 0.22
Nodes (4): EnrollFrameOutcome, noFace, ready, tooFar

### Community 42 - "9A452291-54E8-4856-A7F4-5689FBE74773"
Cohesion: 0.14
Nodes (13): author, description, name, path, author, description, name, path (+5 more)

### Community 44 - "SwiftUI"
Cohesion: 0.21
Nodes (6): AppKit, AVFoundation, Charts, Font, GlanceTheme, SwiftUI

### Community 45 - "MinimalUnlockView"
Cohesion: 0.22
Nodes (5): ScanGuidanceLabel, .body, MinimalUnlockView, .body, .scanContent

### Community 46 - "LivenessMode"
Cohesion: 0.18
Nodes (7): LivenessAnalyzer, LivenessMode, heavy, .id, light, .summary, .title

### Community 47 - "AutoLockInterval"
Cohesion: 0.18
Nodes (9): AutoLockInterval, .duration, fourteenDays, .id, oneDay, sevenDays, .sliderIndex, thirtyDays (+1 more)

### Community 49 - "Bool"
Cohesion: 0.13
Nodes (14): LivenessModePicker, .body, .body, .body, SettingsOptionRow, .body, SettingsOptionTile, .body (+6 more)

### Community 51 - "NotchSkyLight"
Cohesion: 0.22
Nodes (3): NotchSkyLight, SkyLightSpaceLevel, notificationCenterAtScreenLock

### Community 52 - "Foundation"
Cohesion: 0.23
Nodes (6): ApplicationServices, CoreGraphics, Foundation, ImageIO, Observation, os

### Community 53 - "ScanGuidance"
Cohesion: 0.29
Nodes (7): ScanGuidance, centerFace, faceCamera, .isDistanceProblem, .message, moveBack, moveCloser

### Community 54 - "SettingsTabIconBadge"
Cohesion: 0.22
Nodes (6): HoldToConfirmButton, .body, SettingsTabIconBadge, .body, .glyph, .header

### Community 55 - "AboutSettingsPage"
Cohesion: 0.14
Nodes (9): AboutSettingsPage, .versionString, HeaderAction, HeaderTrailingActionKey, .defaultValue, SettingsWindowView, .body, .contentPage (+1 more)

### Community 56 - ".align"
Cohesion: 0.19
Nodes (6): AlignedFace, AlignmentTier, fivePoint, paddedCrop, twoPoint, FaceAligner

### Community 58 - "convert_arcface.py"
Cohesion: 0.24
Nodes (5): convert_to_coreml(), fail(), locate_or_download_onnx(), main(), verify_parity()

### Community 59 - "face_detail_selftest.swift"
Cohesion: 0.27
Nodes (5): brightness(), check(), checkMapping(), makeContext(), makeFrame()

### Community 60 - "UnlockAnimationStyle"
Cohesion: 0.14
Nodes (13): UnlockAnimationStyle, .id, minimal, none, original, .title, UnlockTrigger, .iconName (+5 more)

### Community 61 - "LandmarkRegion"
Cohesion: 0.13
Nodes (13): LandmarkRegion, faceContour, innerLips, leftEye, leftEyebrow, medianLine, nose, noseCrest (+5 more)

### Community 62 - "FaceSample"
Cohesion: 0.27
Nodes (5): FaceSample, .qualityTier, QualityTickStrip, .body, .stripWidth

### Community 63 - ".observeScanWindow"
Cohesion: 0.18
Nodes (9): ScanFrameReading, .guidance, noFace, offCenter, tooClose, tooFar, usable, ScanStats (+1 more)

### Community 67 - "ScanAnimationHostView"
Cohesion: 0.13
Nodes (7): ScanAnimationHostView, ScanAnimationView, ScanMedia, failure, idle, success, .videoResourceName

### Community 68 - "PageStateKind"
Cohesion: 0.40
Nodes (5): PageStateKind, enrolled, locked, notEnrolled, unreadable

### Community 69 - "LaunchAtLogin"
Cohesion: 0.40
Nodes (3): LaunchAtLogin, .isEnabled, ServiceManagement

### Community 70 - "OnboardingStepViews.swift"
Cohesion: 0.09
Nodes (24): .body, CompleteStepView, EnrollmentCloseButton, .body, EnrollmentTooFarChevron, .body, EnrollStepView, .body (+16 more)

### Community 71 - "IdentityCard"
Cohesion: 0.21
Nodes (9): IdentityCard, .namePill, .poorCount, .qualityCaption, .ratedCount, PillActionButton, .body, PillIconButton (+1 more)

### Community 72 - "SecureCredentialError"
Cohesion: 0.14
Nodes (11): CryptoKit, Notification.Name, SecureCredentialError, decryptionFailed, emptyPassword, encryptionFailed, .errorDescription, sessionKeyUnavailable (+3 more)

### Community 73 - "NotchGeometry"
Cohesion: 0.19
Nodes (3): NotchGeometry, .style, .currentGeometry

### Community 74 - "FaceEmbedder"
Cohesion: 0.33
Nodes (3): FaceEmbedder, .identitiesSection, .enrolledState

### Community 75 - "NotchWindowController"
Cohesion: 0.20
Nodes (3): NotchWindowController, .contentView, .isVisible

### Community 76 - "LockEventKind"
Cohesion: 0.33
Nodes (5): LockEventKind, screenLocked, screenUnlocked, wake, willSleep

### Community 77 - "CameraPermissionState"
Cohesion: 0.50
Nodes (4): CameraPermissionState, denied, granted, notDetermined

### Community 78 - "ScanOutcome"
Cohesion: 0.33
Nodes (6): ScanOutcome, consistentlyWrongFace, injectionFailed, matched, noResolution, spoofSuspected

### Community 80 - "QualityTier"
Cohesion: 0.40
Nodes (5): QualityTier, fair, good, poor, unrated

### Community 81 - "Phase"
Cohesion: 0.29
Nodes (7): Phase, closed, collapsing, failure, onboarding, scanning, success

### Community 82 - "EnrollmentTarget"
Cohesion: 0.40
Nodes (4): EnrollmentTarget, .identityID, newIdentity, replacing

### Community 83 - "NotchWindow"
Cohesion: 0.25
Nodes (3): NotchWindow, .canBecomeKey, .canBecomeMain

### Community 85 - "IdentityRow"
Cohesion: 0.38
Nodes (3): IdentityRow, .body, .posesCaptured

### Community 86 - "PitchBand"
Cohesion: 0.50
Nodes (4): PitchBand, down, none, up

### Community 87 - "YawBand"
Cohesion: 0.50
Nodes (4): YawBand, left, none, right

### Community 89 - "InputMonitoringAccess"
Cohesion: 0.50
Nodes (4): InputMonitoringAccess, denied, granted, notDetermined

### Community 90 - "PressKind"
Cohesion: 0.67
Nodes (3): PressKind, keyboard, mouseButton

## Ambiguous Edges - Review These
- `YourFaceIcon.svg (face outline glyph for 'your face' UI)` → `Face unlock`  [AMBIGUOUS]
  glance/Assets.xcassets/YourFaceIcon.imageset/YourFaceIcon.svg · relation: references

## Knowledge Gaps
- **376 isolated node(s):** `CoreML`, `CoreVideo`, `modelNotFound`, `modelLoadFailed`, `pixelBufferCreationFailed` (+371 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 651 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **12 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `View` connect `View` to `SettingsControls.swift`, `EnrollmentSweepDirection`, `FaceLabController`, `NotchOverlayView`, `EnrollmentRingView`, `SettingsTab`, `LiveScanPreviewView`, `RecognitionSettingsPage`, `CameraSettingsPage`, `GeneralSettingsPage`, `OnboardingStep`, `YourFaceSettingsPage`, `PillButton`, `SettingsEmptyStateView`, `POCController`, `MinimalUnlockView`, `Bool`, `SettingsTabIconBadge`, `AboutSettingsPage`, `FaceSample`, `OnboardingStepViews.swift`, `IdentityCard`, `IdentityRow`?**
  _High betweenness centrality (0.171) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `OnboardingController` (e.g. with `.isLit()` and `CameraManager`) actually correct?**
  _`OnboardingController` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `CoreML`, `CoreVideo`, `modelNotFound` to the rest of the system?**
  _376 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `EnrollmentSweepDirection` be split into smaller, more focused modules?**
  _Cohesion score 0.060655737704918035 - nodes in this community are weakly interconnected._
- **Why does `OnboardingController` connect `OnboardingController` to `SettingsEmptyStateView`, `String`, `EnrollmentSweepDirection`, `NotchOverlayView`, `View`, `EnrollmentRingView`, `OnboardingStepViews.swift`, `CameraManager`, `.processEnrollFrame`, `SwiftUI`, `CameraPermissionState`, `.back`, `EnrollmentPose`, `EnrollmentTarget`, `.present`, `OnboardingStep`, `FaceRecognitionPipeline`?**
  _High betweenness centrality (0.142) - this node is a cross-community bridge._
- **Are the 7 inferred relationships involving `FaceLabController` (e.g. with `AppEnvironment` and `CameraManager`) actually correct?**
  _`FaceLabController` has 7 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `YourFaceIcon.svg (face outline glyph for 'your face' UI)` and `Face unlock`?**
  _Edge tagged AMBIGUOUS (relation: references) - confidence is low._