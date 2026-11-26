# Graph Report - project-review-bugs-ce292d  (2026-11-27)

## Corpus Check
- 81 files · ~203,621 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 11 file(s) not represented in the graph (top: (none) 3, .plist 2, .pbxproj 1)

## Summary
- 1587 nodes · 3240 edges · 95 communities (76 shown, 19 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 276 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `18294e7e`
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
- DetectionDistanceLevel
- LivenessFrame
- UpdaterController
- CameraSettingsPage
- GeneralSettingsPage
- CameraFrame
- SpaceKeyMonitor
- LandmarkPoint
- OnboardingStep
- CameraManager
- AboutSettingsPage
- NotchOverlayController
- LoopingVideoHostView
- PasswordSettingsPage
- DetectedFace
- SecureCredentialManager
- EnrollmentTarget
- TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)
- SettingsControls.swift
- KeystrokeInjector
- AppDelegate
- LocalizedError
- CameraDeviceCatalog
- 9A452291-54E8-4856-A7F4-5689FBE74773
- POCController
- SwiftUI
- SettingsSidebar
- LivenessMode
- AutoLockInterval
- PitchBand
- Bool
- NotchSkyLight
- Foundation
- OnboardingStepViews.swift
- SettingsTabIconBadge
- HeaderAction
- CoreGraphics
- .evaluate
- convert_arcface.py
- YawBand
- UnlockTrigger
- LandmarkRegion
- IdentityCard
- LockMonitor
- String
- SettingsSlider
- ScanAnimationHostView
- Content
- LaunchAtLogin
- RecognitionSettingsPage
- MatchConfidenceLevel
- .detect
- IdentityRow
- CaseIterable
- YourFaceSettingsPage
- CameraManager.swift
- CameraPermissionState
- ScanOutcome
- glanceApp
- SecureCredentialError
- PageState
- SessionAutoLocker
- UnlockAnimationStyle
- KeystrokeError
- NavDirection
- QualityTickStrip
- SettingsMetrics
- QualityTier
- SecureFaceStore
- FaceEmbedder
- .refreshCredentialStatus

## God Nodes (most connected - your core abstractions)
1. `OnboardingController` - 82 edges
2. `NotchOverlayView` - 45 edges
3. `FaceLabController` - 43 edges
4. `FaceIdentity` - 39 edges
5. `FaceUnlockCoordinator` - 37 edges
6. `GlanceSettings` - 36 edges
7. `LivenessCue` - 33 edges
8. `LivenessFrame` - 32 edges
9. `EnrollmentPose` - 30 edges
10. `NotchOverlayController` - 29 edges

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

## Communities (95 total, 19 thin omitted)

### Community 0 - "View"
Cohesion: 0.27
Nodes (12): View, SettingsActionButton, .body, SettingsActionRow, .body, SettingsActionRowContent, .body, SettingsInfoButton (+4 more)

### Community 1 - "FaceIdentity"
Cohesion: 0.26
Nodes (5): FaceEnrollmentStore, .activeIdentities, FaceIdentity, FaceSample, .qualityTier

### Community 2 - "EnrollmentSweepDirection"
Cohesion: 0.09
Nodes (22): CyclingSweepPreview, .body, EnrollmentDirectionSweep, .body, EnrollmentSweepDirection, bottomLeft, bottomRight, down (+14 more)

### Community 3 - "FaceLabController"
Cohesion: 0.08
Nodes (20): CalibrationSample, FaceLabController, .calibrationDistributionsOverlap, .suggestedThreshold, RecognitionResult, FaceLabView, .body, .calibrationSection (+12 more)

### Community 4 - "FaceUnlockCoordinator"
Cohesion: 0.15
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
Nodes (25): .decisionStrip, LivenessCue, blink, depthPose, deviceDetected, .explanation, flatVs3D, glossGlare (+17 more)

