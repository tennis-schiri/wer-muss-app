#!/usr/bin/env bash
# One-time native iOS scaffold generation on macOS, for Xcode Cloud.
set -euo pipefail
cd "$(dirname "$0")/.."

if [[ -f ios/Runner.xcodeproj/project.pbxproj ]]; then
  echo "The native iOS project already exists; refusing to regenerate it." >&2
  exit 1
fi

bash scripts/prepare-ios.sh
# Confirm the same native CocoaPods build and generate both dependency lockfiles.
flutter build ios --release --no-codesign --build-number=1

# Xcode Cloud needs the committed Xcode project with automatic signing and
# the registered App ID. This is the Apple team used by TENNILO Score.
ruby -rxcodeproj <<'RUBY'
project = Xcodeproj::Project.open('ios/Runner.xcodeproj')
runner = project.targets.find { |target| target.name == 'Runner' }
abort 'Runner target not found' unless runner
attributes = project.root_object.attributes
attributes['TargetAttributes'] ||= {}

project.targets.each do |target|
  next unless ['Runner', 'RunnerTests'].include?(target.name)
  bundle_id = target.name == 'Runner' ? 'de.juxilo.wermuss' : 'de.juxilo.wermuss.RunnerTests'
  target.build_configurations.each do |config|
    config.build_settings['PRODUCT_BUNDLE_IDENTIFIER'] = bundle_id
    config.build_settings['DEVELOPMENT_TEAM'] = 'UNKGM2B233'
    config.build_settings['CODE_SIGN_STYLE'] = 'Automatic'
    config.build_settings['MARKETING_VERSION'] = '$(FLUTTER_BUILD_NAME)' if target.name == 'Runner'
  end
  attributes['TargetAttributes'][target.uuid] ||= {}
  attributes['TargetAttributes'][target.uuid]['ProvisioningStyle'] = 'Automatic'
end

project.save
RUBY

chmod +x ios/ci_scripts/ci_post_clone.sh
test -f ios/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme
test -f ios/Runner.xcworkspace/contents.xcworkspacedata
test -f ios/Podfile
test -f ios/Podfile.lock
test -f pubspec.lock
xcodebuild -list -workspace ios/Runner.xcworkspace
