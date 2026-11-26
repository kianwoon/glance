# Graph Report - project-review-bugs-ce292d  (2026-11-27)

## Corpus Check
- 81 files · ~204,713 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 12 file(s) not represented in the graph (top: (none) 4, .plist 2, .pbxproj 1)

## Summary
- 1603 nodes · 3278 edges · 85 communities (70 shown, 15 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 277 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `88cd6460`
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
- EnrollmentSweepWindowController
- OnboardingController
- Glance
- SettingsTab
- ArcFaceEmbedder
- PillButton
- NotchShape
- GlanceSettings
- EnrollmentPose
- LandmarkGeometry
- RecognitionSettingsPage
- LivenessFrame
- UpdaterController
- CameraSettingsPage
- GeneralSettingsPage
- CameraFrame
- SpaceKeyMonitor
- LandmarkPoint
- OnboardingStep
- CameraManager
- AppEnvironment
- NotchOverlayController
- LoopingVideoHostView
- SettingsCaption
- FaceRecognitionPipeline
- SecureCredentialManager
- EnrollmentTarget
- TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)
- SettingsGroup
- POCController
- AppDelegate
- LocalizedError
- CameraDeviceCatalog
- 9A452291-54E8-4856-A7F4-5689FBE74773
- SwiftUI
- ScanMedia
- LivenessMode
- AutoLockInterval
- .back
- UnlockAnimationPicker
- Bool
- NotchSkyLight
- Foundation
- View
- SettingsTabIconBadge
- SettingsWindowView
- .align
- .evaluate
- convert_arcface.py
- .finish
- UnlockAnimationStyle
- LandmarkRegion
- IdentityCard
- LockMonitor
- String
- UpdatePresentationDelegate
- ScanAnimationHostView
- PageStateKind
- LaunchAtLogin
- NameStepView
- GlareCueExtractor
- .detect
- IdentityRow
- YourFaceSettingsPage
- CameraPermissionState
- ScanOutcome
- glanceApp
- SecureCredentialManager.swift
- NavDirection
- FaceSample
- SettingsMetrics
- QualityTier
- .start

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

## Communities (85 total, 15 thin omitted)

### Community 0 - "SettingsControls.swift"
Cohesion: 0.11
Nodes (20): CoreImage, SettingsActionButton, .body, SettingsActionRow, .body, SettingsActionRowContent, .body, SettingsInfoButton (+12 more)

### Community 1 - "FaceIdentity"
Cohesion: 0.22
Nodes (6): FaceEmbedder, FaceEnrollmentStore, .activeIdentities, FaceIdentity, .enrollSection, .identitiesSection

### Community 2 - "EnrollmentSweepDirection"
Cohesion: 0.09
Nodes (22): CyclingSweepPreview, .body, EnrollmentDirectionSweep, .body, EnrollmentSweepDirection, bottomLeft, bottomRight, down (+14 more)

### Community 3 - "FaceLabController"
Cohesion: 0.08
Nodes (19): CalibrationSample, FaceLabController, .calibrationDistributionsOverlap, .suggestedThreshold, RecognitionResult, FaceLabView, .body, .calibrationSection (+11 more)

### Community 4 - "FaceUnlockCoordinator"
Cohesion: 0.15
Nodes (6): FaceUnlockCoordinator, .isEnabled, .isWithinRecentArmBurst, .matchThreshold, .scanWindowDuration, .showsUI

### Community 5 - "NotchOverlayView"
Cohesion: 0.06
Nodes (24): NotchOverlayView, .body, .bottomRadius, .closedBodySize, .currentSize, .isMinimalScan, .isScanning, .minimalOpenBodySize (+16 more)

### Community 6 - "GeometryLiveness"
Cohesion: 0.18
Nodes (5): GeometryLiveness, GeometryLivenessResult, .planarReading, GeometryTuning, PairSample

### Community 7 - "EnrollmentRingView"
Cohesion: 0.23
Nodes (5): EnrollmentRingView, .body, .diameter, .isComplete, .radius

