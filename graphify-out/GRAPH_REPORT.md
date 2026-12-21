# Graph Report - glance  (2026-12-21)

## Corpus Check
- 93 files · ~213,930 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 12 file(s) not represented in the graph (top: (none) 3, .plist 2, .pbxproj 1)

## Summary
- 1788 nodes · 3681 edges · 105 communities (84 shown, 21 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 322 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `c9589473`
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
- Float
- LoopingVideoHostView
- LiveScanPreviewView
- GlanceSettings
- EnrollmentPose
- LandmarkGeometry
- RecognitionSettingsPage
- LivenessFrame
- .runCountdownThenLock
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
- .processEnrollFrame
- SecureCredentialManager
- NotchWindowController
- TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)
- SettingsGroup
- DetectedFace
- AppDelegate
- LocalizedError
- PresenceProbe
- 9A452291-54E8-4856-A7F4-5689FBE74773
- ScanGuidance
- SwiftUI
- MinimalUnlockView
- NotchShape
- AutoLockInterval
- String
- View
- GlareCueExtractor
- NotchSkyLight
- Foundation
- ArcFaceEmbedder
- SettingsSidebar
- SettingsTabIconBadge
- CameraFrame
- .evaluate
- convert_arcface.py
- face_detail_selftest.swift
- UnlockAnimationStyle
- LandmarkRegion
- OnboardingStepViews.swift
- .observeScanWindow
- LockMonitor
- PasswordSettingsPage
- ScanAnimationHostView
- FramePublisher
- LaunchAtLogin
- EnrollStepView
- IdentityCard
- ScanFrameReading
- UnlockTrigger
- NotchGeometry
- CaseIterable
- AwayLockSettingsPage
- CameraPermissionState
- ScanOutcome
- PitchBand
- QualityTier
- .check
- EnrollmentTarget
- SpaceKeyMonitor.swift
- CameraDeviceCatalog
- IdentityRow
- FaceRecognitionPipelineError
- SettingsMetrics
- .detect
- .body
- ScanMedia
- .refreshCredentialStatus
- SettingsWindowView
- PageStateKind
- .hide
- Phase
- SettingsSteppedSliderRowContent
- GlanceTheme
- SettingsSlider
- NavDirection
- CameraPermission
- glare_cue_probe.swift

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

## Communities (105 total, 21 thin omitted)

### Community 0 - "String"
Cohesion: 0.24
Nodes (9): .body, SettingsInfoButton, .body, SettingsRow, .body, SettingsRowContent, .body, SettingsSegmentedRowContent (+1 more)

### Community 1 - "FaceIdentity"
Cohesion: 0.22
Nodes (6): FaceEmbedder, FaceEnrollmentStore, .activeIdentities, FaceIdentity, FaceSample, .qualityTier

### Community 2 - "EnrollmentSweepDirection"
Cohesion: 0.06
Nodes (27): CyclingSweepPreview, .body, EnrollmentDirectionSweep, .body, EnrollmentSweepDirection, bottomLeft, bottomRight, down (+19 more)

### Community 3 - "FaceLabController"
Cohesion: 0.08
Nodes (20): CalibrationSample, FaceLabController, .calibrationDistributionsOverlap, .suggestedThreshold, RecognitionResult, FaceLabView, .body, .calibrationSection (+12 more)

### Community 4 - "FaceUnlockCoordinator"
Cohesion: 0.14
Nodes (5): FaceUnlockCoordinator, .isWithinRecentArmBurst, .matchThreshold, .scanWindowDuration, .showsUI

### Community 5 - "NotchOverlayView"
Cohesion: 0.07
Nodes (24): NotchOverlayView, .awayCountdown, .bottomRadius, .closedBodySize, .currentSize, .isMinimalScan, .isScanning, .minimalOpenBodySize (+16 more)

### Community 6 - "GeometryLiveness"
Cohesion: 0.17
Nodes (5): GeometryLiveness, GeometryLivenessResult, .planarReading, GeometryTuning, PairSample

