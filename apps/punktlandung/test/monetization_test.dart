import 'package:flutter_test/flutter_test.dart';
import 'package:punktlandung/monetization.dart';

void main() {
  test('Banner retry waits and stops after four attempts', () {
    expect(bannerRetryDelay(-1), isNull);
    expect(bannerRetryDelay(0), const Duration(seconds: 10));
    expect(bannerRetryDelay(1), const Duration(seconds: 20));
    expect(bannerRetryDelay(2), const Duration(seconds: 40));
    expect(bannerRetryDelay(3), const Duration(seconds: 80));
    expect(bannerRetryDelay(4), isNull);
  });
  test('Release builds require a valid non-sample banner ID', () {
    const productionId = 'ca-app-pub-1234567890123456/1234567890';
    expect(selectBannerId(production: false, configuredProductionId: productionId), Monetization.testBannerId);
    expect(selectBannerId(production: true, configuredProductionId: productionId), productionId);
    expect(selectBannerId(production: true), isNull);
    expect(selectBannerId(production: true, configuredProductionId: 'invalid'), isNull);
    expect(selectBannerId(production: true, configuredProductionId: Monetization.testBannerId), isNull);
  });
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
