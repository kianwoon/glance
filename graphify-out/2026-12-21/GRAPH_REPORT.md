# Graph Report - glance  (2026-12-21)

## Corpus Check
- 85 files · ~210,483 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 12 file(s) not represented in the graph (top: (none) 3, .plist 2, .pbxproj 1)

## Summary
- 1697 nodes · 3487 edges · 102 communities (83 shown, 19 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 293 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `7470c551`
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
- EnrollmentSweepWindowController
- CameraSettingsPage
- GeneralSettingsPage
- DetectionDistanceLevel
- SpaceKeyMonitor
- LandmarkPoint
- OnboardingStep
- YourFaceSettingsPage
- FaceRecognitionPipeline
- PillButton
- PasswordSettingsPage
- DetectedFace
- SecureCredentialManager
- NotchOverlayController
- TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)
- SettingsCaption
- KeystrokeInjector
- AppDelegate
- LocalizedError
- EnrollFrameOutcome
- 9A452291-54E8-4856-A7F4-5689FBE74773
- .detect
- SwiftUI
- MinimalUnlockView
- LivenessAnalyzer
- AutoLockInterval
- .back
- Bool
- CoreGraphics
- NotchSkyLight
- Foundation
- ScanGuidance
- .finish
- View
- CameraFrame
- .evaluate
- convert_arcface.py
- face_detail_selftest.swift
- UnlockAnimationStyle
- LandmarkRegion
- QualityTickStrip
- .observeScanWindow
- LockMonitor
- .reloadIfUnlocked
- .body
- ScanAnimationHostView
- FramePublisher
- LaunchAtLogin
- EnrollStepView
- IdentityCard
- SecureCredentialError
- NotchGeometry
- Content
- NotchWindowController
- SettingsSection
- CameraPermissionState
- ScanOutcome
- SecureFaceStore
- QualityTier
- Phase
- EnrollmentTarget
- NotchWindow
- .start
- IdentityRow
- POCController
- SettingsMetrics
- InputMonitoringAccess
- PressKind
- .body
- SessionAutoLocker
- UnlockTrigger
- HeaderAction
- KeystrokeError
- ScanMedia
- SettingsSidebar
- SettingsSlider
- .refreshCredentialStatus
- CameraPermission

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

## Communities (102 total, 19 thin omitted)

### Community 0 - "SettingsControls.swift"
Cohesion: 0.14
Nodes (20): SettingsActionButton, .body, SettingsActionRow, .body, SettingsActionRowContent, .body, .body, SettingsInfoButton (+12 more)

### Community 1 - "FaceIdentity"
Cohesion: 0.25
Nodes (5): FaceEnrollmentStore, .activeIdentities, FaceIdentity, FaceSample, .qualityTier

### Community 2 - "EnrollmentSweepDirection"
Cohesion: 0.09
Nodes (22): CyclingSweepPreview, .body, EnrollmentDirectionSweep, .body, EnrollmentSweepDirection, bottomLeft, bottomRight, down (+14 more)

### Community 3 - "FaceLabController"
Cohesion: 0.08
Nodes (21): CalibrationSample, FaceLabController, .calibrationDistributionsOverlap, .suggestedThreshold, RecognitionResult, FaceLabView, .body, .calibrationSection (+13 more)

### Community 4 - "FaceUnlockCoordinator"
Cohesion: 0.13
Nodes (6): FaceUnlockCoordinator, .isEnabled, .isWithinRecentArmBurst, .matchThreshold, .scanWindowDuration, .showsUI

### Community 5 - "NotchOverlayView"
Cohesion: 0.07
Nodes (23): NotchOverlayView, .bottomRadius, .closedBodySize, .currentSize, .isMinimalScan, .isScanning, .minimalOpenBodySize, .onboardingController (+15 more)

### Community 6 - "GeometryLiveness"
Cohesion: 0.17
Nodes (5): GeometryLiveness, GeometryLivenessResult, .planarReading, GeometryTuning, PairSample