### Community 8 - "LivenessCue"
Cohesion: 0.10
Nodes (25): CueReading, LivenessCue, blink, depthPose, deviceDetected, .explanation, flatVs3D, glossGlare (+17 more)

### Community 9 - "EnrollmentSweepWindowController"
Cohesion: 0.17
Nodes (5): EnrollmentSweepOverlay, .body, EnrollmentSweepWindowController, Host, .currentPanelStyle

### Community 10 - "OnboardingController"
Cohesion: 0.11
Nodes (10): OnboardingController, .bothPermissionsGranted, .enrollmentInstruction, .enrollmentMinimumFaceWidth, .isFirstRunFlow, .nameStepPrimaryTitle, .overallEnrollmentProgress, .panelBottomRadius (+2 more)

### Community 11 - "Glance"
Cohesion: 0.08
Nodes (20): appicon.png (macOS app icon asset), Group 2.svg (large blue face-glyph for icon composition), Rectangle 6.svg (rounded-rect background layer of icon), glance-logo.svg (rounded-square logo: blue face over white rounded rect), unlockstatic.png (static frame of notch unlock animation), MenuBarIcon.svg (menu bar glyph: stylized face with 17-eyes), App icon (appicon.png), ArcFace-based Core ML model (+12 more)

### Community 12 - "SettingsTab"
Cohesion: 0.08
Nodes (21): SettingsSidebar, .body, .sessionLockIndicator, .sessionLockLabel, SettingsSection, authentication, debug, glance (+13 more)

### Community 13 - "ArcFaceEmbedder"
Cohesion: 0.11
Nodes (10): CoreML, CoreVideo, ArcFaceEmbedder, ArcFaceEmbedderError, .errorDescription, modelLoadFailed, modelNotFound, pixelBufferCreationFailed (+2 more)

### Community 14 - "PillButton"
Cohesion: 0.14
Nodes (16): Coordinator, firstTextField(), nearestTextField(), OnboardingFieldFirstResponder, PermissionRow, .body, PillButton, .background (+8 more)

### Community 15 - "NotchShape"
Cohesion: 0.12
Nodes (9): BottomCorners, ContinuousCorner, NotchShape, .animatableData, Segment, AnimatedCheckmark, .body, CheckmarkShape (+1 more)

### Community 16 - "GlanceSettings"
Cohesion: 0.08
Nodes (23): GlanceSettings, .autoLockInterval, .autoRetryOnce, .builtInDisplayCameraID, .defaultCameraID, .effectiveUnlockAnimationStyle, .externalDisplayCameraID, .faceDetectionSeconds (+15 more)

### Community 17 - "EnrollmentPose"
Cohesion: 0.08
Nodes (24): EnrollmentPose, bottom, bottomLeft, bottomRight, center, .compassAngle, .instruction, left (+16 more)

### Community 18 - "LandmarkGeometry"
Cohesion: 0.30
Nodes (3): Homography, LandmarkGeometry, SimilarityNorm

### Community 19 - "RecognitionSettingsPage"
Cohesion: 0.10
Nodes (20): DetectionDistanceLevel, close, far, .minimumFaceWidth, .sliderIndex, standard, .title, MatchConfidenceLevel (+12 more)

### Community 20 - "LivenessFrame"
Cohesion: 0.14
Nodes (5): GlareSample, LivenessCues, LivenessFrame, LivenessScoring, GlareCueProbe

### Community 21 - "UpdaterController"
Cohesion: 0.17
Nodes (6): UpdaterController, .automaticallyChecksForUpdates, .isPresentingUpdateUI, .isUpdateCapableBuild, .updatesDisabledReason, Sparkle

### Community 22 - "CameraSettingsPage"
Cohesion: 0.20
Nodes (4): CameraDevice, CameraSettingsPage, .body, .isSessionUnlocked