### Community 9 - "EnrollmentSweepWindowController"
Cohesion: 0.19
Nodes (5): EnrollmentSweepOverlay, .body, EnrollmentSweepWindowController, Host, .currentPanelStyle

### Community 10 - "OnboardingController"
Cohesion: 0.09
Nodes (11): OnboardingController, .bothPermissionsGranted, .enrollmentInstruction, .enrollmentMinimumFaceWidth, .isFirstRunFlow, .nameStepPrimaryTitle, .overallEnrollmentProgress, .panelBottomRadius (+3 more)

### Community 11 - "Glance"
Cohesion: 0.08
Nodes (20): appicon.png (macOS app icon asset), Group 2.svg (large blue face-glyph for icon composition), Rectangle 6.svg (rounded-rect background layer of icon), glance-logo.svg (rounded-square logo: blue face over white rounded rect), unlockstatic.png (static frame of notch unlock animation), MenuBarIcon.svg (menu bar glyph: stylized face with 17-eyes), App icon (appicon.png), ArcFace-based Core ML model (+12 more)

### Community 12 - "SettingsTab"
Cohesion: 0.14
Nodes (13): SettingsTab, about, .badgeGradientColors, camera, debugFaceLab, general, .icon, .id (+5 more)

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
Cohesion: 0.11
Nodes (17): CollectedSample, EnrollmentPose, bottom, bottomLeft, bottomRight, center, .compassAngle, .instruction (+9 more)

### Community 18 - "LandmarkGeometry"
Cohesion: 0.11
Nodes (9): AlignedFace, AlignmentTier, fivePoint, paddedCrop, twoPoint, FaceAligner, Homography, LandmarkGeometry (+1 more)

### Community 19 - "DetectionDistanceLevel"
Cohesion: 0.20
Nodes (7): DetectionDistanceLevel, close, far, .minimumFaceWidth, .sliderIndex, standard, .title

### Community 20 - "LivenessFrame"
Cohesion: 0.13
Nodes (7): GlareSample, GlareCueExtractor, CueReading, LivenessCues, LivenessFrame, LivenessScoring, GlareCueProbe

### Community 21 - "UpdaterController"
Cohesion: 0.13
Nodes (5): UpdatePresentationDelegate, UpdaterController, .automaticallyChecksForUpdates, .isPresentingUpdateUI, Sparkle

### Community 22 - "CameraSettingsPage"
Cohesion: 0.16
Nodes (5): CameraDevice, CameraSettingsPage, .body, .isSessionUnlocked, .lockedState

### Community 23 - "GeneralSettingsPage"
Cohesion: 0.19
Nodes (8): NSScreen, .stableDisplayID, GeneralSettingsPage, .body, .displayLabel, .hasInheritedXcodePermission, .needsInputMonitoring, NamedScreen

### Community 25 - "SpaceKeyMonitor"
Cohesion: 0.13
Nodes (7): InputMonitoringAccess, denied, granted, notDetermined, SpaceKeyMonitor, .inputMonitoringAccess, .isLaunchedByXcode

### Community 26 - "LandmarkPoint"
Cohesion: 0.31
Nodes (11): .template, LandmarkPoint, baseTemplate(), depthTemplate(), gaussian(), generateLiveSequence(), generatePlanarSequence(), generateStillLiveSequence() (+3 more)

### Community 27 - "OnboardingStep"
Cohesion: 0.09
Nodes (20): EnvironmentValues, NotchPanelStyle, notch, pill, OnboardingStep, complete, enroll, intro (+12 more)

### Community 29 - "AboutSettingsPage"
Cohesion: 0.18
Nodes (7): AboutSettingsPage, .versionString, SettingsWindowView, .body, .contentPage, .header, .pageBody

### Community 30 - "NotchOverlayController"
Cohesion: 0.05
Nodes (19): NotchGeometry, .style, NotchOverlayController, .media, .scanTimeoutDuration, Phase, closed, collapsing (+11 more)

