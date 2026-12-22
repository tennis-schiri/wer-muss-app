#!/usr/bin/env bash
# Xcode Cloud: prepare the Flutter dependencies before its signed archive.
set -euo pipefail

cd "${CI_PRIMARY_REPOSITORY_PATH:?Xcode Cloud repository path is missing}"
: "${CI_BUILD_NUMBER:?Xcode Cloud build number is missing}"

# Use the same Flutter release as the successful unsigned iPhone build.
FLUTTER_VERSION=3.50.3
FLUTTER_ROOT="$HOME/flutter-$FLUTTER_VERSION"
if [[ ! -x "$FLUTTER_ROOT/bin/flutter" ]]; then
  git clone --depth 1 --branch "$FLUTTER_VERSION" https://github.com/flutter/flutter.git "$FLUTTER_ROOT"
fi
export PATH="$FLUTTER_ROOT/bin:$PATH"

flutter --version
flutter config --no-analytics
flutter precache --ios
flutter pub get

if ! command -v pod >/dev/null 2>&1; then
  HOMEBREW_NO_AUTO_UPDATE=1 brew install cocoapods
fi

# Generate Flutter's build settings with the Apple-assigned build number.
# --config-only does not build or sign an app; Xcode Cloud performs the archive.
flutter build ios --config-only --release --no-codesign \
  --build-name=1.0 --build-number="$CI_BUILD_NUMBER" \
  --dart-define=JUXILO_RELEASE_ADS="${JUXILO_RELEASE_ADS:-false}"

cd ios
pod install --deployment