### Community 23 - "GeneralSettingsPage"
Cohesion: 0.21
Nodes (8): NSScreen, .stableDisplayID, GeneralSettingsPage, .body, .displayLabel, .hasInheritedXcodePermission, .needsInputMonitoring, NamedScreen

### Community 25 - "SpaceKeyMonitor"
Cohesion: 0.13
Nodes (7): InputMonitoringAccess, denied, granted, notDetermined, SpaceKeyMonitor, .inputMonitoringAccess, .isLaunchedByXcode

### Community 26 - "LandmarkPoint"
Cohesion: 0.31
Nodes (11): .template, LandmarkPoint, baseTemplate(), depthTemplate(), gaussian(), generateLiveSequence(), generatePlanarSequence(), generateStillLiveSequence() (+3 more)

### Community 27 - "OnboardingStep"
Cohesion: 0.06
Nodes (26): Content, onboarding, scan, EnvironmentValues, NotchPanelStyle, notch, pill, OnboardingStep (+18 more)

### Community 28 - "CameraManager"
Cohesion: 0.17
Nodes (5): CameraManager, CameraPermission, denied, granted, notDetermined

### Community 29 - "AppEnvironment"
Cohesion: 0.22
Nodes (3): AppEnvironment, AboutSettingsPage, .versionString

### Community 30 - "NotchOverlayController"
Cohesion: 0.05
Nodes (19): NotchGeometry, .style, NotchOverlayController, .media, .scanTimeoutDuration, Phase, closed, collapsing (+11 more)

### Community 31 - "LoopingVideoHostView"
Cohesion: 0.06
Nodes (11): CameraPreviewView, PreviewHostView, LoopingVideoHostView, LoopingVideoView, .body, .previewArea, AppearanceAdaptiveVisualEffectView, VisualEffectView (+3 more)

### Community 32 - "SettingsCaption"
Cohesion: 0.16
Nodes (13): .lockedState, .lockedState, .noPasswordState, .unlockedState, .lockedState, .lockedState, .unreadableState, SettingsCaption (+5 more)

### Community 33 - "FaceRecognitionPipeline"
Cohesion: 0.06
Nodes (16): DetectedFace, FaceDetector, FaceEmbedderError, .errorDescription, noObservation, unsupportedElementType, FaceEmbedding, VisionFeaturePrintEmbedder (+8 more)

### Community 34 - "SecureCredentialManager"
Cohesion: 0.06
Nodes (27): KeychainError, accessControlFailed, authenticationFailed, .errorDescription, itemNotFound, osStatus, unexpectedData, KeychainManager (+19 more)

### Community 35 - "EnrollmentTarget"
Cohesion: 0.15
Nodes (8): EnrollFrameOutcome, noFace, ready, tooFar, EnrollmentTarget, .identityID, newIdentity, replacing

### Community 36 - "TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)"
Cohesion: 0.29
Nodes (6): Acceptance gate (end-to-end), Fix, Fix, Pattern 1 — stale TCC identities block Input Monitoring forever, Pattern 2 — signing recipe that makes TCC grants survive rebuilds (no Apple account), TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)

### Community 37 - "SettingsGroup"
Cohesion: 0.19
Nodes (13): .body, .unlockedState, .unlockedState, .faceEncryptedCard, .identitiesHeader, GlanceToggle, .body, SettingsGroup (+5 more)

### Community 38 - "POCController"
Cohesion: 0.05
Nodes (17): KeystrokeError, aborted, accessibilityNotGranted, .errorDescription, eventCreationFailed, KeystrokeInjector, POCController, SessionAutoLocker (+9 more)

### Community 40 - "LocalizedError"
Cohesion: 0.13
Nodes (8): FaceEnrollmentStoreError, .errorDescription, storeUnreadable, SecureFaceStore, .exists, SecureFaceStoreError, .errorDescription, sessionLocked

### Community 42 - "9A452291-54E8-4856-A7F4-5689FBE74773"
Cohesion: 0.14
Nodes (13): author, description, name, path, author, description, name, path (+5 more)

