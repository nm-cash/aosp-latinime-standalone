# AOSP LatinIME Standalone Builder (Android 17 — `android17` branch)

Reproducible standalone Gradle + CMake wrapper that compiles **Google's upstream AOSP Keyboard (`LatinIME`)** directly from `platform/packages/inputmethods/LatinIME` (`android17-qpr2-release` / `android-17.0.0_r2`) **without syncing a 200 GB AOSP tree** and **without modifying a single line of upstream Google source code**.

## Highlights
- **100% upstream Google source:** clones `https://android.googlesource.com/platform/packages/inputmethods/LatinIME` (`android17-qpr2-release`) untouched.
- **Universal native ABI + 16 KB page alignment:** builds `libjni_latinime.so` from `native/jni/` with Android NDK (`c++_static`, `-Wl,-z,max-page-size=16384`) for both **`arm64-v8a`** and **`armeabi-v7a`** (ready for Android 15/16/17 16 KB page-size devices).
- **Modern SDK (`compileSdk 36`, `targetSdk 36`, `minSdk 24`):** includes `android:exported`, native `SetupActivity` (`MAIN` + `LAUNCHER`) for the *Show app icon* toggle, and all upstream AOSP subtypes and uncompressed `.dict` dictionaries (`mmap`-ready).
- **Device-agnostic versioning:** `versionName = "17"`, `versionCode = 37`, `package = "com.android.inputmethod.latin"`.

## Prerequisites
- **JDK 17**
- **Gradle 8.5+**
- **Android SDK** (`platforms;android-36`, `build-tools;36.0.0`, `ndk;25.2.9519653`, `cmake;3.22.1`)

## Build
```bash
export ANDROID_HOME=/path/to/android-sdk
export JAVA_HOME=/path/to/jdk-17

# Unsigned aligned APK
./build.sh

# Or sign directly with PKCS#8 key + X.509 certificate
./build.sh --key /path/to/key.pk8 --cert /path/to/cert.crt
```

Output is written to `out/LatinIME-aosp17.apk`.

## License
Build scripts in this repository are licensed under Apache-2.0. Upstream AOSP `LatinIME` source is © The Android Open Source Project (Apache-2.0).