### Community 7 - "EnrollmentRingView"
Cohesion: 0.23
Nodes (5): EnrollmentRingView, .body, .diameter, .isComplete, .radius

### Community 8 - "LivenessCue"
Cohesion: 0.06
Nodes (36): .decisionStrip, LivenessAnalyzer, LivenessCue, blink, depthPose, deviceDetected, .explanation, flatVs3D (+28 more)

### Community 10 - "OnboardingController"
Cohesion: 0.12
Nodes (9): OnboardingController, .bothPermissionsGranted, .enrollmentInstruction, .isFirstRunFlow, .nameStepPrimaryTitle, .overallEnrollmentProgress, .panelBottomRadius, .panelSize (+1 more)

### Community 11 - "Glance"
Cohesion: 0.08
Nodes (20): appicon.png (macOS app icon asset), Group 2.svg (large blue face-glyph for icon composition), Rectangle 6.svg (rounded-rect background layer of icon), glance-logo.svg (rounded-square logo: blue face over white rounded rect), unlockstatic.png (static frame of notch unlock animation), MenuBarIcon.svg (menu bar glyph: stylized face with 17-eyes), App icon (appicon.png), ArcFace-based Core ML model (+12 more)

### Community 12 - "SettingsTab"
Cohesion: 0.12
Nodes (15): SettingsTab, about, appearance, awayLock, .badgeGradientColors, camera, debugFaceLab, general (+7 more)

### Community 13 - "Float"
Cohesion: 0.15
Nodes (6): FaceEmbedderError, .errorDescription, noObservation, unsupportedElementType, FaceEmbedding, VisionFeaturePrintEmbedder

### Community 14 - "LoopingVideoHostView"
Cohesion: 0.06
Nodes (11): CameraPreviewView, PreviewHostView, LoopingVideoHostView, LoopingVideoView, .body, .previewArea, AppearanceAdaptiveVisualEffectView, VisualEffectView (+3 more)

### Community 15 - "LiveScanPreviewView"
Cohesion: 0.14
Nodes (8): AutoFraming, LiveScanMetrics, LiveScanPreviewView, .body, .bracketColor, .isWarning, .ringColor, ScanCornerBrackets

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

### Community 21 - ".runCountdownThenLock"
Cohesion: 0.06
Nodes (28): AwayLockCountdownView, .body, AwayLockCountdown, AwayLockMonitor, AwayLockIdleInterval, .duration, fiveMinutes, .id (+20 more)

### Community 22 - "CameraSettingsPage"
Cohesion: 0.21
Nodes (4): CameraDevice, CameraSettingsPage, .isSessionUnlocked, .lockedState

### Community 23 - "GeneralSettingsPage"
Cohesion: 0.17
Nodes (10): NSScreen, .stableDisplayID, GeneralSettingsPage, .body, .displayLabel, .hasInheritedXcodePermission, .needsInputMonitoring, NamedScreen (+2 more)

### Community 24 - "NotchOverlayController"
Cohesion: 0.17
Nodes (4): NotchOverlayController, .isMinimalExpandedForGuidance, .media, .scanTimeoutDuration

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
Cohesion: 0.15
Nodes (8): YourFaceSettingsPage, .body, .enrolledState, .enrollmentFlowIsRunning, .faceEncryptedCard, .lockedState, .stateKind, .unreadableState

### Community 29 - "DetectionDistanceLevel"
Cohesion: 0.15
Nodes (9): DetectionDistanceLevel, close, far, .legacyFraction, .minimumFacePixels, .modelInputMultiple, standard, .sliderIndex (+1 more)

### Community 31 - "PillButton"
Cohesion: 0.14
Nodes (16): Coordinator, firstTextField(), nearestTextField(), OnboardingFieldFirstResponder, PermissionRow, .body, PillButton, .background (+8 more)

### Community 32 - "POCController"
Cohesion: 0.07
Nodes (8): KeystrokeError, aborted, accessibilityNotGranted, .errorDescription, eventCreationFailed, KeystrokeInjector, POCController, SessionAutoLocker

