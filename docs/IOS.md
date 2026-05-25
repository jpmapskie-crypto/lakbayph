# LakbayPH — iOS Build & Release Guide

This guide covers building, running, and shipping LakbayPH to TestFlight and the
App Store.

> **macOS required.** Xcode is macOS-only. From your current Windows machine you
> can edit/commit code, but the actual iOS build must run on a Mac (or a Mac
> cloud runner like Codemagic / Bitrise / MacInCloud).

---

## 1. Prerequisites (on macOS)

- macOS 14 (Sonoma) or newer
- **Xcode** 15.4+ (App Store)
- Command-line tools: `xcode-select --install`
- **CocoaPods** 1.15+ (`sudo gem install cocoapods`)
- Flutter 3.27+ — same project as Android
- An Apple Developer account ($99/yr) for TestFlight / App Store
- One iOS device or Simulator (iOS 14+)

Run `flutter doctor -v` and ensure the *Xcode* and *iOS toolchain* sections are green.

---

## 2. Project iOS configuration (already done)

| Setting | Value |
| --- | --- |
| `CFBundleDisplayName` | LakbayPH |
| `PRODUCT_BUNDLE_IDENTIFIER` | `ph.lakbay.app` |
| `IPHONEOS_DEPLOYMENT_TARGET` | 14.0 (covers ~99% of active iPhones) |
| Background modes | `location`, `fetch`, `remote-notification` |
| Encryption export | `ITSAppUsesNonExemptEncryption = NO` (no custom crypto) |

Permission strings declared in `ios/Runner/Info.plist`:
- `NSLocationWhenInUseUsageDescription`
- `NSLocationAlwaysAndWhenInUseUsageDescription`
- `NSCameraUsageDescription`
- `NSPhotoLibraryUsageDescription`
- `NSMicrophoneUsageDescription`
- `NSSpeechRecognitionUsageDescription`
- `NSMotionUsageDescription`

---

## 3. First-time setup on macOS

```bash
git clone <repo>
cd lakbayph
flutter pub get
cd ios && pod install && cd ..
```

Open `ios/Runner.xcworkspace` (**not** `.xcodeproj`) in Xcode → select the
`Runner` target → *Signing & Capabilities* tab → choose your team. Xcode will
auto-create a provisioning profile for `ph.lakbay.app`.

---

## 4. Run on Simulator

```bash
open -a Simulator                 # boot a default sim
flutter devices                   # confirm it shows up
flutter run -d "iPhone 15 Pro"
```

---

## 5. Run on a physical iPhone

1. Plug the iPhone in, trust the Mac.
2. In Xcode → *Devices and Simulators* → confirm the phone is present.
3. Settings on the iPhone → General → VPN & Device Management → trust your
   developer profile.
4. Back in the terminal:
   ```bash
   flutter run -d <device-id>
   ```

---

## 6. Build a debug `.app` (for ad-hoc testing)

```bash
flutter build ios --debug --no-codesign
```
Output: `build/ios/iphoneos/Runner.app`

---

## 7. Build a release archive (TestFlight / App Store)

### 7.1 Increment version
Edit `pubspec.yaml`:
```yaml
version: 1.0.0+1   # versionName 1.0.0 / buildNumber 1
```

### 7.2 Build IPA
```bash
flutter build ipa --release \
  --export-options-plist=ios/ExportOptions.plist
```
Output: `build/ios/ipa/Runner.ipa`

(or skip the export-options flag the first time — Flutter will prompt Xcode to
generate one.)

### 7.3 Upload to App Store Connect
**Option A — via Xcode**
- Open `ios/Runner.xcworkspace`
- Product → Archive
- Organizer → Distribute App → App Store Connect → Upload

**Option B — via Transporter app**
- Open the [Transporter](https://apps.apple.com/app/transporter/id1450874784) app
- Drag `build/ios/ipa/Runner.ipa` → Deliver

**Option C — CLI**
```bash
xcrun altool --upload-app -f build/ios/ipa/Runner.ipa \
  -t ios -u "$APPLE_ID" -p "$APP_SPECIFIC_PASSWORD"
```

---

## 8. TestFlight

1. Wait ~15-30 min for App Store Connect to process the build.
2. App Store Connect → TestFlight → Add Internal Testing → invite your team.
3. Submit for Beta App Review (only required for *external* testers).
4. External link lasts 90 days per build.

---

## 9. App Store submission checklist

- [ ] App icon `1024×1024` (no alpha) — auto-generated via
      `flutter pub run flutter_launcher_icons`
- [ ] 6.7" screenshots (iPhone 15 Pro Max) — at least 3, up to 10
- [ ] 6.5" screenshots (older max) optional
- [ ] iPad screenshots if you keep iPad support (recommended: remove iPad family)
- [ ] App Preview videos (15-30s, optional but boosts conversion ~25%)
- [ ] App description (4000 chars), promotional text (170 chars), keywords (100 chars)
- [ ] Support URL + Marketing URL
- [ ] Privacy Policy URL (required — see template in `docs/PRIVACY.md`)
- [ ] Data Collection questionnaire (App Privacy section)
- [ ] Age rating — 4+ (no objectionable content)
- [ ] Category — Primary: Travel · Secondary: Navigation
- [ ] Export compliance — `ITSAppUsesNonExemptEncryption=NO` already set
- [ ] App Review notes — explain Comfort Score™ and community moderation

---

## 10. Common iOS issues

| Symptom | Fix |
| --- | --- |
| `No signing certificate found` | Xcode → Signing & Capabilities → choose team |
| `CocoaPods could not find compatible versions` | `cd ios && pod repo update && pod install` |
| `Module 'X' not found` | Check `Podfile.lock`; delete `ios/Pods` and re-pod |
| Map tiles show blank in iOS sim | Already added ATS exception for `tile.openstreetmap.org` |
| Background location not working | Confirm Info.plist has `UIBackgroundModes → location` |
| App rejected for missing usage strings | All `NS*UsageDescription` keys are in `Info.plist` |
| App rejected (4.0 design) | Use real screenshots, no Lorem ipsum, no debug UI |

---

## 11. CI/CD on macOS (recommended)

- **Codemagic** — Flutter-native, free 500 min/month
- **Bitrise** — Generous free tier
- **GitHub Actions** with `macos-14` runner (2,000 min/month free on private)
- **Fastlane** — `fastlane match` for shared signing certs across team

Example Codemagic workflow snippet:
```yaml
workflows:
  ios-testflight:
    name: iOS · TestFlight
    instance_type: mac_mini_m2
    environment:
      flutter: stable
      xcode: latest
      cocoapods: default
    scripts:
      - flutter pub get
      - cd ios && pod install
      - flutter build ipa --release --export-options-plist=ios/ExportOptions.plist
    artifacts:
      - build/ios/ipa/*.ipa
    publishing:
      app_store_connect:
        api_key: $APP_STORE_CONNECT_PRIVATE_KEY
```
