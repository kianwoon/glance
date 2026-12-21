# Graph Report - project-review-bugs-ce292d  (2026-11-27)

## Corpus Check
- 81 files · ~204,928 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 12 file(s) not represented in the graph (top: (none) 4, .plist 2, .pbxproj 1)

## Summary
- 1605 nodes · 3285 edges · 88 communities (69 shown, 19 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 277 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `12025e20`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- View
- FaceIdentity
- EnrollmentSweepDirection
- FaceLabController
- FaceUnlockCoordinator
- NotchOverlayView
- GeometryLiveness
- EnrollmentRingView
- LivenessCue
- Float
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
- UpdaterController
- CameraSettingsPage
- GeneralSettingsPage
- SettingsSidebar
- SpaceKeyMonitor
- LandmarkPoint
- OnboardingStep
- CameraManager
- AboutSettingsPage
- NotchOverlayController
- PillButton
- PasswordSettingsPage
- DetectedFace
- SecureCredentialManager
- EnrollmentTarget
- TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)
- SettingsGroup
- POCController
- AppDelegate
- LocalizedError
- CameraDeviceCatalog.swift
- 9A452291-54E8-4856-A7F4-5689FBE74773
- KeystrokeInjector
- SwiftUI
- ScanMedia
- LivenessMode
- AutoLockInterval
- .back
- Bool
- SettingsControls.swift
- NotchSkyLight
- Foundation
- EnrollStepView
- SettingsTabIconBadge
- SettingsWindowView
- FaceRecognitionPipeline
- .evaluate
- convert_arcface.py
- AnimatedCheckmark
- UnlockTrigger
- LandmarkRegion
- .body
- LockMonitor
- String
- ScanAnimationHostView
- PageStateKind
- LaunchAtLogin
- OnboardingStepViews.swift
- GlareSample
- SecureCredentialError
- SessionAutoLocker
- UnlockAnimationStyle
- CaseIterable
- SettingsSlider
- CameraPermissionState
- ScanOutcome
- glanceApp
- FaceRecognitionPipelineError
- PitchBand
- YawBand
- PageState
- NavDirection
- SettingsMetrics

## God Nodes (most connected - your core abstractions)
1. `OnboardingController` - 82 edges
2. `NotchOverlayView` - 45 edges
3. `FaceLabController` - 43 edges
4. `FaceIdentity` - 39 edges
5. `FaceUnlockCoordinator` - 38 edges
6. `GlanceSettings` - 36 edges
7. `LivenessCue` - 33 edges
8. `LivenessFrame` - 32 edges
9. `EnrollmentPose` - 30 edges
10. `CameraManager` - 29 edges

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

## Communities (88 total, 19 thin omitted)

### Community 0 - "View"
Cohesion: 0.19
Nodes (16): View, SettingsActionButton, .body, SettingsActionRow, .body, SettingsActionRowContent, .body, SettingsInfoButton (+8 more)

### Community 1 - "FaceIdentity"
Cohesion: 0.05
Nodes (36): FaceEmbedder, FaceEnrollmentStore, .activeIdentities, FaceIdentity, FaceSample, .qualityTier, QualityTier, fair (+28 more)

### Community 2 - "EnrollmentSweepDirection"
Cohesion: 0.06
Nodes (27): CyclingSweepPreview, .body, EnrollmentDirectionSweep, .body, EnrollmentSweepDirection, bottomLeft, bottomRight, down (+19 more)

### Community 3 - "FaceLabController"
Cohesion: 0.08
Nodes (21): CalibrationSample, FaceLabController, .calibrationDistributionsOverlap, .suggestedThreshold, RecognitionResult, FaceLabView, .body, .calibrationSection (+13 more)

### Community 4 - "FaceUnlockCoordinator"
Cohesion: 0.15
Nodes (6): FaceUnlockCoordinator, .isEnabled, .isWithinRecentArmBurst, .matchThreshold, .scanWindowDuration, .showsUI

