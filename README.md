# Detection Alarm Settings iOS Demo

Objective-C/UIKit demo for the "侦测报警设置" UI.

## Linear

- Project: 侦测报警设置 iOS Demo
- Parent issue: AOV-5
- Current issue: AOV-13

## Figma

- File key: `eGIR8x8Ej05mdDdsjfj4Rm`
- Node: `2007:287`
- Frame: `侦测报警设置-多镜头开`

## Requirements

- Xcode 26.0.1 or newer
- iOS Simulator

## Implementation Notes

- `DASTokens` centralizes Figma colors and typography for `2007:287`.
- `DAMockDataProvider` owns the page copy and mock switch/camera state.
- `DAAIHeroCardView` renders the top AI analysis renewal card with gradient styling and a local illustration placeholder.
- `DASettingCardView`, `DASettingListItemView`, `DASettingSwitchView`, and `DAAccessoryArrowView` provide reusable settings primitives.
- `ViewController` renders the AI analysis switch and smart detection switch list from mock data.
- `ViewController` renders the multi-camera active card from mock camera data.
- `ViewController` owns the safe-area page shell, custom top navigation, and reusable scroll content container.
- `Info.plist` declares a launch screen so the app runs full-screen on modern iPhone simulators.
- Later UI issues should consume these token and data APIs instead of scattering constants in view code.

## Visual Verification

- Verified on iPhone 16 Simulator with iOS 18.5.
- The AI card, switch rows, smart detection section, and multi-camera active card match the Figma layout structure and mock copy for node `2007:287`.
- Known difference: the AI hero illustration is a UIKit-drawn local placeholder rather than the exact Figma vector asset.

## Build

```sh
xcodebuild \
  -project DetectionAlarmSettingsDemo.xcodeproj \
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
