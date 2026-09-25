# Graph Report - glance  (2026-09-25)

## Corpus Check
- 79 files · ~200,895 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 1556 nodes · 3250 edges · 82 communities (78 shown, 4 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 282 edges (avg confidence: 0.83)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `fc9e17fd`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- SettingsControls.swift
- FaceIdentity
- EnrollmentSweepDirection
- FaceLabController
- FaceUnlockCoordinator
- NotchOverlayView
- ScanAnimationHostView
- LandmarkGeometry
- LivenessCue
- OnboardingStep
- OnboardingController
- Glance
- SettingsTab
- ArcFaceEmbedder
- PillButton
- NotchShape
- GlanceSettings
- EnrollmentPose
- LivenessFrame
- RecognitionSettingsPage
- FaceLabView
- AppDelegate
- SettingsEmptyStateView
- GeneralSettingsPage
- CameraManager
- .back
- .align
- EnrollmentRingView
- EnrollStepView
- .log
- NotchOverlayController
- LoopingVideoHostView
- UpdatePresentationDelegate
- FaceRecognitionPipeline
- SecureCredentialManager
- EnrollmentTarget
- DetectedFace
- SettingsGroup
- POCController
- View
- LocalizedError
- YourFaceSettingsPage
- 9A452291-54E8-4856-A7F4-5689FBE74773
- IdentityCard
- SwiftUI
- SettingsSidebar
- LivenessMode
- AutoLockInterval
- .body
- FaceSample
- .applicationDidFinishLaunching
- NotchSkyLight
- Foundation
- Task
- SettingsTabIconBadge
- SettingsWindowView
- String
- CoreGraphics
- convert_arcface.py
- glanceApp
- OnboardingNotchView
- IdentityRow
- .processEnrollFrame
- UnlockAnimationStyle
- UpdaterController
- CaseIterable
- SettingsSlider
- QualityTier
- GlanceLogoView
- LaunchAtLogin
- AboutSettingsPage
- SettingsMetrics
- SettingsSteppedSliderRowContent
- ScanOutcome
- PageStateKind
- .applicationShouldHandleReopen
- CameraPermissionState
- PitchBand
- YawBand
- SpaceKeyMonitor.swift
- Bool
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

## Communities (82 total, 4 thin omitted)

### Community 0 - "SettingsControls.swift"
Cohesion: 0.19
Nodes (18): SettingsActionButton, .body, SettingsActionRow, .body, SettingsActionRowContent, .body, SettingsInfoButton, .body (+10 more)

### Community 1 - "FaceIdentity"
Cohesion: 0.22
Nodes (12): Decoder, FaceEmbedder, FaceEnrollmentStore, .activeIdentities, FaceIdentity, Bool, Date, Float (+4 more)

### Community 2 - "EnrollmentSweepDirection"
Cohesion: 0.07
Nodes (39): Animatable, CGVector, CyclingSweepPreview, .body, EnrollmentDirectionSweep, .body, EnrollmentSweepDirection, bottomLeft (+31 more)

### Community 3 - "FaceLabController"
Cohesion: 0.21
Nodes (12): CalibrationSample, FaceLabController, .calibrationDistributionsOverlap, .suggestedThreshold, RecognitionResult, Bool, Double, Float (+4 more)

### Community 4 - "FaceUnlockCoordinator"
Cohesion: 0.06
Nodes (37): FaceUnlockCoordinator, .isEnabled, .isWithinRecentArmBurst, .matchThreshold, .scanWindowDuration, .showsUI, Bool, ContinuousClock (+29 more)

### Community 5 - "NotchOverlayView"
Cohesion: 0.07
Nodes (33): Animation, NotchOverlayView, .body, .bottomRadius, .closedBodySize, .currentSize, .isMinimalScan, .isScanning (+25 more)

### Community 6 - "ScanAnimationHostView"
Cohesion: 0.05
Nodes (38): AVCaptureSession, AVCaptureVideoPreviewLayer, CAShapeLayer, CIFilter, CameraPreviewView, PreviewHostView, Context, NSCoder (+30 more)

### Community 7 - "LandmarkGeometry"
Cohesion: 0.21
Nodes (10): Homography, LandmarkGeometry, SimilarityNorm, CGFloat, CGPoint, CGSize, VNFaceLandmarks2D, CGImage (+2 more)

### Community 8 - "LivenessCue"
Cohesion: 0.10
Nodes (29): Equatable, LivenessCue, blink, depthPose, deviceDetected, .explanation, flatVs3D, glossGlare (+21 more)

### Community 9 - "OnboardingStep"
Cohesion: 0.06
Nodes (32): NotchGeometry, .style, Bool, CGFloat, CGSize, Double, EnvironmentValues, NotchPanelStyle (+24 more)

### Community 10 - "OnboardingController"
Cohesion: 0.12
Nodes (17): OnboardingController, .bothPermissionsGranted, .enrollmentInstruction, .enrollmentMinimumFaceWidth, .isFirstRunFlow, .nameStepPrimaryTitle, .overallEnrollmentProgress, .panelBottomRadius (+9 more)

### Community 11 - "Glance"
Cohesion: 0.08
Nodes (30): appicon.png (macOS app icon asset), Group 2.svg (large blue face-glyph for icon composition), Rectangle 6.svg (rounded-rect background layer of icon), glance-logo.svg (rounded-square logo: blue face over white rounded rect), unlockstatic.png (static frame of notch unlock animation), MenuBarIcon.svg (menu bar glyph: stylized face with 17-eyes), Password entry via Accessibility (types stored password), App icon (appicon.png) (+22 more)

### Community 12 - "SettingsTab"
Cohesion: 0.14
Nodes (14): SettingsTab, about, .badgeGradientColors, camera, debugFaceLab, general, .icon, .id (+6 more)

### Community 13 - "ArcFaceEmbedder"
Cohesion: 0.08
Nodes (25): CoreML, CoreVideo, CVPixelBuffer, CVPixelBufferPool, ArcFaceEmbedder, ArcFaceEmbedderError, .errorDescription, modelLoadFailed (+17 more)

### Community 14 - "PillButton"
Cohesion: 0.14
Nodes (23): Coordinator, firstTextField(), nearestTextField(), OnboardingFieldFirstResponder, PermissionRow, .body, PillButton, .background (+15 more)

### Community 15 - "NotchShape"
Cohesion: 0.29
Nodes (10): AnimatablePair, BottomCorners, ContinuousCorner, NotchShape, .animatableData, Segment, CGFloat, CGPoint (+2 more)

### Community 16 - "GlanceSettings"
Cohesion: 0.08
Nodes (26): GlanceSettings, .autoLockInterval, .autoRetryOnce, .builtInDisplayCameraID, .defaultCameraID, .effectiveUnlockAnimationStyle, .externalDisplayCameraID, .faceDetectionSeconds (+18 more)

### Community 17 - "EnrollmentPose"
Cohesion: 0.11
Nodes (21): CollectedSample, EnrollmentPose, bottom, bottomLeft, bottomRight, center, .compassAngle, .instruction (+13 more)

### Community 18 - "LivenessFrame"
Cohesion: 0.05
Nodes (60): .template, GeometryLiveness, GeometryLivenessResult, .planarReading, GeometryTuning, PairSample, CGFloat, CGPoint (+52 more)

### Community 19 - "RecognitionSettingsPage"
Cohesion: 0.10
Nodes (27): DetectionDistanceLevel, close, far, .minimumFaceWidth, .sliderIndex, standard, .title, MatchConfidenceLevel (+19 more)

### Community 20 - "FaceLabView"
Cohesion: 0.14
Nodes (15): Charts, FaceLabView, .decisionStrip, .detectionSection, .enrollmentFlowIsRunning, .geometryDiagnosticsBlock, .livenessSection, .logSection (+7 more)

### Community 21 - "AppDelegate"
Cohesion: 0.27
Nodes (5): AppEnvironment, AppDelegate, NSApplicationDelegate, NSMenuDelegate, NSStatusItem

### Community 22 - "SettingsEmptyStateView"
Cohesion: 0.15
Nodes (14): .lockedState, .previewArea, .lockedState, .noPasswordState, .unlockedState, .lockedState, .lockedState, .unreadableState (+6 more)

### Community 23 - "GeneralSettingsPage"
Cohesion: 0.19
Nodes (11): NSScreen, .stableDisplayID, String, GeneralSettingsPage, .body, .displayLabel, .hasInheritedXcodePermission, .needsInputMonitoring (+3 more)

### Community 24 - "CameraManager"
Cohesion: 0.05
Nodes (37): AVAuthorizationStatus, AVCaptureConnection, AVCaptureDeviceInput, AVCaptureOutput, AVCaptureVideoDataOutputSampleBufferDelegate, CGAffineTransform, CIImage, CMSampleBuffer (+29 more)

### Community 26 - ".align"
Cohesion: 0.23
Nodes (11): AlignedFace, AlignmentTier, fivePoint, paddedCrop, twoPoint, FaceAligner, CGImage, CGPoint (+3 more)

### Community 27 - "EnrollmentRingView"
Cohesion: 0.10
Nodes (22): AnimatedCheckmark, .body, CheckmarkShape, CGFloat, CGRect, Color, Path, EnrollmentRingView (+14 more)

### Community 28 - "EnrollStepView"
Cohesion: 0.20
Nodes (10): EnrollmentCloseButton, .body, EnrollStepView, .body, .cameraTopPadding, .instructionLabel, .showsCloseButton, Bool (+2 more)

### Community 29 - ".log"
Cohesion: 0.18
Nodes (4): Int, .body, .identitiesSection, .previewSection

### Community 30 - "NotchOverlayController"
Cohesion: 0.07
Nodes (28): NotchOverlayController, .media, .scanTimeoutDuration, Phase, closed, collapsing, failure, onboarding (+20 more)

### Community 31 - "LoopingVideoHostView"
Cohesion: 0.21
Nodes (10): LoopingVideoHostView, LoopingVideoView, AVPlayer, Context, DispatchWorkItem, NSCoder, NSObjectProtocol, NSRect (+2 more)

### Community 32 - "UpdatePresentationDelegate"
Cohesion: 0.28
Nodes (5): Bool, UpdatePresentationDelegate, SPUStandardUserDriverDelegate, SPUUserUpdateState, SUAppcastItem

### Community 33 - "FaceRecognitionPipeline"
Cohesion: 0.16
Nodes (15): FaceRecognitionPipeline, FaceRecognitionPipelineError, alignmentFailed, .errorDescription, noFaceDetected, FaceRecognitionResult, ScoredIdentity, Bool (+7 more)

### Community 34 - "SecureCredentialManager"
Cohesion: 0.07
Nodes (36): CFString, CryptoKit, Error, KeychainError, accessControlFailed, authenticationFailed, .errorDescription, itemNotFound (+28 more)

### Community 35 - "EnrollmentTarget"
Cohesion: 0.22
Nodes (6): EnrollmentTarget, .identityID, newIdentity, replacing, UUID, .notEnrolledState

### Community 36 - "DetectedFace"
Cohesion: 0.29
Nodes (8): DetectedFace, FaceDetector, CGFloat, CGImage, CGRect, CGSize, Float, VNFaceLandmarks2D

### Community 37 - "SettingsGroup"
Cohesion: 0.17
Nodes (14): .body, .unlockedState, .unlockedState, .body, .faceEncryptedCard, .identitiesHeader, GlanceToggle, .body (+6 more)

### Community 38 - "POCController"
Cohesion: 0.05
Nodes (26): CGEventSource, KeystrokeError, accessibilityNotGranted, .errorDescription, eventCreationFailed, KeystrokeInjector, Bool, Data (+18 more)

### Community 39 - "View"
Cohesion: 0.21
Nodes (11): Content, onboarding, scan, SweepStreak, .body, Color, View, SettingsOptionCard (+3 more)

### Community 40 - "LocalizedError"
Cohesion: 0.12
Nodes (12): FaceEnrollmentStoreError, .errorDescription, storeUnreadable, SecureFaceStore, .exists, SecureFaceStoreError, .errorDescription, sessionLocked (+4 more)

### Community 41 - "YourFaceSettingsPage"
Cohesion: 0.23
Nodes (7): Binding, Bool, YourFaceSettingsPage, .body, .enrolledState, .enrollmentFlowIsRunning, .stateKind

### Community 42 - "9A452291-54E8-4856-A7F4-5689FBE74773"
Cohesion: 0.14
Nodes (13): author, description, name, path, author, description, name, path (+5 more)

### Community 43 - "IdentityCard"
Cohesion: 0.21
Nodes (12): IdentityCard, .namePill, .poorCount, .qualityCaption, .ratedCount, PillActionButton, .body, PillIconButton (+4 more)

### Community 44 - "SwiftUI"
Cohesion: 0.33
Nodes (3): AppKit, AVFoundation, SwiftUI

### Community 45 - "SettingsSidebar"
Cohesion: 0.20
Nodes (7): SettingsSidebar, .body, .sessionLockIndicator, .sessionLockLabel, Bool, String, Bool

### Community 46 - "LivenessMode"
Cohesion: 0.20
Nodes (9): LivenessAnalyzer, Set, TimeInterval, LivenessMode, heavy, .id, light, .summary (+1 more)

### Community 47 - "AutoLockInterval"
Cohesion: 0.20
Nodes (11): AutoLockInterval, .duration, fourteenDays, .id, oneDay, sevenDays, .sliderIndex, thirtyDays (+3 more)

### Community 48 - ".body"
Cohesion: 0.20
Nodes (9): .body, CompleteStepView, IntroStepView, .body, NameStepView, .body, .trimmedName, PermissionsStepView (+1 more)

### Community 49 - "FaceSample"
Cohesion: 0.33
Nodes (8): Codable, FaceSample, .qualityTier, QualityTickStrip, .body, .stripWidth, CGFloat, Color

### Community 50 - ".applicationDidFinishLaunching"
Cohesion: 0.31
Nodes (4): Notification, NSImage, NSMenu, NSMenuItem

### Community 51 - "NotchSkyLight"
Cohesion: 0.22
Nodes (7): F_SLSRemoveWindowsFromSpaces, F_SLSSpaceAddWindowsAndRemoveFromSpaces, NotchSkyLight, SkyLightSpaceLevel, notificationCenterAtScreenLock, NSWindow, Int32

### Community 52 - "Foundation"
Cohesion: 0.27
Nodes (5): ApplicationServices, Foundation, Observation, os, Sparkle

### Community 54 - "SettingsTabIconBadge"
Cohesion: 0.22
Nodes (9): HoldToConfirmButton, .body, SettingsTabIconBadge, .body, .glyph, CGFloat, Color, TimeInterval (+1 more)

### Community 55 - "SettingsWindowView"
Cohesion: 0.24
Nodes (9): HeaderAction, HeaderTrailingActionKey, .defaultValue, SettingsWindowView, .body, .contentPage, .pageBody, Void (+1 more)

### Community 56 - "String"
Cohesion: 0.32
Nodes (3): PasswordStepView, .body, String

### Community 57 - "CoreGraphics"
Cohesion: 0.13
Nodes (14): CoreGraphics, FaceEmbedderError, .errorDescription, noObservation, unsupportedElementType, String, DeviceBezelDetector, DeviceBezelObservation (+6 more)

### Community 58 - "convert_arcface.py"
Cohesion: 0.38
Nodes (9): convert_to_coreml(), fail(), locate_or_download_onnx(), main(), Path, The real correctness check: feed identical random pixels through both the…, Converts InsightFace's ArcFace recognition model (w600k_mbf, MobileFaceNet…, Returns a local path to the recognition-model .onnx file. Prefers an explicit… (+1 more)

### Community 59 - "glanceApp"
Cohesion: 0.25
Nodes (6): App, glanceApp, .body, .settingsWindow, Void, Scene

### Community 60 - "OnboardingNotchView"
Cohesion: 0.33
Nodes (6): AnyTransition, OffsetBlurOpacity, OnboardingNotchView, .stepTransition, CGFloat, Double

### Community 61 - "IdentityRow"
Cohesion: 0.38
Nodes (6): IdentityRow, .body, .posesCaptured, Bool, Int, Void

### Community 62 - ".processEnrollFrame"
Cohesion: 0.29
Nodes (5): EnrollFrameOutcome, noFace, ready, tooFar, Sendable

### Community 63 - "UnlockAnimationStyle"
Cohesion: 0.13
Nodes (14): String, UnlockAnimationStyle, .id, minimal, none, original, .title, UnlockTrigger (+6 more)

### Community 64 - "UpdaterController"
Cohesion: 0.33
Nodes (5): NSKeyValueObservation, UpdaterController, .automaticallyChecksForUpdates, .isPresentingUpdateUI, SPUStandardUpdaterController

### Community 65 - "CaseIterable"
Cohesion: 0.33
Nodes (5): CaseIterable, SettingsSection, authentication, debug, glance

### Community 66 - "SettingsSlider"
Cohesion: 0.50
Nodes (5): ClosedRange, SettingsSlider, .body, Binding, Float

### Community 67 - "QualityTier"
Cohesion: 0.40
Nodes (5): QualityTier, fair, good, poor, unrated

### Community 68 - "GlanceLogoView"
Cohesion: 0.33
Nodes (4): GlanceLogoView, .body, UnlockGlyphView, .body

### Community 69 - "LaunchAtLogin"
Cohesion: 0.40
Nodes (4): LaunchAtLogin, .isEnabled, Bool, ServiceManagement

### Community 70 - "AboutSettingsPage"
Cohesion: 0.33
Nodes (5): AboutSettingsPage, .versionString, Date, String, TimeInterval

### Community 71 - "SettingsMetrics"
Cohesion: 0.40
Nodes (4): SettingsMetrics, CGFloat, Color, NSColor

### Community 72 - "SettingsSteppedSliderRowContent"
Cohesion: 0.50
Nodes (4): SettingsSteppedSliderRowContent, .body, Double, Int

### Community 74 - "ScanOutcome"
Cohesion: 0.40
Nodes (5): ScanOutcome, consistentlyWrongFace, matched, noResolution, spoofSuspected

### Community 75 - "PageStateKind"
Cohesion: 0.40
Nodes (5): PageStateKind, enrolled, locked, notEnrolled, unreadable

### Community 77 - "CameraPermissionState"
Cohesion: 0.50
Nodes (4): CameraPermissionState, denied, granted, notDetermined

### Community 78 - "PitchBand"
Cohesion: 0.50
Nodes (4): PitchBand, down, none, up

### Community 79 - "YawBand"
Cohesion: 0.50
Nodes (4): YawBand, left, none, right

### Community 82 - "Bool"
Cohesion: 0.14
Nodes (16): Font, GlanceTheme, LivenessModePicker, .body, SettingsOptionTile, .body, Bool, Duration (+8 more)

### Community 83 - "NavDirection"
Cohesion: 0.67
Nodes (3): NavDirection, backward, forward

## Ambiguous Edges - Review These
- `YourFaceIcon.svg (face outline glyph for 'your face' UI)` → `Face unlock`  [AMBIGUOUS]
  glance/Assets.xcassets/YourFaceIcon.imageset/YourFaceIcon.svg · relation: references

## Knowledge Gaps
- **344 isolated node(s):** `CoreML`, `CoreVideo`, `modelNotFound`, `pixelBufferCreationFailed`, `.errorDescription` (+339 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 540 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **4 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **What is the exact relationship between `YourFaceIcon.svg (face outline glyph for 'your face' UI)` and `Face unlock`?**
  _Edge tagged AMBIGUOUS (relation: references) - confidence is low._
- **Why does `View` connect `View` to `SettingsControls.swift`, `EnrollmentSweepDirection`, `FaceLabController`, `NotchOverlayView`, `ScanAnimationHostView`, `OnboardingStep`, `PillButton`, `RecognitionSettingsPage`, `FaceLabView`, `SettingsEmptyStateView`, `GeneralSettingsPage`, `CameraManager`, `.back`, `EnrollmentRingView`, `EnrollStepView`, `SettingsGroup`, `POCController`, `YourFaceSettingsPage`, `IdentityCard`, `SettingsSidebar`, `.body`, `FaceSample`, `SettingsTabIconBadge`, `SettingsWindowView`, `String`, `OnboardingNotchView`, `IdentityRow`, `SettingsSlider`, `GlanceLogoView`, `AboutSettingsPage`, `SettingsSteppedSliderRowContent`, `Bool`?**
  _High betweenness centrality (0.215) - this node is a cross-community bridge._
- **Why does `OnboardingController` connect `OnboardingController` to `EnrollmentSweepDirection`, `NotchOverlayView`, `OnboardingStep`, `EnrollmentPose`, `SettingsEmptyStateView`, `CameraManager`, `.back`, `EnrollmentRingView`, `EnrollStepView`, `NotchOverlayController`, `FaceRecognitionPipeline`, `EnrollmentTarget`, `POCController`, `View`, `YourFaceSettingsPage`, `SwiftUI`, `.body`, `Task`, `String`, `OnboardingNotchView`, `.processEnrollFrame`, `CameraPermissionState`, `NavDirection`?**
  _High betweenness centrality (0.148) - this node is a cross-community bridge._
- **Why does `FaceLabController` connect `FaceLabController` to `FaceIdentity`, `FaceRecognitionPipeline`, `DetectedFace`, `LivenessCue`, `LivenessMode`, `LivenessFrame`, `FaceLabView`, `AppDelegate`, `CameraManager`, `.log`?**
  _High betweenness centrality (0.098) - this node is a cross-community bridge._
- **Are the 5 inferred relationships involving `OnboardingController` (e.g. with `.isLit()` and `CameraManager`) actually correct?**
  _`OnboardingController` has 5 INFERRED edges - model-reasoned connections that need verification._
- **Are the 7 inferred relationships involving `FaceLabController` (e.g. with `AppEnvironment` and `CameraManager`) actually correct?**
  _`FaceLabController` has 7 INFERRED edges - model-reasoned connections that need verification._
- **Are the 8 inferred relationships involving `FaceIdentity` (e.g. with `.activeIdentities` and `.deleteAll()`) actually correct?**
  _`FaceIdentity` has 8 INFERRED edges - model-reasoned connections that need verification._