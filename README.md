# AOSP LatinIME Standalone Builder (Android 12)

Reproducible standalone Gradle + CMake wrapper that compiles **Google's upstream AOSP Keyboard (`LatinIME`)** directly from `platform/packages/inputmethods/LatinIME` (`android12-release`) **without syncing a 200 GB AOSP tree** and **without modifying a single line of upstream Google source code**.

## Highlights
- **100% upstream Google source:** clones `https://android.googlesource.com/platform/packages/inputmethods/LatinIME` (`android12-release`) untouched.
- **Universal native ABI:** builds `libjni_latinime.so` from `native/jni/` with Android NDK (`c++_static`) for both **`arm64-v8a`** and **`armeabi-v7a`**.
- **Android 12 native (`targetSdk 32`, `minSdk 21`):** includes `android:exported`, native `SetupActivity` (`MAIN` + `LAUNCHER`) for the *Show app icon* toggle, and all upstream AOSP subtypes and uncompressed `.dict` dictionaries (`mmap`-ready).
- **Device-agnostic versioning:** `versionName = "12"`, `package = "com.android.inputmethod.latin"`.

## Prerequisites
- **JDK 17**
- **Gradle 8.5+**
- **Android SDK** (`platforms;android-32`, `build-tools;34.0.0` or `32.0.0`, `ndk;25.2.9519653`, `cmake;3.22.1`)

## Build
```bash
export ANDROID_HOME=/path/to/android-sdk
export JAVA_HOME=/path/to/jdk-17

# Unsigned aligned APK
./build.sh

# Or sign directly with PKCS#8 key + X.509 certificate
./build.sh --key /path/to/key.pk8 --cert /path/to/cert.crt
```

Output is written to `out/LatinIME-aosp12.apk`.

## Notes on "Show app icon" (Android 10+)
- When installed as a **system app** (`/product/app/` or `/system/app/`, `FLAG_SYSTEM`), toggling *Settings → Advanced → Show app icon* cleanly hides/shows the launcher icon.
- When installed as a **user app** (`/data/app/`), Android 10+ `LauncherAppsService` intentionally prevents non-system apps from fully hiding themselves and replaces the disabled launcher activity with an *App info* shortcut until the toggle is turned back on or the APK is installed as a system app.

## License
Build scripts in this repository are licensed under Apache-2.0. Upstream AOSP `LatinIME` source is © The Android Open Source Project (Apache-2.0).
