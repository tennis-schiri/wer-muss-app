import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// iOS monetization. Test ads are the default; signed release builds can opt in to their own AdMob unit.
class Monetization extends ChangeNotifier {
  Monetization._();
  static final instance = Monetization._();
  static const _store = MethodChannel('de.juxilo.punktlandung/monetization');
  static const testBannerId = 'ca-app-pub-3940256099942544/2934735716';
  static const releaseAds = bool.fromEnvironment('JUXILO_RELEASE_ADS');
  String? _bannerId;
  String? get bannerId => _bannerId;

  bool get supported => !kIsWeb && Platform.isIOS;

  bool _started = false;
  bool _configurationKnown = false;
  bool _adsConfigured = false;
  bool _online = false;
  bool _entitlementKnown = false;
  bool _owned = false;
  bool _consentBusy = false;
  bool _consentChecked = false;
  bool _canRequestAds = false;
  bool _privacyRequired = false;
  bool _storeBusy = false;
  bool _priceBusy = false;
  String? _price;
  int _entitlementRevision = 0;
  String _adEvent = 'Waiting';

  // Test-build diagnostics only; never includes identifiers or user data.
  String get adDiagnostic => '$_adEvent | online=$_online | '
      'configured=$_adsConfigured | verified=$_entitlementKnown | '
      'owned=$_owned | consent=$_consentChecked/$_canRequestAds';

  void reportAdEvent(String event) {
    if (_adEvent == event) return;
    _adEvent = event;
    debugPrint('JUXILO ads: $event');
    notifyListeners();
  }
  Future<InitializationStatus>? _adsInitialization;

  bool get online => _online;
  bool get owned => _owned;
  bool get entitlementKnown => _entitlementKnown;
  bool get storeBusy => _storeBusy;
  String? get price => _price;
  bool get privacyRequired => _privacyRequired;
  bool get consentBusy => _consentBusy;
  bool get shouldCollectConsent => supported && _online && _adsConfigured &&
      _entitlementKnown && !_owned && !_consentBusy && !_consentChecked;
  bool get showPreview => !releaseAds && supported && _configurationKnown &&
      !_adsConfigured && _entitlementKnown && !_owned;

  bool get mayRequestAds => testAdsAllowed(
    supported: supported,
    online: _online,
    configured: _adsConfigured,
    entitlementKnown: _entitlementKnown,
    owned: _owned,
    consentReady: !_consentBusy && _consentChecked && _canRequestAds,
  );

  Future<void> start() async {
    if (!supported || _started) return;
    _started = true;
    _store.setMethodCallHandler((call) async {
      if (call.method == 'networkChanged' && call.arguments is bool) {
        _online = call.arguments as bool;
        if (_online) _entitlementKnown = false;
        notifyListeners();
        if (_online) {
          unawaited(refreshEntitlement());
          unawaited(refreshPrice());
        }
      } else if (call.method == 'entitlementChanged' &&
          call.arguments is bool) {
        _entitlementRevision++;
        _owned = call.arguments as bool;
        _entitlementKnown = true;
        notifyListeners();
      }
    });
    try {
      final config = await _store.invokeMapMethod<String, dynamic>('configuration');
      _bannerId = selectBannerId(
        production: releaseAds,
        configuredProductionId: config?['productionBannerId'] as String?,
      );
      _adsConfigured = config?['adsConfigured'] == true && _bannerId != null;
      _online = config?['online'] == true;
      _configurationKnown = true;
      notifyListeners();
    } catch (_) {
      // No native configuration: fail closed, keep the game playable.
    }
    await refreshEntitlement();
    if (_adsConfigured) {
      // Preserve access to privacy options even after a purchase.
      try {
        _privacyRequired = await ConsentInformation.instance
            .getPrivacyOptionsRequirementStatus() ==
            PrivacyOptionsRequirementStatus.required;
        notifyListeners();
      } catch (_) {
        // UMP will initialize its local state on the first consent update.
      }
    }
    if (_online) unawaited(refreshPrice());
  }

  Future<void> refreshEntitlement() async {
    if (!supported || _storeBusy) return;
    final revision = ++_entitlementRevision;
    try {
      final result = await _store.invokeMethod<bool>('isOwned');
      if (result != null && revision == _entitlementRevision && !_storeBusy) {
        final wasOwned = _owned;
        _owned = result;
        _entitlementKnown = true;
        notifyListeners();
        if (wasOwned && !result) unawaited(refreshPrice());
      }
    } catch (_) {
      // Keep the last StoreKit-verified state; no ads on unknown entitlement.
    }
  }

  Future<void> refreshPrice() async {
    if (!supported || !_online || _priceBusy || _owned) return;
    _priceBusy = true;
    try {
      _price = await _store.invokeMethod<String>('price')
          .timeout(const Duration(seconds: 15));
    } catch (_) {
      _price = null;
    } finally {
      _priceBusy = false;
      notifyListeners();
    }
  }