### Community 31 - "LoopingVideoHostView"
Cohesion: 0.06
Nodes (12): CameraPreviewView, PreviewHostView, LoopingVideoHostView, LoopingVideoView, GlanceLogoView, .body, .previewArea, AppearanceAdaptiveVisualEffectView (+4 more)

### Community 32 - "PasswordSettingsPage"
Cohesion: 0.13
Nodes (12): PasswordSettingsPage, .isSessionUnlocked, .lockedState, .noPasswordState, .pageState, .unlockedState, SettingsEmptyStateView, .body (+4 more)

### Community 33 - "DetectedFace"
Cohesion: 0.08
Nodes (11): DetectedFace, FaceDetector, FaceEmbedding, VisionFeaturePrintEmbedder, FaceRecognitionPipeline, FaceRecognitionResult, ScoredIdentity, EnrollFrameOutcome (+3 more)

### Community 34 - "SecureCredentialManager"
Cohesion: 0.07
Nodes (20): KeychainError, accessControlFailed, authenticationFailed, .errorDescription, itemNotFound, osStatus, unexpectedData, KeychainManager (+12 more)

### Community 35 - "EnrollmentTarget"
Cohesion: 0.29
Nodes (4): EnrollmentTarget, .identityID, newIdentity, replacing

### Community 36 - "TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)"
Cohesion: 0.29
Nodes (6): Acceptance gate (end-to-end), Fix, Fix, Pattern 1 — stale TCC identities block Input Monitoring forever, Pattern 2 — signing recipe that makes TCC grants survive rebuilds (no Apple account), TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)

### Community 37 - "SettingsControls.swift"
Cohesion: 0.18
Nodes (16): .body, .unlockedState, .unlockedState, .body, GlanceToggle, .body, SettingsCaption, .body (+8 more)

### Community 40 - "LocalizedError"
Cohesion: 0.13
Nodes (10): FaceEmbedderError, .errorDescription, noObservation, unsupportedElementType, FaceEnrollmentStoreError, .errorDescription, storeUnreadable, SecureFaceStoreError (+2 more)

### Community 42 - "9A452291-54E8-4856-A7F4-5689FBE74773"
Cohesion: 0.14
Nodes (13): author, description, name, path, author, description, name, path (+5 more)

### Community 44 - "SwiftUI"
Cohesion: 0.25
Nodes (5): AppKit, AVFoundation, Font, GlanceTheme, SwiftUI

### Community 45 - "SettingsSidebar"
Cohesion: 0.20
Nodes (4): SettingsSidebar, .body, .sessionLockIndicator, .sessionLockLabel

### Community 46 - "LivenessMode"
Cohesion: 0.18
Nodes (7): LivenessAnalyzer, LivenessMode, heavy, .id, light, .summary, .title

### Community 47 - "AutoLockInterval"
Cohesion: 0.18
Nodes (9): AutoLockInterval, .duration, fourteenDays, .id, oneDay, sevenDays, .sliderIndex, thirtyDays (+1 more)

### Community 49 - "PitchBand"
Cohesion: 0.50
Nodes (4): PitchBand, down, none, up

### Community 50 - "Bool"
Cohesion: 0.19
Nodes (7): .body, SettingsOptionTile, .body, UnlockAnimationPicker, .body, UnlockTriggerPicker, .body

### Community 51 - "NotchSkyLight"
Cohesion: 0.22
Nodes (3): NotchSkyLight, SkyLightSpaceLevel, notificationCenterAtScreenLock

### Community 52 - "Foundation"
Cohesion: 0.19
Nodes (8): ApplicationServices, Foundation, FaceRecognitionPipelineError, alignmentFailed, .errorDescription, noFaceDetected, Observation, os

### Community 53 - "OnboardingStepViews.swift"
Cohesion: 0.09
Nodes (24): .body, CompleteStepView, EnrollmentCloseButton, .body, EnrollmentTooFarChevron, .body, EnrollStepView, .body (+16 more)