### Community 44 - "SwiftUI"
Cohesion: 0.28
Nodes (4): AppKit, AVFoundation, Charts, SwiftUI

### Community 45 - "ScanMedia"
Cohesion: 0.16
Nodes (9): MinimalUnlockView, .body, .scanContent, ScanAnimationView, ScanMedia, failure, idle, success (+1 more)

### Community 46 - "LivenessMode"
Cohesion: 0.18
Nodes (7): LivenessAnalyzer, LivenessMode, heavy, .id, light, .summary, .title

### Community 47 - "AutoLockInterval"
Cohesion: 0.18
Nodes (9): AutoLockInterval, .duration, fourteenDays, .id, oneDay, sevenDays, .sliderIndex, thirtyDays (+1 more)

### Community 49 - "UnlockAnimationPicker"
Cohesion: 0.18
Nodes (7): Font, GlanceTheme, .body, UnlockAnimationPicker, .body, UnlockStillThumbnail, .body

### Community 50 - "Bool"
Cohesion: 0.20
Nodes (9): LivenessModePicker, .body, SettingsOptionCard, .body, SettingsOptionRow, .body, SettingsOptionTile, UnlockTriggerPicker (+1 more)

### Community 51 - "NotchSkyLight"
Cohesion: 0.22
Nodes (3): NotchSkyLight, SkyLightSpaceLevel, notificationCenterAtScreenLock

### Community 52 - "Foundation"
Cohesion: 0.23
Nodes (6): ApplicationServices, CoreGraphics, Foundation, ImageIO, Observation, os

### Community 53 - "View"
Cohesion: 0.13
Nodes (23): View, .body, CompleteStepView, EnrollmentCloseButton, .body, EnrollmentTooFarChevron, .body, EnrollStepView (+15 more)

### Community 54 - "SettingsTabIconBadge"
Cohesion: 0.22
Nodes (6): HoldToConfirmButton, .body, SettingsTabIconBadge, .body, .glyph, .header

### Community 55 - "SettingsWindowView"
Cohesion: 0.24
Nodes (7): HeaderAction, HeaderTrailingActionKey, .defaultValue, SettingsWindowView, .body, .contentPage, .pageBody

### Community 56 - ".align"
Cohesion: 0.22
Nodes (6): AlignedFace, AlignmentTier, fivePoint, paddedCrop, twoPoint, FaceAligner

### Community 58 - "convert_arcface.py"
Cohesion: 0.24
Nodes (5): convert_to_coreml(), fail(), locate_or_download_onnx(), main(), verify_parity()

### Community 60 - "UnlockAnimationStyle"
Cohesion: 0.14
Nodes (13): UnlockAnimationStyle, .id, minimal, none, original, .title, UnlockTrigger, .iconName (+5 more)

### Community 61 - "LandmarkRegion"
Cohesion: 0.13
Nodes (13): LandmarkRegion, faceContour, innerLips, leftEye, leftEyebrow, medianLine, nose, noseCrest (+5 more)

### Community 62 - "IdentityCard"
Cohesion: 0.21
Nodes (10): IdentityCard, .body, .namePill, .poorCount, .qualityCaption, .ratedCount, PillActionButton, .body (+2 more)

### Community 64 - "LockMonitor"
Cohesion: 0.22
Nodes (6): LockEventKind, screenLocked, screenUnlocked, wake, willSleep, LockMonitor

### Community 65 - "String"
Cohesion: 0.27
Nodes (4): .notEnrolledState, PressKind, keyboard, mouseButton

### Community 68 - "PageStateKind"
Cohesion: 0.40
Nodes (5): PageStateKind, enrolled, locked, notEnrolled, unreadable

### Community 69 - "LaunchAtLogin"
Cohesion: 0.40
Nodes (3): LaunchAtLogin, .isEnabled, ServiceManagement

### Community 70 - "NameStepView"
Cohesion: 0.50
Nodes (3): NameStepView, .body, .trimmedName

