import 'package:flutter_test/flutter_test.dart';
import 'package:punktlandung/monetization.dart';

void main() {
  test('Test ads require every gate and must never appear for an owner', () {
    bool check({
      bool supported = true,
      bool online = true,
      bool configured = true,
      bool entitlementKnown = true,
      bool owned = false,
      bool consentReady = true,
    }) => testAdsAllowed(
      supported: supported, online: online, configured: configured,
      entitlementKnown: entitlementKnown, owned: owned, consentReady: consentReady,
    );
    expect(check(), isTrue);
    expect(check(supported: false), isFalse);
    expect(check(online: false), isFalse);
    expect(check(configured: false), isFalse);
    expect(check(entitlementKnown: false), isFalse);
    expect(check(owned: true), isFalse);
    expect(check(consentReady: false), isFalse);
  });
}