### Community 5 - "NotchOverlayView"
Cohesion: 0.07
Nodes (23): NotchOverlayView, .bottomRadius, .closedBodySize, .currentSize, .isMinimalScan, .isScanning, .minimalOpenBodySize, .onboardingController (+15 more)

### Community 6 - "GeometryLiveness"
Cohesion: 0.17
Nodes (5): GeometryLiveness, GeometryLivenessResult, .planarReading, GeometryTuning, PairSample

### Community 7 - "EnrollmentRingView"
Cohesion: 0.25
Nodes (5): EnrollmentRingView, .body, .diameter, .isComplete, .radius

### Community 8 - "LivenessCue"
Cohesion: 0.10
Nodes (24): LivenessCue, blink, depthPose, deviceDetected, .explanation, flatVs3D, glossGlare, .id (+16 more)

### Community 10 - "OnboardingController"
Cohesion: 0.11
Nodes (10): OnboardingController, .bothPermissionsGranted, .enrollmentInstruction, .enrollmentMinimumFaceWidth, .isFirstRunFlow, .nameStepPrimaryTitle, .overallEnrollmentProgress, .panelBottomRadius (+2 more)

### Community 11 - "Glance"
Cohesion: 0.08
Nodes (20): appicon.png (macOS app icon asset), Group 2.svg (large blue face-glyph for icon composition), Rectangle 6.svg (rounded-rect background layer of icon), glance-logo.svg (rounded-square logo: blue face over white rounded rect), unlockstatic.png (static frame of notch unlock animation), MenuBarIcon.svg (menu bar glyph: stylized face with 17-eyes), App icon (appicon.png), ArcFace-based Core ML model (+12 more)

### Community 12 - "SettingsTab"
Cohesion: 0.14
Nodes (13): SettingsTab, about, .badgeGradientColors, camera, debugFaceLab, general, .icon, .id (+5 more)

### Community 13 - "ArcFaceEmbedder"
Cohesion: 0.11
Nodes (10): CoreML, CoreVideo, ArcFaceEmbedder, ArcFaceEmbedderError, .errorDescription, modelLoadFailed, modelNotFound, pixelBufferCreationFailed (+2 more)

### Community 15 - "NotchShape"
Cohesion: 0.27
Nodes (5): BottomCorners, ContinuousCorner, NotchShape, .animatableData, Segment

### Community 16 - "GlanceSettings"
Cohesion: 0.08
Nodes (23): GlanceSettings, .autoLockInterval, .autoRetryOnce, .builtInDisplayCameraID, .defaultCameraID, .effectiveUnlockAnimationStyle, .externalDisplayCameraID, .faceDetectionSeconds (+15 more)

### Community 17 - "EnrollmentPose"
Cohesion: 0.11
Nodes (17): CollectedSample, EnrollmentPose, bottom, bottomLeft, bottomRight, center, .compassAngle, .instruction (+9 more)

### Community 18 - "LandmarkGeometry"
Cohesion: 0.08
Nodes (13): AlignedFace, AlignmentTier, fivePoint, paddedCrop, twoPoint, FaceAligner, DeviceBezelDetector, DeviceBezelObservation (+5 more)

### Community 19 - "RecognitionSettingsPage"
Cohesion: 0.09
Nodes (21): DetectionDistanceLevel, close, far, .minimumFaceWidth, .sliderIndex, standard, .title, MatchConfidenceLevel (+13 more)

### Community 20 - "LivenessFrame"
Cohesion: 0.21
Nodes (5): CueReading, LivenessCues, LivenessFrame, LivenessScoring, GlareCueProbe

### Community 21 - "UpdaterController"
Cohesion: 0.11
Nodes (7): UpdatePresentationDelegate, UpdaterController, .automaticallyChecksForUpdates, .isPresentingUpdateUI, .isUpdateCapableBuild, .updatesDisabledReason, Sparkle

### Community 22 - "CameraSettingsPage"
Cohesion: 0.18
Nodes (5): CameraDevice, CameraSettingsPage, .body, .isSessionUnlocked, .lockedState