### Community 54 - "SettingsTabIconBadge"
Cohesion: 0.18
Nodes (8): HoldToConfirmButton, .body, SettingsTabIcon, asset, system, SettingsTabIconBadge, .body, .glyph

### Community 55 - "HeaderAction"
Cohesion: 0.38
Nodes (3): HeaderAction, HeaderTrailingActionKey, .defaultValue

### Community 56 - "CoreGraphics"
Cohesion: 0.22
Nodes (4): CoreGraphics, LivenessFeatureExtractor, ImageIO, Vision

### Community 58 - "convert_arcface.py"
Cohesion: 0.24
Nodes (5): convert_to_coreml(), fail(), locate_or_download_onnx(), main(), verify_parity()

### Community 59 - "YawBand"
Cohesion: 0.50
Nodes (4): YawBand, left, none, right

### Community 60 - "UnlockTrigger"
Cohesion: 0.25
Nodes (7): UnlockTrigger, .iconName, .id, onLock, onSpace, onWake, .title

### Community 61 - "LandmarkRegion"
Cohesion: 0.18
Nodes (11): LandmarkRegion, faceContour, innerLips, leftEye, leftEyebrow, medianLine, nose, noseCrest (+3 more)

### Community 62 - "IdentityCard"
Cohesion: 0.21
Nodes (9): IdentityCard, .namePill, .poorCount, .qualityCaption, .ratedCount, PillActionButton, .body, PillIconButton (+1 more)

### Community 64 - "LockMonitor"
Cohesion: 0.20
Nodes (6): LockEventKind, screenLocked, screenUnlocked, wake, willSleep, LockMonitor

### Community 65 - "String"
Cohesion: 0.16
Nodes (5): .identitiesHeader, .notEnrolledState, PressKind, keyboard, mouseButton

### Community 67 - "ScanAnimationHostView"
Cohesion: 0.09
Nodes (10): MinimalUnlockView, .body, .scanContent, ScanAnimationHostView, ScanAnimationView, ScanMedia, failure, idle (+2 more)

### Community 68 - "Content"
Cohesion: 0.22
Nodes (9): Content, onboarding, scan, LivenessModePicker, .body, SettingsOptionCard, .body, SettingsOptionRow (+1 more)

### Community 69 - "LaunchAtLogin"
Cohesion: 0.40
Nodes (3): LaunchAtLogin, .isEnabled, ServiceManagement

### Community 70 - "RecognitionSettingsPage"
Cohesion: 0.20
Nodes (7): RecognitionSettingsPage, .detectionDistanceIndex, .detectionDistanceLevel, .isSessionUnlocked, .lockedState, .matchConfidenceIndex, .matchConfidenceLevel

### Community 71 - "MatchConfidenceLevel"
Cohesion: 0.22
Nodes (7): MatchConfidenceLevel, lessStrict, moreStrict, .sliderIndex, standard, .threshold, .title

### Community 73 - "IdentityRow"
Cohesion: 0.28
Nodes (4): Charts, IdentityRow, .body, .posesCaptured

### Community 74 - "CaseIterable"
Cohesion: 0.33
Nodes (4): SettingsSection, authentication, debug, glance

### Community 75 - "YourFaceSettingsPage"
Cohesion: 0.14
Nodes (12): PageStateKind, enrolled, locked, notEnrolled, unreadable, YourFaceSettingsPage, .body, .enrollmentFlowIsRunning (+4 more)

### Community 76 - "CameraManager.swift"
Cohesion: 0.33
Nodes (5): CoreImage, CameraPermission, denied, granted, notDetermined

### Community 77 - "CameraPermissionState"
Cohesion: 0.50
Nodes (4): CameraPermissionState, denied, granted, notDetermined

### Community 78 - "ScanOutcome"
Cohesion: 0.33
Nodes (6): ScanOutcome, consistentlyWrongFace, injectionFailed, matched, noResolution, spoofSuspected

