#!/usr/bin/env bash
# Prepare the native Runner project for the registered Apple App ID.
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ "$(uname -s)" != Darwin ]]; then
  echo "Run on macOS with Flutter, Xcode and CocoaPods installed." >&2
  exit 1
fi
if [[ ! -f ios/Runner.xcodeproj/project.pbxproj ]]; then
  flutter create --platforms=ios --project-name wer_muss --org de.juxilo .
fi
python3 - <<'PY'
from pathlib import Path
import re
p = Path("ios/Runner.xcodeproj/project.pbxproj")
old = p.read_text()
counts = {"app": 0, "tests": 0}
def set_id(match):
    prefix, raw, suffix = match.groups()
    value = raw.strip().strip('"')
    if value.startswith("$("):
        return match.group(0)
    if value.endswith(".RunnerTests"):
        new = "de.juxilo.wermuss.RunnerTests"
        counts["tests"] += 1
    else:
        if value not in {"com.example.werMuss", "com.example.wer_muss", "de.juxilo.werMuss", "de.juxilo.wer_muss", "de.juxilo.wermuss"}:
            raise SystemExit(f"Unexpected bundle identifier: {value}; inspect the Runner target before continuing.")
        new = "de.juxilo.wermuss"
        counts["app"] += 1
    return prefix + new + suffix
updated = re.sub(r"(PRODUCT_BUNDLE_IDENTIFIER\s*=\s*)([^;\n]+)(;)", set_id, old)
if counts["app"] < 1:
    raise SystemExit("No Runner bundle identifiers found.")
if updated != old:
    p.write_text(updated)
print(f"Runner: de.juxilo.wermuss ({counts['app']} configurations)")
PY
# The official Google sample App ID is for development only.
# Do not use this script as a production-advertising configuration.
plist=ios/Runner/Info.plist
set_or_add() {
  local key="$1" value="$2"
  /usr/libexec/PlistBuddy -c "Set :${key} ${value}" "$plist" 2>/dev/null ||
    /usr/libexec/PlistBuddy -c "Add :${key} string ${value}" "$plist"
}
set_or_add CFBundleDisplayName 'Wer muss?!'
if ! /usr/libexec/PlistBuddy -c 'Print :GADApplicationIdentifier' "$plist" >/dev/null 2>&1; then
  set_or_add GADApplicationIdentifier 'ca-app-pub-3940256099942544~1458002511'
fi
flutter pub get
echo "Ready for Xcode: ios/Runner.xcworkspace (after CocoaPods/build setup)."
