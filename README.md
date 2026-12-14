# qr_scanner

A small Flutter app that scans QR codes and barcodes with the phone camera and shows what it read.

## What it does

1. **Splash screen** (`lib/splash_screen.dart`) shows the app logo for two seconds.
2. **Scanner screen** (`lib/qr_view_example.dart`) opens the rear camera behind a square cut-out overlay.
   When a code is recognised it prints the barcode type and the decoded data, for example
   `Barcode Type: qrCode   Data: https://example.com`.

Scanning is handled by [`qr_code_scanner_plus`](https://pub.dev/packages/qr_code_scanner_plus), the
maintained fork of `qr_code_scanner` with the same API; the logo is drawn with
[`flutter_svg`](https://pub.dev/packages/flutter_svg). Both the app and the test import Material widgets from
[`material_ui`](https://pub.dev/packages/material_ui).

## Requirements

- Flutter 3.x with the Android toolchain (this is a mobile app, see [Platforms](#platforms))
- A physical Android or iOS device with a camera. The camera does not work on an emulator without a
  virtual scene, so the scanning screen is meant for a real device.

## Run it

```bash
flutter pub get
flutter run          # pick a connected device with a camera
```

Android needs the camera permission, which is declared in `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.CAMERA"/>
```

iOS needs `NSCameraUsageDescription` in `ios/Runner/Info.plist`. Add it before running on an iPhone:

```xml
<key>NSCameraUsageDescription</key>
<string>This app uses the camera to scan QR codes.</string>
```

## Platforms

Android is the supported target and the one CI builds. **The web target does not compile.**
The scanning plugin has no working web implementation: it calls `ui.platformViewRegistry`, an API Flutter has
removed, so `flutter build web` stops inside the plugin with:

```
Error: Undefined name 'platformViewRegistry'
```

That is a limit of the plugin, not of this app's code, and the scanner would need a camera on the web
anyway. There is no web build here and no screenshots of a running app, because none could be produced
without a device with a camera.

## Project layout

```
lib/main.dart            app entry point, MaterialApp
lib/splash_screen.dart   two-second splash, then pushes the scanner
lib/qr_view_example.dart camera preview, overlay, scan result
test/widget_test.dart    widget test for the splash screen
assets/images/           splash logo (SVG)
```

## Verification

What was actually run for this revision:

| Check | Command | Result |
| --- | --- | --- |
| Static analysis | `flutter analyze` | No issues found (0 errors, 0 warnings, 0 infos) |
| Widget test | `flutter test` | 1 test passed |
| Android build | `flutter build apk --debug` | Run by GitHub Actions on every push and pull request (`.github/workflows/flutter.yml`); no Android SDK was available on the machine where the rest of this work was done |
| Web build | `flutter build web --release` | Fails inside the scanning plugin as described in [Platforms](#platforms) |

The widget test opens the app, checks that the splash screen renders its logo and title, and then tears the
tree down before the two-second timer fires, because the next screen starts the camera and a widget test has
no camera to give it.

Not verified: an end-to-end scan with a real code. That needs a phone with a camera and was not possible here.