### Community 23 - "GeneralSettingsPage"
Cohesion: 0.19
Nodes (8): NSScreen, .stableDisplayID, GeneralSettingsPage, .body, .displayLabel, .hasInheritedXcodePermission, .needsInputMonitoring, NamedScreen

### Community 24 - "SettingsSidebar"
Cohesion: 0.20
Nodes (4): SettingsSidebar, .body, .sessionLockIndicator, .sessionLockLabel

### Community 25 - "SpaceKeyMonitor"
Cohesion: 0.13
Nodes (7): InputMonitoringAccess, denied, granted, notDetermined, SpaceKeyMonitor, .inputMonitoringAccess, .isLaunchedByXcode

### Community 26 - "LandmarkPoint"
Cohesion: 0.31
Nodes (11): .template, LandmarkPoint, baseTemplate(), depthTemplate(), gaussian(), generateLiveSequence(), generatePlanarSequence(), generateStillLiveSequence() (+3 more)

### Community 27 - "OnboardingStep"
Cohesion: 0.05
Nodes (26): NotchGeometry, .style, EnvironmentValues, NotchPanelStyle, notch, pill, .currentGeometry, OnboardingStep (+18 more)

### Community 28 - "CameraManager"
Cohesion: 0.07
Nodes (9): CoreImage, CameraFrame, CameraManager, CameraPermission, denied, granted, notDetermined, FramePublisher (+1 more)

### Community 30 - "NotchOverlayController"
Cohesion: 0.07
Nodes (16): NotchOverlayController, .media, .scanTimeoutDuration, Phase, closed, collapsing, failure, onboarding (+8 more)

### Community 31 - "PillButton"
Cohesion: 0.06
Nodes (24): CameraPreviewView, PreviewHostView, Coordinator, firstTextField(), nearestTextField(), OnboardingFieldFirstResponder, PermissionRow, .body (+16 more)

### Community 32 - "PasswordSettingsPage"
Cohesion: 0.16
Nodes (12): PasswordSettingsPage, .isSessionUnlocked, .lockedState, .noPasswordState, .pageState, .unlockedState, SettingsCaption, .body (+4 more)

### Community 33 - "DetectedFace"
Cohesion: 0.15
Nodes (7): DetectedFace, FaceDetector, FaceRecognitionResult, EnrollFrameOutcome, noFace, ready, tooFar

### Community 34 - "SecureCredentialManager"
Cohesion: 0.06
Nodes (22): KeychainError, accessControlFailed, authenticationFailed, .errorDescription, itemNotFound, osStatus, unexpectedData, KeychainManager (+14 more)

### Community 35 - "EnrollmentTarget"
Cohesion: 0.29
Nodes (4): EnrollmentTarget, .identityID, newIdentity, replacing

### Community 36 - "TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)"
Cohesion: 0.29
Nodes (6): Acceptance gate (end-to-end), Fix, Fix, Pattern 1 — stale TCC identities block Input Monitoring forever, Pattern 2 — signing recipe that makes TCC grants survive rebuilds (no Apple account), TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)

### Community 37 - "SettingsGroup"
Cohesion: 0.17
Nodes (14): .body, .unlockedState, .unlockedState, .body, GlanceToggle, .body, SettingsGroup, .body (+6 more)

### Community 40 - "LocalizedError"
Cohesion: 0.10
Nodes (15): FaceEmbedderError, .errorDescription, noObservation, unsupportedElementType, FaceEnrollmentStoreError, .errorDescription, storeUnreadable, KeystrokeError (+7 more)

### Community 42 - "9A452291-54E8-4856-A7F4-5689FBE74773"
Cohesion: 0.14
Nodes (13): author, description, name, path, author, description, name, path (+5 more)

### Community 44 - "SwiftUI"
Cohesion: 0.19
Nodes (6): AppKit, AVFoundation, Charts, Font, GlanceTheme, SwiftUI

### Community 45 - "ScanMedia"
Cohesion: 0.16
Nodes (9): MinimalUnlockView, .body, .scanContent, ScanAnimationView, ScanMedia, failure, idle, success (+1 more)