### Community 7 - "EnrollmentRingView"
Cohesion: 0.10
Nodes (13): AnimatedCheckmark, .body, CheckmarkShape, EnrollmentRingView, .body, .diameter, .isComplete, .radius (+5 more)

### Community 8 - "LivenessCue"
Cohesion: 0.08
Nodes (30): LivenessCue, blink, depthPose, deviceDetected, .explanation, flatVs3D, glossGlare, .id (+22 more)

### Community 10 - "OnboardingController"
Cohesion: 0.10
Nodes (12): NavDirection, backward, forward, OnboardingController, .bothPermissionsGranted, .enrollmentInstruction, .isFirstRunFlow, .nameStepPrimaryTitle (+4 more)

### Community 11 - "Glance"
Cohesion: 0.08
Nodes (20): appicon.png (macOS app icon asset), Group 2.svg (large blue face-glyph for icon composition), Rectangle 6.svg (rounded-rect background layer of icon), glance-logo.svg (rounded-square logo: blue face over white rounded rect), unlockstatic.png (static frame of notch unlock animation), MenuBarIcon.svg (menu bar glyph: stylized face with 17-eyes), App icon (appicon.png), ArcFace-based Core ML model (+12 more)

### Community 12 - "SettingsTab"
Cohesion: 0.14
Nodes (13): SettingsTab, about, .badgeGradientColors, camera, debugFaceLab, general, .icon, .id (+5 more)

### Community 13 - "ArcFaceEmbedder"
Cohesion: 0.08
Nodes (12): CoreML, CoreVideo, ArcFaceEmbedder, ArcFaceEmbedderError, .errorDescription, modelLoadFailed, modelNotFound, pixelBufferCreationFailed (+4 more)

### Community 14 - "LoopingVideoHostView"
Cohesion: 0.06
Nodes (14): CameraPreviewView, PreviewHostView, LoopingVideoHostView, LoopingVideoView, GlanceLogoView, .body, UnlockGlyphView, .body (+6 more)

### Community 15 - "LiveScanPreviewView"
Cohesion: 0.09
Nodes (13): AutoFraming, LiveScanMetrics, LiveScanPreviewView, .body, .bracketColor, .isWarning, .ringColor, ScanCornerBrackets (+5 more)

### Community 16 - "GlanceSettings"
Cohesion: 0.08
Nodes (24): GlanceSettings, .autoLockInterval, .autoRetryOnce, .builtInDisplayCameraID, .defaultCameraID, .detectionDistance, .effectiveUnlockAnimationStyle, .externalDisplayCameraID (+16 more)

### Community 17 - "EnrollmentPose"
Cohesion: 0.08
Nodes (24): EnrollmentPose, bottom, bottomLeft, bottomRight, center, .compassAngle, .instruction, left (+16 more)

### Community 18 - "LandmarkGeometry"
Cohesion: 0.11
Nodes (9): AlignedFace, AlignmentTier, fivePoint, paddedCrop, twoPoint, FaceAligner, Homography, LandmarkGeometry (+1 more)

### Community 19 - "RecognitionSettingsPage"
Cohesion: 0.11
Nodes (14): MatchConfidenceLevel, lessStrict, moreStrict, .sliderIndex, standard, .threshold, .title, RecognitionSettingsPage (+6 more)

### Community 20 - "LivenessFrame"
Cohesion: 0.15
Nodes (5): GlareSample, CueReading, LivenessCues, LivenessFrame, LivenessScoring

### Community 21 - "EnrollmentSweepWindowController"
Cohesion: 0.19
Nodes (5): EnrollmentSweepOverlay, .body, EnrollmentSweepWindowController, Host, .currentPanelStyle

### Community 22 - "CameraSettingsPage"
Cohesion: 0.17
Nodes (5): CameraDevice, CameraSettingsPage, .body, .isSessionUnlocked, .lockedState