  /// Called only from the visible welcome screen, never during a game.
  Future<void> ensureConsent(bool Function() onWelcomeScreen) async {
    if (!supported || !_online || !_adsConfigured ||
        !_entitlementKnown || _owned || _consentChecked ||
        _consentBusy || !onWelcomeScreen()) return;
    _consentBusy = true;
    _canRequestAds = false;
    reportAdEvent('Checking consent');
    notifyListeners();
    try {
      final update = Completer<bool>();
      ConsentInformation.instance.requestConsentInfoUpdate(
        ConsentRequestParameters(),
        () { if (!update.isCompleted) update.complete(true); },
        (error) {
          reportAdEvent('Consent update error ${error.errorCode}');
          if (!update.isCompleted) update.complete(false);
        },
      );
      if (!await update.future.timeout(const Duration(seconds: 30),
          onTimeout: () {
            reportAdEvent('Consent update timeout');
            return false;
          })) {
        await _recoverConsent();
        return;
      }
      if (!_online || _owned || !onWelcomeScreen()) return;
      _privacyRequired = await ConsentInformation.instance
          .getPrivacyOptionsRequirementStatus() ==
          PrivacyOptionsRequirementStatus.required;
      if (!_online || _owned || !onWelcomeScreen()) return;
      final form = Completer<bool>();
      await ConsentForm.loadAndShowConsentFormIfRequired((error) {
        if (error != null) reportAdEvent('Consent form error ${error.errorCode}');
        if (!form.isCompleted) form.complete(error == null);
      });
      if (!await form.future.timeout(const Duration(minutes: 5),
          onTimeout: () => false)) {
        await _recoverConsent();
        return;
      }
      _privacyRequired = await ConsentInformation.instance
          .getPrivacyOptionsRequirementStatus() ==
          PrivacyOptionsRequirementStatus.required;
      _canRequestAds = await ConsentInformation.instance.canRequestAds();
      _consentChecked = true;
      reportAdEvent(_canRequestAds ? 'Consent ready' : 'Ads not permitted by UMP');
    } catch (error) {
      reportAdEvent('Consent exception ${error.runtimeType}');
      await _recoverConsent();
    } finally {
      _consentBusy = false;
      notifyListeners();
    }
  }

  // UMP can retain valid permission from an earlier session. Never bypass it.
  Future<void> _recoverConsent() async {
    try {
      _canRequestAds = await ConsentInformation.instance.canRequestAds();
      _consentChecked = _canRequestAds;
      if (_canRequestAds) reportAdEvent('Existing consent accepted by UMP');
    } catch (_) {
      _canRequestAds = false;
      _consentChecked = false;
    }
  }

  Future<bool> showPrivacyOptions() async {
    if (!supported || !_online || !_adsConfigured ||
        !_privacyRequired || _consentBusy) return false;
    _consentBusy = true;
    _canRequestAds = false;
    notifyListeners();
    try {
      final form = Completer<bool>();
      await ConsentForm.showPrivacyOptionsForm((error) {
        if (!form.isCompleted) form.complete(error == null);
      });
      final success = await form.future.timeout(const Duration(minutes: 5),
          onTimeout: () => false);
      if (!success) {
        _consentChecked = false;
        return false;
      }
      _privacyRequired = await ConsentInformation.instance
          .getPrivacyOptionsRequirementStatus() ==
          PrivacyOptionsRequirementStatus.required;
      _canRequestAds = await ConsentInformation.instance.canRequestAds();
      _consentChecked = true;
      return true;
    } catch (_) {
      _consentChecked = false;
      return false;
    } finally {
      _consentBusy = false;
      notifyListeners();
    }
  }

  Future<InitializationStatus> _initializeAds() async {
    // Keep ad content suitable for the app's general-audience age rating.
    await MobileAds.instance.updateRequestConfiguration(
      RequestConfiguration(maxAdContentRating: MaxAdContentRating.g),
    );
    return MobileAds.instance.initialize();
  }

  Future<bool> prepareAds() async {
    if (!mayRequestAds) return false;
    try {
      reportAdEvent('Initializing ads');
      _adsInitialization ??= _initializeAds();
      await _adsInitialization!.timeout(const Duration(seconds: 45));
      return mayRequestAds;
    } catch (error) {
      reportAdEvent('Ad SDK init error ${error.runtimeType}');
      _adsInitialization = null;
      return false;
    }
  }

  Future<String> purchase({required bool restore}) async {
    if (!supported || !_online || _storeBusy) return 'unavailable';
    _storeBusy = true;
    _entitlementRevision++;
    notifyListeners();
    try {
      final result = await _store.invokeMethod<String>(restore ? 'restore' : 'buy');
      if (result == 'owned') {
        _owned = true;
        _entitlementKnown = true;
      }
      if (result == 'notOwned' && restore) {
        _owned = false;
        _entitlementKnown = true;
      }
      return result ?? 'unavailable';
    } catch (_) {
      return 'error';
    } finally {
      _storeBusy = false;
      notifyListeners();
    }
  }
}

/// Bound retries to four attempts with increasing delays.
@visibleForTesting
Duration? bannerRetryDelay(int attempt) => attempt < 0 || attempt >= 4
    ? null : Duration(seconds: 10 * (1 << attempt));

/// All gates must pass; used by both the banner and its tests.
@visibleForTesting
bool testAdsAllowed({
  required bool supported,
  required bool online,
  required bool configured,
  required bool entitlementKnown,
  required bool owned,
  required bool consentReady,
}) => supported && online && configured && entitlementKnown && !owned && consentReady;

/// Never fall back to a sample ad unit in a production build.
@visibleForTesting
String? selectBannerId({required bool production, String? configuredProductionId}) {
  if (!production) return Monetization.testBannerId;
  final id = configuredProductionId?.trim();
  if (id == null || !RegExp(r'^ca-app-pub-\d+/\d+$').hasMatch(id) ||
      id.startsWith('ca-app-pub-3940256099942544/')) return null;
  return id;
}
