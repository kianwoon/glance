# Graph Report - glance  (2026-09-25)

## Corpus Check
- 80 files · ~201,386 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 1562 nodes · 3257 edges · 84 communities (81 shown, 3 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 282 edges (avg confidence: 0.83)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `7e3d7af3`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- FaceIdentity
- EnrollmentSweepDirection
- FaceLabController
- FaceUnlockCoordinator
- NotchOverlayView
- ScanMedia
- LandmarkGeometry
- LivenessCue
- OnboardingStep
- OnboardingController
- Glance
- SettingsTab
- ArcFaceEmbedder
- PillButton
- EnrollmentRingView
- GlanceSettings
- EnrollmentPose
- GeometryLiveness
- RecognitionSettingsPage
- LivenessFrame
- AppDelegate
- CameraPreviewView
- GeneralSettingsPage
- CameraManager
- SpaceKeyMonitor
- LandmarkPoint
- EnrollStepView
- LockMonitor
- UpdaterController
- NotchOverlayController
- LoopingVideoHostView
- PasswordSettingsPage
- DetectedFace
- SecureCredentialManager
- String
- SessionAutoLocker
- SettingsCaption
- POCController
- SettingsControls.swift
- LocalizedError
- YourFaceSettingsPage
- 9A452291-54E8-4856-A7F4-5689FBE74773
- IdentityCard
- SwiftUI
- SettingsSidebar
- LivenessMode
- AutoLockInterval
- .back
- FaceSample
- View
- NotchSkyLight
- Foundation
- Task
- SettingsTabIconBadge
- SettingsWindowView
- CoreGraphics
- .evaluate
- convert_arcface.py
- .processMatchedEnrollFrame
- UnlockAnimationStyle
- IdentityRow
- .extract
- .align
- LandmarkRegion
- WindowConfiguringView
- SettingsSlider
- ScanAnimationHostView
- glanceApp
- LaunchAtLogin
- .init
- SettingsMetrics
- AppEnvironment
- .detect
- SecureCredentialError
- PageStateKind
- AppearanceAdaptiveVisualEffectView
- CameraPermissionState
- .init
- Silent keychain reads on ACL-gated items need kSecUseAuthenticationUIFail
- KeystrokeError
- .applicationShouldHandleReopen
- GlanceTheme
- NavDirection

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
10. `NotchOverlayController` - 27 edges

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

## Communities (84 total, 3 thin omitted)

### Community 0 - "String"
Cohesion: 0.21
Nodes (16): .body, SettingsActionButton, .body, SettingsActionRow, .body, SettingsActionRowContent, .body, SettingsInfoButton (+8 more)

### Community 1 - "FaceIdentity"
Cohesion: 0.22
Nodes (12): Decoder, FaceEmbedder, FaceEnrollmentStore, .activeIdentities, FaceIdentity, Bool, Date, Float (+4 more)

### Community 2 - "EnrollmentSweepDirection"
Cohesion: 0.06
Nodes (43): Animatable, CGVector, CyclingSweepPreview, .body, EnrollmentDirectionSweep, .body, EnrollmentSweepDirection, bottomLeft (+35 more)

### Community 3 - "FaceLabController"
Cohesion: 0.08
Nodes (30): CalibrationSample, FaceLabController, .calibrationDistributionsOverlap, .suggestedThreshold, RecognitionResult, Bool, Double, Float (+22 more)

### Community 4 - "FaceUnlockCoordinator"
Cohesion: 0.15
Nodes (16): FaceUnlockCoordinator, .isEnabled, .isWithinRecentArmBurst, .matchThreshold, .scanWindowDuration, .showsUI, Bool, ContinuousClock (+8 more)

### Community 5 - "NotchOverlayView"
Cohesion: 0.06
Nodes (39): Animation, AnyTransition, NotchOverlayView, .body, .bottomRadius, .closedBodySize, .currentSize, .isMinimalScan (+31 more)

### Community 6 - "ScanMedia"
Cohesion: 0.16
Nodes (13): MinimalUnlockView, .body, Bool, CGFloat, Double, .scanContent, ScanAnimationView, ScanMedia (+5 more)

### Community 7 - "LandmarkGeometry"
Cohesion: 0.39
Nodes (5): Homography, LandmarkGeometry, SimilarityNorm, CGFloat, CGPoint

### Community 8 - "LivenessCue"
Cohesion: 0.10
Nodes (29): Equatable, LivenessCue, blink, depthPose, deviceDetected, .explanation, flatVs3D, glossGlare (+21 more)

### Community 9 - "OnboardingStep"
Cohesion: 0.07
Nodes (31): NotchGeometry, .style, Bool, CGFloat, CGSize, Double, EnvironmentValues, NotchPanelStyle (+23 more)

### Community 10 - "OnboardingController"
Cohesion: 0.10
Nodes (19): OnboardingController, .bothPermissionsGranted, .enrollmentInstruction, .enrollmentMinimumFaceWidth, .isFirstRunFlow, .nameStepPrimaryTitle, .overallEnrollmentProgress, .panelBottomRadius (+11 more)

### Community 11 - "Glance"
Cohesion: 0.08
Nodes (30): appicon.png (macOS app icon asset), Group 2.svg (large blue face-glyph for icon composition), Rectangle 6.svg (rounded-rect background layer of icon), glance-logo.svg (rounded-square logo: blue face over white rounded rect), unlockstatic.png (static frame of notch unlock animation), MenuBarIcon.svg (menu bar glyph: stylized face with 17-eyes), Password entry via Accessibility (types stored password), App icon (appicon.png) (+22 more)

### Community 12 - "SettingsTab"
Cohesion: 0.11
Nodes (19): CaseIterable, SettingsSection, authentication, debug, glance, SettingsTab, about, .badgeGradientColors (+11 more)

### Community 13 - "ArcFaceEmbedder"
Cohesion: 0.08
Nodes (25): CoreML, CoreVideo, CVPixelBuffer, CVPixelBufferPool, ArcFaceEmbedder, ArcFaceEmbedderError, .errorDescription, modelLoadFailed (+17 more)

### Community 14 - "PillButton"
Cohesion: 0.14
Nodes (23): Coordinator, firstTextField(), nearestTextField(), OnboardingFieldFirstResponder, PermissionRow, .body, PillButton, .background (+15 more)

### Community 15 - "EnrollmentRingView"
Cohesion: 0.07
Nodes (33): AnimatablePair, BottomCorners, ContinuousCorner, NotchShape, .animatableData, Segment, CGFloat, CGPoint (+25 more)

### Community 16 - "GlanceSettings"
Cohesion: 0.08
Nodes (26): GlanceSettings, .autoLockInterval, .autoRetryOnce, .builtInDisplayCameraID, .defaultCameraID, .effectiveUnlockAnimationStyle, .externalDisplayCameraID, .faceDetectionSeconds (+18 more)

### Community 17 - "EnrollmentPose"
Cohesion: 0.08
Nodes (25): EnrollmentPose, bottom, bottomLeft, bottomRight, center, .compassAngle, .instruction, left (+17 more)

### Community 18 - "GeometryLiveness"
Cohesion: 0.18
Nodes (12): GeometryLiveness, GeometryLivenessResult, .planarReading, GeometryTuning, PairSample, CGFloat, CGPoint, Float (+4 more)

### Community 19 - "RecognitionSettingsPage"
Cohesion: 0.10
Nodes (27): DetectionDistanceLevel, close, far, .minimumFaceWidth, .sliderIndex, standard, .title, MatchConfidenceLevel (+19 more)

### Community 20 - "LivenessFrame"
Cohesion: 0.20
Nodes (10): CueReading, LivenessCues, LivenessFrame, LivenessScoring, Bool, CGFloat, Date, Float (+2 more)

### Community 21 - "AppDelegate"
Cohesion: 0.20
Nodes (7): AppDelegate, Notification, NSApplicationDelegate, NSMenu, NSMenuDelegate, NSMenuItem, NSStatusItem

### Community 22 - "CameraPreviewView"
Cohesion: 0.23
Nodes (9): AVCaptureSession, AVCaptureVideoPreviewLayer, CAShapeLayer, CameraPreviewView, PreviewHostView, Context, NSCoder, .previewArea (+1 more)

### Community 23 - "GeneralSettingsPage"
Cohesion: 0.19
Nodes (11): NSScreen, .stableDisplayID, String, GeneralSettingsPage, .body, .displayLabel, .hasInheritedXcodePermission, .needsInputMonitoring (+3 more)

### Community 24 - "CameraManager"
Cohesion: 0.05
Nodes (37): AVAuthorizationStatus, AVCaptureConnection, AVCaptureDeviceInput, AVCaptureOutput, AVCaptureVideoDataOutputSampleBufferDelegate, CGAffineTransform, CIImage, CMSampleBuffer (+29 more)

### Community 25 - "SpaceKeyMonitor"
Cohesion: 0.14
Nodes (12): InputMonitoringAccess, denied, granted, notDetermined, SpaceKeyMonitor, .inputMonitoringAccess, .isLaunchedByXcode, Bool (+4 more)

### Community 26 - "LandmarkPoint"
Cohesion: 0.33
Nodes (17): .template, LandmarkPoint, Int, RandomNumberGenerator, baseTemplate(), depthTemplate(), gaussian(), generateLiveSequence() (+9 more)

### Community 27 - "EnrollStepView"
Cohesion: 0.20
Nodes (10): EnrollmentCloseButton, .body, EnrollStepView, .body, .cameraTopPadding, .instructionLabel, .showsCloseButton, Bool (+2 more)

### Community 28 - "LockMonitor"
Cohesion: 0.18
Nodes (9): LockEventKind, screenLocked, screenUnlocked, wake, willSleep, LockMonitor, Bool, Int (+1 more)

### Community 29 - "UpdaterController"
Cohesion: 0.13
Nodes (11): Bool, NSKeyValueObservation, UpdatePresentationDelegate, UpdaterController, .automaticallyChecksForUpdates, .isPresentingUpdateUI, Sparkle, SPUStandardUpdaterController (+3 more)

### Community 30 - "NotchOverlayController"
Cohesion: 0.07
Nodes (28): NotchOverlayController, .media, .scanTimeoutDuration, Phase, closed, collapsing, failure, onboarding (+20 more)

### Community 31 - "LoopingVideoHostView"
Cohesion: 0.19
Nodes (12): LoopingVideoHostView, LoopingVideoView, AVPlayer, Context, DispatchWorkItem, NSObjectProtocol, String, TimeInterval (+4 more)

### Community 32 - "PasswordSettingsPage"
Cohesion: 0.13
Nodes (13): .body, PageState, locked, noPassword, unlocked, PasswordSettingsPage, .body, .isSessionUnlocked (+5 more)

### Community 33 - "DetectedFace"
Cohesion: 0.08
Nodes (33): DetectedFace, FaceDetector, CGFloat, CGImage, CGRect, CGSize, Float, VNFaceLandmarks2D (+25 more)

### Community 34 - "SecureCredentialManager"
Cohesion: 0.09
Nodes (26): CFString, Error, KeychainError, accessControlFailed, authenticationFailed, .errorDescription, itemNotFound, osStatus (+18 more)

### Community 35 - "String"
Cohesion: 0.14
Nodes (12): AlignmentTier, fivePoint, paddedCrop, twoPoint, EnrollmentTarget, .identityID, newIdentity, replacing (+4 more)

### Community 36 - "SessionAutoLocker"
Cohesion: 0.15
Nodes (3): SessionAutoLocker, TimeInterval, Timer

### Community 37 - "SettingsCaption"
Cohesion: 0.16
Nodes (15): .unlockedState, .unlockedState, .unlockedState, LivenessModePicker, .body, SettingsCaption, .body, SettingsGroupDivider (+7 more)

### Community 38 - "POCController"
Cohesion: 0.20
Nodes (7): CGEventSource, KeystrokeInjector, Bool, Data, POCController, Bool, String

### Community 39 - "SettingsControls.swift"
Cohesion: 0.19
Nodes (12): Content, onboarding, scan, .body, GlanceToggle, .body, SettingsGroup, .body (+4 more)

### Community 40 - "LocalizedError"
Cohesion: 0.13
Nodes (12): FaceEnrollmentStoreError, .errorDescription, storeUnreadable, SecureFaceStore, .exists, SecureFaceStoreError, .errorDescription, sessionLocked (+4 more)

### Community 41 - "YourFaceSettingsPage"
Cohesion: 0.16
Nodes (10): Binding, Bool, YourFaceSettingsPage, .body, .enrolledState, .enrollmentFlowIsRunning, .faceEncryptedCard, .lockedState (+2 more)

### Community 42 - "9A452291-54E8-4856-A7F4-5689FBE74773"
Cohesion: 0.14
Nodes (13): author, description, name, path, author, description, name, path (+5 more)

### Community 43 - "IdentityCard"
Cohesion: 0.21
Nodes (12): IdentityCard, .namePill, .poorCount, .qualityCaption, .ratedCount, PillActionButton, .body, PillIconButton (+4 more)

### Community 44 - "SwiftUI"
Cohesion: 0.26
Nodes (4): AppKit, AVFoundation, Charts, SwiftUI

### Community 45 - "SettingsSidebar"
Cohesion: 0.20
Nodes (7): SettingsSidebar, .body, .sessionLockIndicator, .sessionLockLabel, Bool, String, Bool

### Community 46 - "LivenessMode"
Cohesion: 0.20
Nodes (9): LivenessAnalyzer, Set, TimeInterval, LivenessMode, heavy, .id, light, .summary (+1 more)

### Community 47 - "AutoLockInterval"
Cohesion: 0.18
Nodes (12): AutoLockInterval, .duration, fourteenDays, .id, oneDay, sevenDays, .sliderIndex, thirtyDays (+4 more)

### Community 48 - ".back"
Cohesion: 0.13
Nodes (9): .body, NameStepView, .body, .trimmedName, PasswordStepView, .body, PreSetupStepView, .body (+1 more)

### Community 49 - "FaceSample"
Cohesion: 0.19
Nodes (13): Codable, FaceSample, .qualityTier, QualityTier, fair, good, poor, unrated (+5 more)

### Community 50 - "View"
Cohesion: 0.20
Nodes (16): View, SettingsEmptyStateView, .body, SettingsOptionTile, .body, SettingsPrimaryButton, .body, Bool (+8 more)

### Community 51 - "NotchSkyLight"
Cohesion: 0.22
Nodes (7): F_SLSRemoveWindowsFromSpaces, F_SLSSpaceAddWindowsAndRemoveFromSpaces, NotchSkyLight, SkyLightSpaceLevel, notificationCenterAtScreenLock, NSWindow, Int32

### Community 52 - "Foundation"
Cohesion: 0.15
Nodes (9): ApplicationServices, CryptoKit, Foundation, Notification.Name, ImageIO, IOKit.hid, Observation, os (+1 more)

### Community 53 - "Task"
Cohesion: 0.23
Nodes (4): Task, PermissionsStepView, .body, .noPasswordState

### Community 54 - "SettingsTabIconBadge"
Cohesion: 0.15
Nodes (12): HoldToConfirmButton, .body, SettingsTabIcon, asset, system, SettingsTabIconBadge, .body, .glyph (+4 more)

### Community 55 - "SettingsWindowView"
Cohesion: 0.24
Nodes (9): HeaderAction, HeaderTrailingActionKey, .defaultValue, SettingsWindowView, .body, .contentPage, .pageBody, Void (+1 more)

### Community 56 - "CoreGraphics"
Cohesion: 0.15
Nodes (10): CoreGraphics, FaceEmbedderError, .errorDescription, noObservation, unsupportedElementType, String, GlareCueExtractor, Float (+2 more)

### Community 57 - ".evaluate"
Cohesion: 0.22
Nodes (7): GlareSample, CGFloat, Float, CGImage, LivenessSelfTest, Set, TimeInterval

### Community 58 - "convert_arcface.py"
Cohesion: 0.38
Nodes (9): convert_to_coreml(), fail(), locate_or_download_onnx(), main(), Path, The real correctness check: feed identical random pixels through both the…, Converts InsightFace's ArcFace recognition model (w600k_mbf, MobileFaceNet…, Returns a local path to the recognition-model .onnx file. Prefers an explicit… (+1 more)

### Community 59 - ".processMatchedEnrollFrame"
Cohesion: 0.39
Nodes (4): CollectedSample, Bool, Date, Float

### Community 60 - "UnlockAnimationStyle"
Cohesion: 0.14
Nodes (14): String, UnlockAnimationStyle, .id, minimal, none, original, .title, UnlockTrigger (+6 more)

### Community 61 - "IdentityRow"
Cohesion: 0.38
Nodes (6): IdentityRow, .body, .posesCaptured, Bool, Int, Void

### Community 62 - ".extract"
Cohesion: 0.33
Nodes (5): CGSize, VNFaceLandmarks2D, CGImage, Date, VNFaceLandmarkRegion2D

### Community 63 - ".align"
Cohesion: 0.36
Nodes (7): AlignedFace, FaceAligner, CGImage, CGPoint, CGSize, Int, VNFaceLandmarks2D

### Community 64 - "LandmarkRegion"
Cohesion: 0.18
Nodes (11): LandmarkRegion, faceContour, innerLips, leftEye, leftEyebrow, medianLine, nose, noseCrest (+3 more)

### Community 65 - "WindowConfiguringView"
Cohesion: 0.24
Nodes (6): Context, NSWindow, WindowConfigurator, WindowConfiguringView, .settingsContent, NSView

### Community 66 - "SettingsSlider"
Cohesion: 0.50
Nodes (5): ClosedRange, SettingsSlider, .body, Binding, Float

### Community 67 - "ScanAnimationHostView"
Cohesion: 0.33
Nodes (5): ScanAnimationHostView, AVPlayer, Context, DispatchWorkItem, NSKeyValueObservation

### Community 68 - "glanceApp"
Cohesion: 0.25
Nodes (6): App, glanceApp, .body, .settingsWindow, Void, Scene

### Community 69 - "LaunchAtLogin"
Cohesion: 0.40
Nodes (4): LaunchAtLogin, .isEnabled, Bool, ServiceManagement

### Community 71 - "SettingsMetrics"
Cohesion: 0.40
Nodes (4): SettingsMetrics, CGFloat, Color, NSColor

### Community 72 - "AppEnvironment"
Cohesion: 0.25
Nodes (6): AppEnvironment, AboutSettingsPage, .versionString, Date, String, TimeInterval

### Community 73 - ".detect"
Cohesion: 0.32
Nodes (6): DeviceBezelDetector, DeviceBezelObservation, CGFloat, CGImage, CGRect, VNDetectRectanglesRequest

### Community 74 - "SecureCredentialError"
Cohesion: 0.25
Nodes (8): SecureCredentialError, decryptionFailed, emptyPassword, encryptionFailed, .errorDescription, sessionKeyUnavailable, sessionLocked, String

### Community 75 - "PageStateKind"
Cohesion: 0.40
Nodes (5): PageStateKind, enrolled, locked, notEnrolled, unreadable

### Community 76 - "AppearanceAdaptiveVisualEffectView"
Cohesion: 0.48
Nodes (4): CIFilter, AppearanceAdaptiveVisualEffectView, VisualEffectView, NSVisualEffectView

### Community 77 - "CameraPermissionState"
Cohesion: 0.50
Nodes (4): CameraPermissionState, denied, granted, notDetermined

### Community 78 - ".init"
Cohesion: 0.33
Nodes (4): NSCoder, NSRect, .body, NSImage

### Community 79 - "Silent keychain reads on ACL-gated items need kSecUseAuthenticationUIFail"
Cohesion: 0.33
Nodes (5): Acceptance gate, Fix, Pattern, Project conventions, Silent keychain reads on ACL-gated items need kSecUseAuthenticationUIFail

### Community 80 - "KeystrokeError"
Cohesion: 0.40
Nodes (5): KeystrokeError, accessibilityNotGranted, .errorDescription, eventCreationFailed, String

### Community 83 - "NavDirection"
Cohesion: 0.67
Nodes (3): NavDirection, backward, forward

## Ambiguous Edges - Review These
- `YourFaceIcon.svg (face outline glyph for 'your face' UI)` → `Face unlock`  [AMBIGUOUS]
  glance/Assets.xcassets/YourFaceIcon.imageset/YourFaceIcon.svg · relation: references

## Knowledge Gaps
- **348 isolated node(s):** `CoreML`, `CoreVideo`, `modelNotFound`, `pixelBufferCreationFailed`, `.errorDescription` (+343 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 544 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **3 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **What is the exact relationship between `YourFaceIcon.svg (face outline glyph for 'your face' UI)` and `Face unlock`?**
  _Edge tagged AMBIGUOUS (relation: references) - confidence is low._
- **Why does `View` connect `View` to `String`, `EnrollmentSweepDirection`, `FaceLabController`, `NotchOverlayView`, `ScanMedia`, `OnboardingStep`, `OnboardingController`, `PillButton`, `EnrollmentRingView`, `RecognitionSettingsPage`, `GeneralSettingsPage`, `CameraManager`, `EnrollStepView`, `LoopingVideoHostView`, `PasswordSettingsPage`, `SettingsCaption`, `SettingsControls.swift`, `YourFaceSettingsPage`, `IdentityCard`, `SettingsSidebar`, `.back`, `FaceSample`, `Task`, `SettingsTabIconBadge`, `SettingsWindowView`, `IdentityRow`, `SettingsSlider`, `AppEnvironment`?**
  _High betweenness centrality (0.212) - this node is a cross-community bridge._
- **Why does `OnboardingController` connect `OnboardingController` to `EnrollmentSweepDirection`, `NotchOverlayView`, `OnboardingStep`, `EnrollmentRingView`, `EnrollmentPose`, `CameraManager`, `EnrollStepView`, `NotchOverlayController`, `DetectedFace`, `String`, `POCController`, `SettingsControls.swift`, `YourFaceSettingsPage`, `SwiftUI`, `.back`, `Task`, `.processMatchedEnrollFrame`, `CameraPermissionState`, `NavDirection`?**
  _High betweenness centrality (0.141) - this node is a cross-community bridge._
- **Why does `FaceLabController` connect `FaceLabController` to `FaceIdentity`, `DetectedFace`, `AppEnvironment`, `LivenessCue`, `LivenessMode`, `LivenessFrame`, `CameraManager`?**
  _High betweenness centrality (0.097) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `OnboardingController` (e.g. with `.isLit()` and `CameraManager`) actually correct?**
  _`OnboardingController` has 5 INFERRED edges - model-reasoned connections that need verification._
- **Are the 7 inferred relationships involving `FaceLabController` (e.g. with `AppEnvironment` and `CameraManager`) actually correct?**
  _`FaceLabController` has 7 INFERRED edges - model-reasoned connections that need verification._
- **Are the 8 inferred relationships involving `FaceIdentity` (e.g. with `.activeIdentities` and `.deleteAll()`) actually correct?**
  _`FaceIdentity` has 8 INFERRED edges - model-reasoned connections that need verification._