### Community 23 - "GeneralSettingsPage"
Cohesion: 0.21
Nodes (8): NSScreen, .stableDisplayID, GeneralSettingsPage, .body, .displayLabel, .hasInheritedXcodePermission, .needsInputMonitoring, NamedScreen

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
Cohesion: 0.07
Nodes (23): EnvironmentValues, NotchPanelStyle, notch, pill, OnboardingStep, complete, enroll, intro (+15 more)

### Community 28 - "YourFaceSettingsPage"
Cohesion: 0.12
Nodes (14): FaceEmbedder, PageStateKind, enrolled, locked, notEnrolled, unreadable, YourFaceSettingsPage, .body (+6 more)

### Community 29 - "FaceRecognitionPipeline"
Cohesion: 0.29
Nodes (3): FaceRecognitionPipeline, .minimumProminentFacePixels, ScoredIdentity

### Community 31 - "PillButton"
Cohesion: 0.14
Nodes (16): Coordinator, firstTextField(), nearestTextField(), OnboardingFieldFirstResponder, PermissionRow, .body, PillButton, .background (+8 more)

### Community 32 - "PasswordSettingsPage"
Cohesion: 0.17
Nodes (10): PageState, locked, noPassword, unlocked, PasswordSettingsPage, .isSessionUnlocked, .lockedState, .noPasswordState (+2 more)

### Community 33 - "DetectedFace"
Cohesion: 0.18
Nodes (3): DetectedFace, FaceDetector, FaceRecognitionResult

### Community 34 - "SecureCredentialManager"
Cohesion: 0.07
Nodes (20): KeychainError, accessControlFailed, authenticationFailed, .errorDescription, itemNotFound, osStatus, unexpectedData, KeychainManager (+12 more)

### Community 35 - "NotchOverlayController"
Cohesion: 0.16
Nodes (4): NotchOverlayController, .isMinimalExpandedForGuidance, .media, .scanTimeoutDuration

### Community 36 - "TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)"
Cohesion: 0.29
Nodes (6): Acceptance gate (end-to-end), Fix, Fix, Pattern 1 — stale TCC identities block Input Monitoring forever, Pattern 2 — signing recipe that makes TCC grants survive rebuilds (no Apple account), TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)

### Community 37 - "SettingsCaption"
Cohesion: 0.15
Nodes (17): .body, .unlockedState, .unlockedState, .unlockedState, .body, GlanceToggle, .body, SettingsCaption (+9 more)

### Community 39 - "AppDelegate"
Cohesion: 0.05
Nodes (12): AppEnvironment, AppDelegate, glanceApp, .body, .settingsWindow, UpdatePresentationDelegate, UpdaterController, .automaticallyChecksForUpdates (+4 more)

### Community 40 - "LocalizedError"
Cohesion: 0.11
Nodes (14): FaceEmbedderError, .errorDescription, noObservation, unsupportedElementType, FaceEnrollmentStoreError, .errorDescription, storeUnreadable, FaceRecognitionPipelineError (+6 more)

### Community 41 - "EnrollFrameOutcome"
Cohesion: 0.40
Nodes (4): EnrollFrameOutcome, noFace, ready, tooFar

### Community 42 - "9A452291-54E8-4856-A7F4-5689FBE74773"
Cohesion: 0.14
Nodes (13): author, description, name, path, author, description, name, path (+5 more)

### Community 44 - "SwiftUI"
Cohesion: 0.20
Nodes (6): AppKit, AVFoundation, Charts, Font, GlanceTheme, SwiftUI

### Community 45 - "MinimalUnlockView"
Cohesion: 0.25
Nodes (4): ScanGuidanceLabel, .body, MinimalUnlockView, .scanContent

### Community 47 - "AutoLockInterval"
Cohesion: 0.17
Nodes (9): AutoLockInterval, .duration, fourteenDays, .id, oneDay, sevenDays, .sliderIndex, thirtyDays (+1 more)

### Community 49 - "Bool"
Cohesion: 0.18
Nodes (6): SettingsOptionTile, .body, UnlockAnimationPicker, .body, UnlockTriggerPicker, .body

