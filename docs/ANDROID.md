# LakbayPH — Android Build & Release Guide

This guide covers everything to build, run, and ship LakbayPH on Android.

---

## 1. Prerequisites

- **Flutter** 3.27+ (`flutter --version`)
- **Android Studio** (Hedgehog or newer) with:
  - Android SDK 35 (compile/target)
  - Android SDK Build-Tools
  - Android SDK Command-line Tools
  - Android Emulator
  - At least one system image (Android 13 / API 33 recommended)
- **JDK 17** (bundled with recent Android Studio)
- Accept all licenses:
  ```powershell
  flutter doctor --android-licenses
  ```

Verify everything is green:
```powershell
flutter doctor -v
```

---

## 2. Project Android configuration (already done)

| Setting | Value |
| --- | --- |
| `applicationId` | `ph.lakbay.app` |
| `namespace` | `ph.lakbay.app` |
| `compileSdk` | 35 |
| `targetSdk` | 35 |
| `minSdk` | 23 (Android 6.0+, covers ~99% of PH devices) |
| Java/Kotlin target | 17 |
| MultiDex | enabled |
| Core lib desugaring | enabled |
| R8 / shrinking | enabled in release |
| Locales | `en`, `fil`, `tl` |

Permissions declared in `android/app/src/main/AndroidManifest.xml`:
`INTERNET`, `ACCESS_NETWORK_STATE`, `ACCESS_FINE_LOCATION`,
`ACCESS_COARSE_LOCATION`, `CAMERA`, `READ_MEDIA_IMAGES`.

---

## 3. Run on an Android emulator or device

### Start an emulator
```powershell
flutter emulators                       # list available emulators
flutter emulators --launch <emulator_id>
```

### Or connect a physical device
1. Enable **Developer Options** → **USB Debugging** on the phone.
2. Plug it in and accept the RSA prompt.
3. Confirm it appears:
   ```powershell
   flutter devices
   ```

### Run in debug
```powershell
flutter run -d android
```

### Run in profile / release
```powershell
flutter run --profile -d android
flutter run --release -d android
```

---

## 4. App icon & splash screen

Drop the following PNGs into `assets/branding/` (create the folder):

| File | Size | Purpose |
| --- | --- | --- |
| `icon.png` | 1024×1024 | Master app icon (square, no transparency for iOS) |
| `icon_foreground.png` | 1024×1024 | Adaptive icon foreground (logo on transparent BG) |
| `splash.png` | 1242×2436 (or 1×1 logo) | Native splash logo |

Then regenerate:
```powershell
flutter pub get
flutter pub run flutter_launcher_icons
flutter pub run flutter_native_splash:create
```

If branding assets are not yet supplied, Android will fall back to the
default white/dark splash defined in
`android/app/src/main/res/drawable/launch_background.xml`.

---

## 5. Build a debug APK (sideload-friendly)

```powershell
flutter build apk --debug
```
Output: `build/app/outputs/flutter-apk/app-debug.apk`

---

## 6. Build a release APK (sideload / internal testing)

1. **Generate a keystore** (one-time, keep it safe!):
   ```powershell
   keytool -genkey -v -keystore android\lakbayph-release.jks `
       -keyalg RSA -keysize 2048 -validity 10000 -alias lakbayph
   ```

2. **Create `android/key.properties`** (copy from `key.properties.example`):
   ```properties
   storePassword=YOUR_STORE_PASSWORD
   keyPassword=YOUR_KEY_PASSWORD
   keyAlias=lakbayph
   storeFile=../lakbayph-release.jks
   ```
   > `key.properties` and `*.jks` are already gitignored — never commit them.

3. **Build:**
   ```powershell
   flutter build apk --release
   ```
   Output: `build/app/outputs/flutter-apk/app-release.apk`

   For per-ABI smaller APKs:
   ```powershell
   flutter build apk --release --split-per-abi
   ```

---

## 7. Build an Android App Bundle (Google Play submission)

```powershell
flutter build appbundle --release
```
Output: `build/app/outputs/bundle/release/app-release.aab`

Upload this `.aab` to the **Google Play Console** → Internal testing → Closed
testing → Production.

---

## 8. Versioning

Edit `pubspec.yaml`:
```yaml
version: 1.0.0+1
#        ^^^^^ versionName   ^ versionCode (must be incremented every release)
```

---

## 9. Common issues

| Symptom | Fix |
| --- | --- |
| `Execution failed for task ':app:checkReleaseAarMetadata'` minSdk too low | Already set to 23 — make sure plugins support it. |
| Map tiles don't load on emulator | Cold-boot emulator, verify it has internet (`adb shell ping 8.8.8.8`). |
| Location permission denied | App needs runtime prompt; ensure `geolocator` (future) or open Settings. |
| `INSTALL_FAILED_UPDATE_INCOMPATIBLE` | Uninstall the debug build (different appId suffix) first: `adb uninstall ph.lakbay.app.debug`. |
| Gradle out of memory | Increase heap in `android/gradle.properties`: `org.gradle.jvmargs=-Xmx4G`. |

---

## 10. Play Store readiness checklist

- [ ] Unique `applicationId` (`ph.lakbay.app`) — **done**
- [ ] App icon + adaptive icon — generate via `flutter_launcher_icons`
- [ ] Splash screen — generate via `flutter_native_splash`
- [ ] Signed release `.aab` — section 7
- [ ] Privacy policy URL (location/AI usage disclosure)
- [ ] Data safety form in Play Console
- [ ] Screenshots (1080×1920 min, 8 max) — use device frames from `docs/DESIGN.md`
- [ ] Short description (80 chars) + Full description (4000 chars)
- [ ] Feature graphic 1024×500
- [ ] Content rating questionnaire
- [ ] Target audience: 13+