### Community 46 - "LivenessMode"
Cohesion: 0.18
Nodes (7): LivenessAnalyzer, LivenessMode, heavy, .id, light, .summary, .title

### Community 47 - "AutoLockInterval"
Cohesion: 0.18
Nodes (9): AutoLockInterval, .duration, fourteenDays, .id, oneDay, sevenDays, .sliderIndex, thirtyDays (+1 more)

### Community 49 - "Bool"
Cohesion: 0.18
Nodes (6): SettingsOptionTile, .body, UnlockAnimationPicker, .body, UnlockTriggerPicker, .body

### Community 50 - "SettingsControls.swift"
Cohesion: 0.19
Nodes (11): Content, onboarding, scan, LivenessModePicker, .body, SettingsOptionCard, .body, SettingsOptionRow (+3 more)

### Community 51 - "NotchSkyLight"
Cohesion: 0.22
Nodes (3): NotchSkyLight, SkyLightSpaceLevel, notificationCenterAtScreenLock

### Community 52 - "Foundation"
Cohesion: 0.16
Nodes (10): ApplicationServices, CoreGraphics, CryptoKit, Foundation, Notification.Name, ImageIO, IOKit.hid, Observation (+2 more)

### Community 53 - "EnrollStepView"
Cohesion: 0.14
Nodes (11): EnrollmentCloseButton, .body, EnrollmentTooFarChevron, .body, EnrollStepView, .body, .cameraCluster, .cameraTopPadding (+3 more)

### Community 54 - "SettingsTabIconBadge"
Cohesion: 0.25
Nodes (6): HoldToConfirmButton, .body, SettingsTabIconBadge, .body, .glyph, .header

### Community 55 - "SettingsWindowView"
Cohesion: 0.24
Nodes (7): HeaderAction, HeaderTrailingActionKey, .defaultValue, SettingsWindowView, .body, .contentPage, .pageBody

### Community 56 - "FaceRecognitionPipeline"
Cohesion: 0.31
Nodes (3): FaceRecognitionPipeline, .minimumProminentFaceWidth, ScoredIdentity

### Community 58 - "convert_arcface.py"
Cohesion: 0.24
Nodes (5): convert_to_coreml(), fail(), locate_or_download_onnx(), main(), verify_parity()

### Community 59 - "AnimatedCheckmark"
Cohesion: 0.22
Nodes (3): AnimatedCheckmark, .body, CheckmarkShape

### Community 60 - "UnlockTrigger"
Cohesion: 0.25
Nodes (7): UnlockTrigger, .iconName, .id, onLock, onSpace, onWake, .title

### Community 61 - "LandmarkRegion"
Cohesion: 0.18
Nodes (11): LandmarkRegion, faceContour, innerLips, leftEye, leftEyebrow, medianLine, nose, noseCrest (+3 more)

### Community 64 - "LockMonitor"
Cohesion: 0.22
Nodes (6): LockEventKind, screenLocked, screenUnlocked, wake, willSleep, LockMonitor

### Community 65 - "String"
Cohesion: 0.19
Nodes (5): .identitiesHeader, .notEnrolledState, PressKind, keyboard, mouseButton

### Community 68 - "PageStateKind"
Cohesion: 0.40
Nodes (5): PageStateKind, enrolled, locked, notEnrolled, unreadable

### Community 69 - "LaunchAtLogin"
Cohesion: 0.40
Nodes (3): LaunchAtLogin, .isEnabled, ServiceManagement

### Community 70 - "OnboardingStepViews.swift"
Cohesion: 0.14
Nodes (16): .body, CompleteStepView, .body, GlanceLogoView, .body, IntroStepView, .body, NameStepView (+8 more)

### Community 72 - "SecureCredentialError"
Cohesion: 0.29
Nodes (7): SecureCredentialError, decryptionFailed, emptyPassword, encryptionFailed, .errorDescription, sessionKeyUnavailable, sessionLocked

