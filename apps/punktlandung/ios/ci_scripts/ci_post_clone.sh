#!/usr/bin/env bash
# Xcode Cloud: prepare the separate Punktlandung Flutter package.
set -euo pipefail
cd "${CI_PRIMARY_REPOSITORY_PATH:?}/apps/punktlandung"
: "${CI_BUILD_NUMBER:?}"
FLUTTER_VERSION=3.50.3
FLUTTER_ROOT="$HOME/flutter-$FLUTTER_VERSION"
if [[ ! -x "$FLUTTER_ROOT/bin/flutter" ]]; then
  git clone --depth 1 --branch "$FLUTTER_VERSION" https://github.com/flutter/flutter.git "$FLUTTER_ROOT"
fi
export PATH="$FLUTTER_ROOT/bin:$PATH"
flutter config --no-analytics
flutter precache --ios
flutter pub get
if ! command -v pod >/dev/null 2>&1; then
  HOMEBREW_NO_AUTO_UPDATE=1 brew install cocoapods
fi
flutter build ios --config-only --release --no-codesign \
  --build-name=1.0 --build-number="$CI_BUILD_NUMBER"
cd ios
pod install --deployment