### Community 79 - "glanceApp"
Cohesion: 0.25
Nodes (3): glanceApp, .body, .settingsWindow

### Community 80 - "SecureCredentialError"
Cohesion: 0.14
Nodes (11): CryptoKit, Notification.Name, SecureCredentialError, decryptionFailed, emptyPassword, encryptionFailed, .errorDescription, sessionKeyUnavailable (+3 more)

### Community 81 - "PageState"
Cohesion: 0.50
Nodes (4): PageState, locked, noPassword, unlocked

### Community 83 - "UnlockAnimationStyle"
Cohesion: 0.29
Nodes (6): UnlockAnimationStyle, .id, minimal, none, original, .title

### Community 84 - "KeystrokeError"
Cohesion: 0.33
Nodes (5): KeystrokeError, aborted, accessibilityNotGranted, .errorDescription, eventCreationFailed

### Community 85 - "NavDirection"
Cohesion: 0.67
Nodes (3): NavDirection, backward, forward

### Community 87 - "QualityTickStrip"
Cohesion: 0.40
Nodes (3): QualityTickStrip, .body, .stripWidth

### Community 89 - "QualityTier"
Cohesion: 0.40
Nodes (5): QualityTier, fair, good, poor, unrated

## Ambiguous Edges - Review These
- `YourFaceIcon.svg (face outline glyph for 'your face' UI)` → `Face unlock`  [AMBIGUOUS]
  glance/Assets.xcassets/YourFaceIcon.imageset/YourFaceIcon.svg · relation: references

## Knowledge Gaps
- **352 isolated node(s):** `CoreML`, `CoreVideo`, `modelNotFound`, `modelLoadFailed`, `pixelBufferCreationFailed` (+347 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 610 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **19 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `View` connect `View` to `EnrollmentSweepDirection`, `FaceLabController`, `NotchOverlayView`, `EnrollmentRingView`, `EnrollmentSweepWindowController`, `PillButton`, `NotchShape`, `CameraSettingsPage`, `GeneralSettingsPage`, `OnboardingStep`, `AboutSettingsPage`, `LoopingVideoHostView`, `PasswordSettingsPage`, `SettingsControls.swift`, `SettingsSidebar`, `Bool`, `OnboardingStepViews.swift`, `SettingsTabIconBadge`, `IdentityCard`, `SettingsSlider`, `ScanAnimationHostView`, `Content`, `RecognitionSettingsPage`, `IdentityRow`, `YourFaceSettingsPage`, `QualityTickStrip`?**
  _High betweenness centrality (0.201) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `OnboardingController` (e.g. with `.isLit()` and `CameraManager`) actually correct?**
  _`OnboardingController` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `CoreML`, `CoreVideo`, `modelNotFound` to the rest of the system?**
  _352 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `EnrollmentSweepDirection` be split into smaller, more focused modules?**
  _Cohesion score 0.0859465737514518 - nodes in this community are weakly interconnected._
- **Why does `OnboardingController` connect `OnboardingController` to `PasswordSettingsPage`, `DetectedFace`, `String`, `EnrollmentTarget`, `Content`, `NotchOverlayView`, `EnrollmentRingView`, `EnrollmentSweepWindowController`, `SwiftUI`, `CameraPermissionState`, `.back`, `EnrollmentPose`, `NavDirection`, `OnboardingStepViews.swift`, `OnboardingStep`, `CameraManager`, `NotchOverlayController`?**
  _High betweenness centrality (0.133) - this node is a cross-community bridge._
- **Are the 7 inferred relationships involving `FaceLabController` (e.g. with `AppEnvironment` and `CameraManager`) actually correct?**
  _`FaceLabController` has 7 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `YourFaceIcon.svg (face outline glyph for 'your face' UI)` and `Face unlock`?**
  _Edge tagged AMBIGUOUS (relation: references) - confidence is low._