### Community 50 - "CoreGraphics"
Cohesion: 0.18
Nodes (6): CoreGraphics, GlareCueExtractor, LivenessFeatureExtractor, ImageIO, GlareCueProbe, Vision

### Community 51 - "NotchSkyLight"
Cohesion: 0.22
Nodes (3): NotchSkyLight, SkyLightSpaceLevel, notificationCenterAtScreenLock

### Community 52 - "Foundation"
Cohesion: 0.17
Nodes (8): ApplicationServices, CryptoKit, Foundation, Notification.Name, IOKit.hid, Observation, os, OSLog

### Community 53 - "ScanGuidance"
Cohesion: 0.19
Nodes (8): ScanGuidance, centerFace, faceCamera, .isDistanceProblem, .message, moveBack, moveCloser, ScanGuidanceTracker

### Community 54 - ".finish"
Cohesion: 0.27
Nodes (3): CollectedSample, PasswordStepView, .body

### Community 55 - "View"
Cohesion: 0.12
Nodes (13): View, AboutSettingsPage, .versionString, HoldToConfirmButton, .body, SettingsTabIconBadge, .body, .glyph (+5 more)

### Community 56 - "CameraFrame"
Cohesion: 0.16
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

### Community 62 - "QualityTickStrip"
Cohesion: 0.40
Nodes (3): QualityTickStrip, .body, .stripWidth

### Community 63 - ".observeScanWindow"
Cohesion: 0.20
Nodes (9): ScanFrameReading, .guidance, noFace, offCenter, tooClose, tooFar, usable, ScanStats (+1 more)

### Community 64 - "LockMonitor"
Cohesion: 0.22
Nodes (6): LockEventKind, screenLocked, screenUnlocked, wake, willSleep, LockMonitor

### Community 66 - ".body"
Cohesion: 0.20
Nodes (9): .body, IntroStepView, .body, NameStepView, .trimmedName, PermissionsStepView, .body, PreSetupStepView (+1 more)

### Community 67 - "ScanAnimationHostView"
Cohesion: 0.22
Nodes (4): .body, .scanMedia, ScanAnimationHostView, ScanAnimationView

### Community 69 - "LaunchAtLogin"
Cohesion: 0.40
Nodes (3): LaunchAtLogin, .isEnabled, ServiceManagement

### Community 70 - "EnrollStepView"
Cohesion: 0.18
Nodes (8): EnrollmentCloseButton, .body, EnrollStepView, .body, .cameraTopPadding, .guidedInstructionLabel, .instructionLabel, .showsCloseButton

### Community 71 - "IdentityCard"
Cohesion: 0.21
Nodes (9): IdentityCard, .namePill, .poorCount, .qualityCaption, .ratedCount, PillActionButton, .body, PillIconButton (+1 more)

### Community 72 - "SecureCredentialError"
Cohesion: 0.29
Nodes (7): SecureCredentialError, decryptionFailed, emptyPassword, encryptionFailed, .errorDescription, sessionKeyUnavailable, sessionLocked

### Community 73 - "NotchGeometry"
Cohesion: 0.19
Nodes (3): NotchGeometry, .style, .currentGeometry

### Community 74 - "Content"
Cohesion: 0.22
Nodes (9): Content, onboarding, scan, LivenessModePicker, .body, SettingsOptionCard, .body, SettingsOptionRow (+1 more)

### Community 75 - "NotchWindowController"
Cohesion: 0.20
Nodes (3): NotchWindowController, .contentView, .isVisible

### Community 76 - "SettingsSection"
Cohesion: 0.24
Nodes (5): .body, SettingsSection, authentication, debug, glance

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
Cohesion: 0.25
Nodes (4): EnrollmentTarget, .identityID, newIdentity, replacing

### Community 83 - "NotchWindow"
Cohesion: 0.18
Nodes (3): NotchWindow, .canBecomeKey, .canBecomeMain

### Community 85 - "IdentityRow"
Cohesion: 0.38
Nodes (3): IdentityRow, .body, .posesCaptured