### Community 74 - "UnlockAnimationStyle"
Cohesion: 0.29
Nodes (6): UnlockAnimationStyle, .id, minimal, none, original, .title

### Community 75 - "CaseIterable"
Cohesion: 0.33
Nodes (4): SettingsSection, authentication, debug, glance

### Community 77 - "CameraPermissionState"
Cohesion: 0.50
Nodes (4): CameraPermissionState, denied, granted, notDetermined

### Community 78 - "ScanOutcome"
Cohesion: 0.33
Nodes (6): ScanOutcome, consistentlyWrongFace, injectionFailed, matched, noResolution, spoofSuspected

### Community 79 - "glanceApp"
Cohesion: 0.25
Nodes (3): glanceApp, .body, .settingsWindow

### Community 80 - "FaceRecognitionPipelineError"
Cohesion: 0.40
Nodes (4): FaceRecognitionPipelineError, alignmentFailed, .errorDescription, noFaceDetected

### Community 81 - "PitchBand"
Cohesion: 0.50
Nodes (4): PitchBand, down, none, up

### Community 82 - "YawBand"
Cohesion: 0.50
Nodes (4): YawBand, left, none, right

### Community 83 - "PageState"
Cohesion: 0.50
Nodes (4): PageState, locked, noPassword, unlocked

### Community 85 - "NavDirection"
Cohesion: 0.67
Nodes (3): NavDirection, backward, forward

## Ambiguous Edges - Review These
- `YourFaceIcon.svg (face outline glyph for 'your face' UI)` → `Face unlock`  [AMBIGUOUS]
  glance/Assets.xcassets/YourFaceIcon.imageset/YourFaceIcon.svg · relation: references

## Knowledge Gaps
- **356 isolated node(s):** `CoreML`, `CoreVideo`, `modelNotFound`, `modelLoadFailed`, `pixelBufferCreationFailed` (+351 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 615 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **19 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `View` connect `View` to `FaceIdentity`, `EnrollmentSweepDirection`, `FaceLabController`, `NotchOverlayView`, `EnrollmentRingView`, `RecognitionSettingsPage`, `CameraSettingsPage`, `GeneralSettingsPage`, `SettingsSidebar`, `OnboardingStep`, `AboutSettingsPage`, `PillButton`, `PasswordSettingsPage`, `SettingsGroup`, `ScanMedia`, `.back`, `Bool`, `SettingsControls.swift`, `EnrollStepView`, `SettingsTabIconBadge`, `SettingsWindowView`, `AnimatedCheckmark`, `OnboardingStepViews.swift`, `SettingsSlider`?**
  _High betweenness centrality (0.187) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `OnboardingController` (e.g. with `.isLit()` and `CameraManager`) actually correct?**
  _`OnboardingController` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `CoreML`, `CoreVideo`, `modelNotFound` to the rest of the system?**
  _356 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `FaceIdentity` be split into smaller, more focused modules?**
  _Cohesion score 0.05126452494873548 - nodes in this community are weakly interconnected._
- **Why does `OnboardingController` connect `OnboardingController` to `FaceIdentity`, `EnrollmentSweepDirection`, `NotchOverlayView`, `EnrollmentRingView`, `EnrollmentPose`, `OnboardingStep`, `CameraManager`, `NotchOverlayController`, `PasswordSettingsPage`, `DetectedFace`, `EnrollmentTarget`, `POCController`, `.back`, `SettingsControls.swift`, `Foundation`, `EnrollStepView`, `FaceRecognitionPipeline`, `String`, `OnboardingStepViews.swift`, `CameraPermissionState`, `NavDirection`?**
  _High betweenness centrality (0.140) - this node is a cross-community bridge._
- **Are the 7 inferred relationships involving `FaceLabController` (e.g. with `AppEnvironment` and `CameraManager`) actually correct?**
  _`FaceLabController` has 7 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `YourFaceIcon.svg (face outline glyph for 'your face' UI)` and `Face unlock`?**
  _Edge tagged AMBIGUOUS (relation: references) - confidence is low._