### Community 33 - ".processEnrollFrame"
Cohesion: 0.25
Nodes (4): EnrollFrameOutcome, noFace, ready, tooFar

### Community 34 - "SecureCredentialManager"
Cohesion: 0.06
Nodes (29): CryptoKit, KeychainError, accessControlFailed, authenticationFailed, .errorDescription, itemNotFound, osStatus, unexpectedData (+21 more)

### Community 35 - "NotchWindowController"
Cohesion: 0.12
Nodes (6): NotchWindow, .canBecomeKey, .canBecomeMain, NotchWindowController, .contentView, .isVisible

### Community 36 - "TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)"
Cohesion: 0.29
Nodes (6): Acceptance gate (end-to-end), Fix, Fix, Pattern 1 — stale TCC identities block Input Monitoring forever, Pattern 2 — signing recipe that makes TCC grants survive rebuilds (no Apple account), TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)

### Community 37 - "SettingsGroup"
Cohesion: 0.13
Nodes (16): AboutSettingsPage, .body, .versionString, AppearanceSettingsPage, .body, .unlockedState, .unlockedState, GlanceToggle (+8 more)

### Community 38 - "DetectedFace"
Cohesion: 0.19
Nodes (3): DetectedFace, FaceDetector, FaceRecognitionResult

### Community 39 - "AppDelegate"
Cohesion: 0.05
Nodes (12): AppEnvironment, AppDelegate, glanceApp, .body, .settingsWindow, UpdatePresentationDelegate, UpdaterController, .automaticallyChecksForUpdates (+4 more)

### Community 40 - "LocalizedError"
Cohesion: 0.13
Nodes (8): FaceEnrollmentStoreError, .errorDescription, storeUnreadable, SecureFaceStore, .exists, SecureFaceStoreError, .errorDescription, sessionLocked

### Community 41 - "PresenceProbe"
Cohesion: 0.25
Nodes (5): FrameVerdict, counts, noFace, unrecognized, PresenceProbe

### Community 42 - "9A452291-54E8-4856-A7F4-5689FBE74773"
Cohesion: 0.14
Nodes (13): author, description, name, path, author, description, name, path (+5 more)

### Community 43 - "ScanGuidance"
Cohesion: 0.19
Nodes (8): ScanGuidance, centerFace, faceCamera, .isDistanceProblem, .message, moveBack, moveCloser, ScanGuidanceTracker

### Community 44 - "SwiftUI"
Cohesion: 0.29
Nodes (4): AppKit, AVFoundation, Charts, SwiftUI

### Community 45 - "MinimalUnlockView"
Cohesion: 0.25
Nodes (4): ScanGuidanceLabel, .body, MinimalUnlockView, .scanContent

### Community 46 - "NotchShape"
Cohesion: 0.13
Nodes (8): BottomCorners, ContinuousCorner, NotchShape, .animatableData, Segment, AnimatedCheckmark, .body, CheckmarkShape

### Community 47 - "AutoLockInterval"
Cohesion: 0.18
Nodes (9): AutoLockInterval, .duration, fourteenDays, .id, oneDay, sevenDays, .sliderIndex, thirtyDays (+1 more)

### Community 48 - "String"
Cohesion: 0.25
Nodes (5): PasswordStepView, .body, PressKind, keyboard, mouseButton

### Community 49 - "View"
Cohesion: 0.13
Nodes (21): View, LivenessModePicker, .body, SettingsActionButton, .body, SettingsActionRow, .body, SettingsActionRowContent (+13 more)

### Community 51 - "NotchSkyLight"
Cohesion: 0.22
Nodes (3): NotchSkyLight, SkyLightSpaceLevel, notificationCenterAtScreenLock

### Community 52 - "Foundation"
Cohesion: 0.25
Nodes (5): ApplicationServices, CoreGraphics, Foundation, Observation, os