### Community 73 - "IdentityRow"
Cohesion: 0.38
Nodes (3): IdentityRow, .body, .posesCaptured

### Community 75 - "YourFaceSettingsPage"
Cohesion: 0.21
Nodes (5): YourFaceSettingsPage, .body, .enrolledState, .enrollmentFlowIsRunning, .stateKind

### Community 77 - "CameraPermissionState"
Cohesion: 0.50
Nodes (4): CameraPermissionState, denied, granted, notDetermined

### Community 78 - "ScanOutcome"
Cohesion: 0.33
Nodes (6): ScanOutcome, consistentlyWrongFace, injectionFailed, matched, noResolution, spoofSuspected

### Community 79 - "glanceApp"
Cohesion: 0.25
Nodes (3): glanceApp, .body, .settingsWindow

### Community 80 - "SecureCredentialManager.swift"
Cohesion: 0.29
Nodes (4): CryptoKit, Notification.Name, IOKit.hid, OSLog

### Community 85 - "NavDirection"
Cohesion: 0.67
Nodes (3): NavDirection, backward, forward

### Community 87 - "FaceSample"
Cohesion: 0.21
Nodes (5): FaceSample, .qualityTier, QualityTickStrip, .body, .stripWidth

### Community 89 - "QualityTier"
Cohesion: 0.40
Nodes (5): QualityTier, fair, good, poor, unrated

## Ambiguous Edges - Review These
- `YourFaceIcon.svg (face outline glyph for 'your face' UI)` → `Face unlock`  [AMBIGUOUS]
  glance/Assets.xcassets/YourFaceIcon.imageset/YourFaceIcon.svg · relation: references

## Knowledge Gaps
- **356 isolated node(s):** `CoreML`, `CoreVideo`, `modelNotFound`, `modelLoadFailed`, `pixelBufferCreationFailed` (+351 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 615 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **15 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `View` connect `View` to `SettingsControls.swift`, `EnrollmentSweepDirection`, `FaceLabController`, `NotchOverlayView`, `EnrollmentRingView`, `EnrollmentSweepWindowController`, `SettingsTab`, `PillButton`, `NotchShape`, `RecognitionSettingsPage`, `CameraSettingsPage`, `GeneralSettingsPage`, `OnboardingStep`, `AppEnvironment`, `SettingsCaption`, `SettingsGroup`, `POCController`, `ScanMedia`, `UnlockAnimationPicker`, `Bool`, `SettingsTabIconBadge`, `SettingsWindowView`, `IdentityCard`, `NameStepView`, `IdentityRow`, `YourFaceSettingsPage`, `FaceSample`?**
  _High betweenness centrality (0.184) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `OnboardingController` (e.g. with `.isLit()` and `CameraManager`) actually correct?**
  _`OnboardingController` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `CoreML`, `CoreVideo`, `modelNotFound` to the rest of the system?**
  _356 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `SettingsControls.swift` be split into smaller, more focused modules?**
  _Cohesion score 0.11083743842364532 - nodes in this community are weakly interconnected._
- **Why does `OnboardingController` connect `OnboardingController` to `SettingsCaption`, `FaceRecognitionPipeline`, `String`, `EnrollmentTarget`, `NotchOverlayView`, `NameStepView`, `EnrollmentRingView`, `EnrollmentSweepWindowController`, `.finish`, `SwiftUI`, `CameraPermissionState`, `.back`, `EnrollmentPose`, `NavDirection`, `View`, `OnboardingStep`, `CameraManager`, `NotchOverlayController`?**
  _High betweenness centrality (0.138) - this node is a cross-community bridge._
- **Are the 7 inferred relationships involving `FaceLabController` (e.g. with `AppEnvironment` and `CameraManager`) actually correct?**
  _`FaceLabController` has 7 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `YourFaceIcon.svg (face outline glyph for 'your face' UI)` and `Face unlock`?**
  _Edge tagged AMBIGUOUS (relation: references) - confidence is low._