### Community 89 - "InputMonitoringAccess"
Cohesion: 0.50
Nodes (4): InputMonitoringAccess, denied, granted, notDetermined

### Community 90 - "PressKind"
Cohesion: 0.67
Nodes (3): PressKind, keyboard, mouseButton

### Community 93 - "UnlockTrigger"
Cohesion: 0.29
Nodes (7): UnlockTrigger, .iconName, .id, onLock, onSpace, onWake, .title

### Community 94 - "HeaderAction"
Cohesion: 0.38
Nodes (3): HeaderAction, HeaderTrailingActionKey, .defaultValue

### Community 95 - "KeystrokeError"
Cohesion: 0.33
Nodes (5): KeystrokeError, aborted, accessibilityNotGranted, .errorDescription, eventCreationFailed

### Community 96 - "ScanMedia"
Cohesion: 0.33
Nodes (5): ScanMedia, failure, idle, success, .videoResourceName

### Community 97 - "SettingsSidebar"
Cohesion: 0.33
Nodes (3): SettingsSidebar, .sessionLockIndicator, .sessionLockLabel

### Community 101 - "CameraPermission"
Cohesion: 0.50
Nodes (4): CameraPermission, denied, granted, notDetermined

## Ambiguous Edges - Review These
- `YourFaceIcon.svg (face outline glyph for 'your face' UI)` → `Face unlock`  [AMBIGUOUS]
  glance/Assets.xcassets/YourFaceIcon.imageset/YourFaceIcon.svg · relation: references

## Knowledge Gaps
- **376 isolated node(s):** `CoreML`, `CoreVideo`, `modelNotFound`, `modelLoadFailed`, `pixelBufferCreationFailed` (+371 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 650 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **19 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `View` connect `View` to `SettingsControls.swift`, `EnrollmentSweepDirection`, `FaceLabController`, `NotchOverlayView`, `EnrollmentRingView`, `LoopingVideoHostView`, `LiveScanPreviewView`, `RecognitionSettingsPage`, `EnrollmentSweepWindowController`, `CameraSettingsPage`, `GeneralSettingsPage`, `OnboardingStep`, `YourFaceSettingsPage`, `PillButton`, `PasswordSettingsPage`, `SettingsCaption`, `MinimalUnlockView`, `Bool`, `.finish`, `QualityTickStrip`, `.body`, `EnrollStepView`, `IdentityCard`, `Content`, `SettingsSection`, `IdentityRow`, `SettingsSidebar`, `SettingsSlider`?**
  _High betweenness centrality (0.171) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `OnboardingController` (e.g. with `.isLit()` and `CameraManager`) actually correct?**
  _`OnboardingController` has 5 INFERRED edges - model-reasoned connections that need verification._
- **What connects `CoreML`, `CoreVideo`, `modelNotFound` to the rest of the system?**
  _376 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `SettingsControls.swift` be split into smaller, more focused modules?**
  _Cohesion score 0.14492753623188406 - nodes in this community are weakly interconnected._
- **Why does `OnboardingController` connect `OnboardingController` to `NotchOverlayView`, `EnrollmentRingView`, `LivenessCue`, `CameraManager`, `EnrollmentPose`, `EnrollmentSweepWindowController`, `OnboardingStep`, `FaceRecognitionPipeline`, `.clearScanAssist`, `DetectedFace`, `SettingsCaption`, `KeystrokeInjector`, `EnrollFrameOutcome`, `SwiftUI`, `.back`, `.finish`, `.reloadIfUnlocked`, `.body`, `EnrollStepView`, `Content`, `CameraPermissionState`, `EnrollmentTarget`?**
  _High betweenness centrality (0.140) - this node is a cross-community bridge._
- **Are the 7 inferred relationships involving `FaceLabController` (e.g. with `AppEnvironment` and `CameraManager`) actually correct?**
  _`FaceLabController` has 7 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `YourFaceIcon.svg (face outline glyph for 'your face' UI)` and `Face unlock`?**
  _Edge tagged AMBIGUOUS (relation: references) - confidence is low._