### Community 53 - "ArcFaceEmbedder"
Cohesion: 0.11
Nodes (10): CoreML, CoreVideo, ArcFaceEmbedder, ArcFaceEmbedderError, .errorDescription, modelLoadFailed, modelNotFound, pixelBufferCreationFailed (+2 more)

### Community 54 - "SettingsSidebar"
Cohesion: 0.20
Nodes (4): SettingsSidebar, .body, .sessionLockIndicator, .sessionLockLabel

### Community 55 - "SettingsTabIconBadge"
Cohesion: 0.15
Nodes (9): HoldToConfirmButton, .body, SettingsTabIcon, asset, system, SettingsTabIconBadge, .body, .glyph (+1 more)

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

### Community 61 - "LandmarkRegion"
Cohesion: 0.18
Nodes (11): LandmarkRegion, faceContour, innerLips, leftEye, leftEyebrow, medianLine, nose, noseCrest (+3 more)

### Community 62 - "OnboardingStepViews.swift"
Cohesion: 0.15
Nodes (15): .body, CompleteStepView, .body, GlanceLogoView, .body, IntroStepView, .body, NameStepView (+7 more)

### Community 64 - "LockMonitor"
Cohesion: 0.22
Nodes (6): LockEventKind, screenLocked, screenUnlocked, wake, willSleep, LockMonitor

### Community 65 - "PasswordSettingsPage"
Cohesion: 0.18
Nodes (10): PasswordSettingsPage, .isSessionUnlocked, .lockedState, .noPasswordState, .pageState, .unlockedState, SettingsEmptyStateView, .body (+2 more)

### Community 69 - "LaunchAtLogin"
Cohesion: 0.40
Nodes (3): LaunchAtLogin, .isEnabled, ServiceManagement

### Community 70 - "EnrollStepView"
Cohesion: 0.14
Nodes (11): EnrollmentCloseButton, .body, EnrollmentTooFarChevron, .body, EnrollStepView, .body, .cameraCluster, .cameraTopPadding (+3 more)

### Community 71 - "IdentityCard"
Cohesion: 0.14
Nodes (13): IdentityCard, .body, .namePill, .poorCount, .qualityCaption, .ratedCount, PillActionButton, .body (+5 more)

### Community 72 - "ScanFrameReading"
Cohesion: 0.29
Nodes (7): ScanFrameReading, .guidance, noFace, offCenter, tooClose, tooFar, usable

### Community 73 - "UnlockTrigger"
Cohesion: 0.29
Nodes (7): UnlockTrigger, .iconName, .id, onLock, onSpace, onWake, .title

### Community 74 - "NotchGeometry"
Cohesion: 0.24
Nodes (3): NotchGeometry, .style, .currentGeometry

### Community 75 - "CaseIterable"
Cohesion: 0.33
Nodes (4): SettingsSection, authentication, debug, glance

### Community 76 - "AwayLockSettingsPage"
Cohesion: 0.33
Nodes (3): AwayLockSettingsPage, .hasEnrolledFace, .presenceCaption

### Community 77 - "CameraPermissionState"
Cohesion: 0.50
Nodes (4): CameraPermissionState, denied, granted, notDetermined

### Community 78 - "ScanOutcome"
Cohesion: 0.33
Nodes (6): ScanOutcome, consistentlyWrongFace, injectionFailed, matched, noResolution, spoofSuspected

### Community 79 - "PitchBand"
Cohesion: 0.21
Nodes (8): PitchBand, down, none, up, YawBand, left, none, right

### Community 80 - "QualityTier"
Cohesion: 0.40
Nodes (5): QualityTier, fair, good, poor, unrated

### Community 82 - "EnrollmentTarget"
Cohesion: 0.16
Nodes (6): EnrollmentTarget, .identityID, newIdentity, replacing, .identitiesHeader, .notEnrolledState

### Community 85 - "IdentityRow"
Cohesion: 0.38
Nodes (3): IdentityRow, .body, .posesCaptured

### Community 86 - "FaceRecognitionPipelineError"
Cohesion: 0.40
Nodes (4): FaceRecognitionPipelineError, alignmentFailed, .errorDescription, noFaceDetected

