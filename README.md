# Detection Alarm Settings iOS Demo

Objective-C/UIKit demo for the "侦测报警设置" UI.

## Linear

- Project: 侦测报警设置 iOS Demo
- Parent issue: AOV-5
- Current issue: AOV-14

## Figma

- File key: `eGIR8x8Ej05mdDdsjfj4Rm`
- Node: `2007:287`
- Frame: `侦测报警设置-多镜头开`
- Additional recovered frame: `2001:332`
- Additional frame name: `侦测报警设置-设置镜头`

## Requirements

- Xcode 26.0.1 or newer
- iOS Simulator
- CocoaPods 1.16.x or newer

## Implementation Notes

- `DASTokens` centralizes Figma colors and typography for `2007:287`.
- `DAMockDataProvider` owns the page copy and mock switch/camera state.
- `DAAIHeroCardView` renders the top AI analysis renewal card with gradient styling and a local illustration placeholder.
- `DASettingCardView`, `DASettingListItemView`, `DASettingSwitchView`, and `DAAccessoryArrowView` provide reusable settings primitives.
- `ViewController` now renders the second-level settings page with `UITableView` sections and Masonry constraints.
- `DAHeroTableViewCell` and `DASettingsTableViewCell` provide table-backed card/list rows.
- `DAMultiCameraDetailViewController` renders the third-level camera settings page and synchronizes camera selections back to the second-level page through a delegate.
- `DAMultiCameraDiagramView` draws the four-camera diagram locally to match the Figma structure when original image assets are unavailable.
- `Podfile` imports Masonry through CocoaPods; open the `.xcworkspace` after running `pod install`.
- `Info.plist` declares a launch screen so the app runs full-screen on modern iPhone simulators.
- Later UI issues should consume these token and data APIs instead of scattering constants in view code.

## Visual Verification

- Verified on iPhone 16 Simulator with iOS 18.5.
- The second-level page now follows the recovered Figma ordering: AI card, multi-camera card, AI analysis switch, smart detection settings.
- The multi-camera card pushes the third-level camera settings page.
- The third-level page includes description copy, a four-camera diagram, camera switches, and enabled detection chips.
- Known difference: the AI hero illustration and camera diagram are UIKit-drawn local placeholders rather than exact Figma image/vector assets.
- Current screenshots: `/tmp/aov14-main.png` and `/tmp/aov14-detail.png`.

## Build

```sh
pod install
xcodebuild \
  -workspace DetectionAlarmSettingsDemo.xcworkspace \
  -scheme DetectionAlarmSettingsDemo \
  -sdk iphonesimulator \
  -configuration Debug \
  CODE_SIGNING_ALLOWED=NO \
  build
```

## Run On Simulator

After building, install and launch the app on a booted simulator:

```sh
xcrun simctl install booted ~/Library/Developer/Xcode/DerivedData/DetectionAlarmSettingsDemo-*/Build/Products/Debug-iphonesimulator/DetectionAlarmSettingsDemo.app
xcrun simctl launch booted com.wzq0227.DetectionAlarmSettingsDemo
```
