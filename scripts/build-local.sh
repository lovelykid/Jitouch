#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
build_dir="${1:-$root/build/local}"
mkdir -p "$build_dir"
build_dir="$(cd "$build_dir" && pwd)"

xcodebuild \
    -project "$root/jitouch/Jitouch/Jitouch.xcodeproj" \
    -scheme Jitouch \
    -configuration Release \
    -derivedDataPath "$build_dir" \
    "CLANG_MODULE_CACHE_PATH=$build_dir/ModuleCache.noindex" \
    MACOSX_DEPLOYMENT_TARGET=12.0 \
    CODE_SIGNING_ALLOWED=NO \
    CODE_SIGNING_REQUIRED=NO \
    CODE_SIGN_IDENTITY= \
    DEVELOPMENT_TEAM= \
    PROVISIONING_PROFILE_SPECIFIER= \
    PRODUCT_BUNDLE_IDENTIFIER=com.jitouch.Jitouch.ClassicTest \
    build

app="$build_dir/Build/Products/Release/Jitouch.app"
/usr/bin/codesign --force --sign - "$app"
/usr/bin/codesign --verify --strict "$app"
printf '%s\n' "$app"