### Community 90 - ".detect"
Cohesion: 0.19
Nodes (4): DeviceBezelDetector, DeviceBezelObservation, LivenessFeatureExtractor, Vision

### Community 92 - "ScanMedia"
Cohesion: 0.22
Nodes (8): .body, .scanMedia, ScanAnimationView, ScanMedia, failure, idle, success, .videoResourceName

### Community 93 - ".refreshCredentialStatus"
Cohesion: 0.40
Nodes (3): .body, .body, .body

### Community 94 - "SettingsWindowView"
Cohesion: 0.27
Nodes (6): HeaderAction, HeaderTrailingActionKey, .defaultValue, SettingsWindowView, .body, .contentPage

### Community 95 - "PageStateKind"
Cohesion: 0.40
Nodes (5): PageStateKind, enrolled, locked, notEnrolled, unreadable

### Community 97 - "Phase"
Cohesion: 0.25
Nodes (8): Phase, awayCountdown, closed, collapsing, failure, onboarding, scanning, success

### Community 102 - "NavDirection"
Cohesion: 0.67
Nodes (3): NavDirection, backward, forward

### Community 103 - "CameraPermission"
Cohesion: 0.50
Nodes (4): CameraPermission, denied, granted, notDetermined

## Ambiguous Edges - Review These
- `YourFaceIcon.svg (face outline glyph for 'your face' UI)` → `Face unlock`  [AMBIGUOUS]
  glance/Assets.xcassets/YourFaceIcon.imageset/YourFaceIcon.svg · relation: references

## Knowledge Gaps
- **406 isolated node(s):** `CoreML`, `CoreVideo`, `modelNotFound`, `modelLoadFailed`, `pixelBufferCreationFailed` (+401 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 690 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **21 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `View` connect `View` to `String`, `EnrollmentSweepDirection`, `FaceLabController`, `NotchOverlayView`, `EnrollmentRingView`, `LiveScanPreviewView`, `RecognitionSettingsPage`, `.runCountdownThenLock`, `CameraSettingsPage`, `GeneralSettingsPage`, `OnboardingStep`, `YourFaceSettingsPage`, `PillButton`, `SettingsGroup`, `MinimalUnlockView`, `NotchShape`, `String`, `SettingsSidebar`, `SettingsTabIconBadge`, `OnboardingStepViews.swift`, `PasswordSettingsPage`, `EnrollStepView`, `IdentityCard`, `AwayLockSettingsPage`, `IdentityRow`, `SettingsWindowView`, `SettingsSteppedSliderRowContent`, `SettingsSlider`?**
  _High betweenness centrality (0.185) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `OnboardingController` (e.g. with `.isLit()` and `CameraManager`) actually correct?**
  _`OnboardingController` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `CoreML`, `CoreVideo`, `modelNotFound` to the rest of the system?**
  _406 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `EnrollmentSweepDirection` be split into smaller, more focused modules?**
  _Cohesion score 0.060655737704918035 - nodes in this community are weakly interconnected._
- **Why does `OnboardingController` connect `OnboardingController` to `EnrollmentSweepDirection`, `NotchOverlayView`, `EnrollmentRingView`, `CameraManager`, `EnrollmentPose`, `OnboardingStep`, `YourFaceSettingsPage`, `FaceRecognitionPipeline`, `POCController`, `.processEnrollFrame`, `SwiftUI`, `String`, `OnboardingStepViews.swift`, `PasswordSettingsPage`, `.back`, `EnrollStepView`, `CameraPermissionState`, `EnrollmentTarget`, `.show`, `NavDirection`?**
  _High betweenness centrality (0.137) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `NotchOverlayController` (e.g. with `NotchWindowController` and `ScanGuidanceTracker`) actually correct?**
  _`NotchOverlayController` has 2 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `YourFaceIcon.svg (face outline glyph for 'your face' UI)` and `Face unlock`?**
  _Edge tagged AMBIGUOUS (relation: references) - confidence is low._