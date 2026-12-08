#!/usr/bin/env bash
set -euo pipefail

# Standalone builder for pure Google AOSP LatinIME (android17-qpr2-release).
# Clones upstream source untouched and compiles a universal arm64-v8a + armeabi-v7a APK.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AOSP_BRANCH="${AOSP_BRANCH:-android17-qpr2-release}"
AOSP_URL="https://android.googlesource.com/platform/packages/inputmethods/LatinIME"
SIGN_KEY=""
SIGN_CERT=""
OUT_NAME="${OUT_NAME:-LatinIME-aosp17.apk}"

while [[ $# -gt 0 ]]; do
    case "$1" in
        --branch) AOSP_BRANCH="$2"; shift 2 ;;
        --key)    SIGN_KEY="$2"; shift 2 ;;
        --cert)   SIGN_CERT="$2"; shift 2 ;;
        --out)    OUT_NAME="$2"; shift 2 ;;
        -h|--help)
            echo "Usage: $0 [--branch android17-qpr2-release] [--key sign.pk8 --cert sign.crt] [--out LatinIME-aosp17.apk]"
            exit 0
            ;;
        *) echo "Unknown option: $1" >&2; exit 1 ;;
    esac
done

: "${ANDROID_HOME:?Set ANDROID_HOME (or ANDROID_SDK_ROOT) to your Android SDK directory}"

if [[ ! -d "$ROOT_DIR/aosp-latinime" ]]; then
    echo "[*] Cloning upstream Google AOSP LatinIME ($AOSP_BRANCH)..."
    git clone --depth 1 --branch "$AOSP_BRANCH" "$AOSP_URL" "$ROOT_DIR/aosp-latinime"
fi

if [[ ! -f "$ROOT_DIR/local.properties" ]]; then
    echo "sdk.dir=$ANDROID_HOME" > "$ROOT_DIR/local.properties"
fi

echo "[*] Building release APK via Gradle + CMake (arm64-v8a + armeabi-v7a)..."
(cd "$ROOT_DIR" && gradle :app:assembleRelease --no-daemon)

BUILD_TOOLS_DIR="$(ls -d "$ANDROID_HOME"/build-tools/* 2>/dev/null | sort -V | tail -n 1)"
[[ -n "$BUILD_TOOLS_DIR" ]] || { echo "No Android build-tools found under $ANDROID_HOME/build-tools" >&2; exit 1; }

RAW_APK="$ROOT_DIR/app/build/outputs/apk/release/app-release-unsigned.apk"
mkdir -p "$ROOT_DIR/out"
ALIGNED_APK="$ROOT_DIR/out/${OUT_NAME%.apk}-aligned.apk"
"$BUILD_TOOLS_DIR/zipalign" -f -p 4 "$RAW_APK" "$ALIGNED_APK"

if [[ -n "$SIGN_KEY" && -n "$SIGN_CERT" ]]; then
    FINAL_APK="$ROOT_DIR/out/$OUT_NAME"
    "$BUILD_TOOLS_DIR/apksigner" sign --key "$SIGN_KEY" --cert "$SIGN_CERT" --out "$FINAL_APK" "$ALIGNED_APK"
    "$BUILD_TOOLS_DIR/apksigner" verify --print-certs "$FINAL_APK"
    echo "[+] Signed APK ready: $FINAL_APK"
else
    echo "[+] Unsigned aligned APK ready: $ALIGNED_APK"
    echo "    Sign with: $BUILD_TOOLS_DIR/apksigner sign --key <key.pk8> --cert <cert.crt> --out out/$OUT_NAME $ALIGNED_APK"
fi
