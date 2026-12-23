import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'language.dart';
import 'monetization.dart';

/// The only ad placement: separated from the start button and never on the
/// active play screen. Test or production unit is selected at build time.
class StartBanner extends StatefulWidget {
  const StartBanner({super.key});
  @override
  State<StartBanner> createState() => _StartBannerState();
}

class _StartBannerState extends State<StartBanner> with WidgetsBindingObserver {
  final _mon = Monetization.instance;
  BannerAd? _ad;
  bool _loaded = false;
  bool _attemptedConsent = false;
  bool _attemptedBanner = false;
  bool _syncScheduled = false;
  Timer? _retry;
  int _retryCount = 0;

  void _cancelRetry({bool reset = false}) {
    _retry?.cancel();
    _retry = null;
    if (reset) _retryCount = 0;
  }

  void _retryLater() {
    if (!mounted || !_onWelcome || !_mon.online || _mon.owned ||
        _retry != null) return;
    final delay = bannerRetryDelay(_retryCount);
    if (delay == null) return;
    _retryCount++;
    _retry = Timer(delay, () {
      _retry = null;
      if (!mounted || !_onWelcome || !_mon.online || _mon.owned) return;
      setState(() {
        _attemptedConsent = false;
        _attemptedBanner = false;
      });
      _scheduleSync();
    });
  }

  Future<void> _collectConsent() async {
    await _mon.ensureConsent(() => _onWelcome);
    if (mounted && _mon.shouldCollectConsent) _retryLater();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !_mon.supported) return;
    _cancelRetry(reset: true);
    _attemptedConsent = false;
    if (_ad == null) _attemptedBanner = false;
    unawaited(_refreshOnResume());
  }

  Future<void> _refreshOnResume() async {
    await _mon.start();
    await _mon.refreshEntitlement();
    await _mon.refreshPrice();
    if (!mounted) return;
    setState(() {});
    _scheduleSync();
  }

  bool get _onWelcome => mounted && ModalRoute.of(context)?.isCurrent == true;
  bool get _fits {
    final size = MediaQuery.sizeOf(context);
    return size.width >= 364 && size.height >= 780;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // ModalRoute's inherited status changes when the game or a dialog opens.
    // Do not retain an ad that could refresh underneath another screen.
    if (!_onWelcome) {
      _cancelRetry(reset: true);
      _attemptedConsent = false;
      _attemptedBanner = false;
      final old = _ad;
      _ad = null;
      _loaded = false;
      if (old != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
      }
    }
    _scheduleSync();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _mon.addListener(_changed);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(_mon.start());
      _scheduleSync();
    });
  }

  void _changed() {
    if (!mounted) return;
    if (!_mon.online || _mon.owned) {
      _cancelRetry(reset: true);
      _attemptedConsent = false;
    }
    if (!_mon.mayRequestAds) {
      final old = _ad;
      _ad = null;
      _loaded = false;
      _attemptedBanner = false;
      // Remove AdWidget from the tree before disposing its native view.
      if (old != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
      }
    }
    setState(() {});
    _scheduleSync();
  }

  void _scheduleSync() {
    if (_syncScheduled) return;
    _syncScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _syncScheduled = false;
      if (!_onWelcome || !_mon.supported || _retry != null) return;
      if (_mon.shouldCollectConsent && !_attemptedConsent) {
        _attemptedConsent = true;
        unawaited(_collectConsent());
      }
      if (_fits && _mon.mayRequestAds && !_attemptedBanner) {
        _attemptedBanner = true;
        unawaited(_load());
      }
    });
  }

  Future<void> _load() async {
    final prepared = await _mon.prepareAds();
    if (!mounted) return;
    if (!prepared || !_onWelcome || !_fits || !_mon.mayRequestAds || _ad != null) {
      if (!_onWelcome || !_fits) _attemptedBanner = false;
      if (!prepared && _mon.mayRequestAds) _retryLater();
      return;
    }
    final id = _mon.bannerId;
    if (id == null) return;
    final ad = BannerAd(
      adUnitId: id,
      size: AdSize.banner,
      request: const AdRequest(nonPersonalizedAds: true),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (mounted && identical(_ad, ad) && _mon.mayRequestAds) {
            _cancelRetry(reset: true);
            setState(() => _loaded = true);
            _mon.reportAdEvent('Banner loaded');
          }
        },
        onAdFailedToLoad: (ad, error) {
          if (identical(_ad, ad)) {
            _ad = null;
            if (mounted) {
              setState(() => _loaded = false);
              _mon.reportAdEvent('Banner error ${error.domain}/${error.code}');
              _retryLater();
            }
            ad.dispose();
          }
        },
      ),
    );
    _ad = ad;
    try {
      _mon.reportAdEvent('Requesting banner');
      await ad.load();
    } catch (error) {
      if (identical(_ad, ad)) {
        _ad = null;
        ad.dispose();
        if (mounted) {
          setState(() => _loaded = false);
          _mon.reportAdEvent('Banner exception ${error.runtimeType}');
          _retryLater();
        }
      }
    }
  }

  @override
  void dispose() {
    _cancelRetry();
    WidgetsBinding.instance.removeObserver(this);
    _mon.removeListener(_changed);
    final old = _ad;
    _ad = null;
    old?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _scheduleSync();
    if (!_onWelcome || !_mon.supported || !_fits || _mon.owned) {
      return const SizedBox.shrink();
    }
    final ad = _ad;
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: SizedBox(
        width: 320,
        height: 50,
        child: _mon.mayRequestAds && _loaded && ad != null
            ? AdWidget(ad: ad)
            : _mon.showPreview && _mon.online
                ? DecoratedBox(
                    decoration: BoxDecoration(
                      color: const Color(0xFF25253D),
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(color: const Color(0xFF45435F)),
                    ),
                    child: Center(
                      child: Text(
                        tr(context, 'Werbeplatz · Testvorschau', 'Ad placement · test preview'),
                        style: const TextStyle(fontSize: 12, color: Color(0xFFA9A5BF)),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
      ),
    );
  }
}

/// A visible entry point on the welcome screen, with localized StoreKit price.
class MonetizationButton extends StatelessWidget {
  const MonetizationButton({super.key});

  @override
  Widget build(BuildContext context) {
    final mon = Monetization.instance;
    if (!mon.supported) return const SizedBox.shrink();
    return AnimatedBuilder(
      animation: mon,
      builder: (context, _) => TextButton(
        onPressed: () {
          unawaited(mon.refreshEntitlement());
          unawaited(mon.refreshPrice());
          showDialog<void>(
            context: context,
            builder: (_) => const _PurchaseDialog(),
          );
        },
        child: Text(
          mon.owned ? tr(context, 'Werbefrei ✓', 'Ad-free ✓')
              : tr(context, 'Werbefrei', 'Go ad-free'),
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class _PurchaseDialog extends StatefulWidget {
  const _PurchaseDialog();
  @override
  State<_PurchaseDialog> createState() => _PurchaseDialogState();
}

class _PurchaseDialogState extends State<_PurchaseDialog> {
  final _mon = Monetization.instance;
  String? _result;

  Future<void> _purchase(bool restore) async {
    setState(() => _result = null);
    final result = await _mon.purchase(restore: restore);
    if (mounted) setState(() => _result = result);
  }

  String _message(BuildContext context) {
    if (_mon.owned) return tr(context, 'Werbung wurde dauerhaft entfernt.', 'Ads have been removed permanently.');
    switch (_result) {
      case 'notOwned':
        return tr(context, 'Kein früherer Kauf gefunden.', 'No previous purchase found.');
      case 'pending':
        return tr(context, 'Kauf wartet auf Bestätigung.', 'Purchase is awaiting approval.');
      case 'cancelled':
        return tr(context, 'Kauf abgebrochen.', 'Purchase cancelled.');
      case 'unverified':
      case 'error':
        return tr(context, 'Kauf konnte nicht bestätigt werden. Bitte erneut versuchen.', 'Purchase could not be verified. Please try again.');
    }
    if (!_mon.online) return tr(context, 'Für Kauf und Wiederherstellung ist eine Internetverbindung erforderlich.', 'Purchases and restoration require an internet connection.');
    if (_mon.price == null) return tr(context, 'Der Kauf ist im App Store derzeit nicht verfügbar.', 'The purchase is currently unavailable in the App Store.');
    return tr(context, 'Einmal kaufen, dauerhaft ohne Werbung spielen. Keine Abos.', 'Pay once and play without ads permanently. No subscriptions.');
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _mon,
    builder: (context, _) => AlertDialog(
      title: Text(tr(context, 'Werbung entfernen', 'Remove ads')),
      content: Text(_message(context)),
      actions: [
        if (!_mon.owned)
          FilledButton(
            onPressed: _mon.online && !_mon.storeBusy && _mon.price != null
                ? () => _purchase(false) : null,
            child: Text(tr(context, 'Kaufen · ${_mon.price ?? "–"}', 'Buy · ${_mon.price ?? "–"}')),
          ),
        TextButton(
          onPressed: _mon.online && !_mon.storeBusy ? () => _purchase(true) : null,
          child: Text(tr(context, 'Käufe wiederherstellen', 'Restore purchases')),
        ),
        TextButton(
          onPressed: _mon.storeBusy ? null : () => Navigator.pop(context),
          child: Text(tr(context, 'Schließen', 'Close')),
        ),
      ],
    ),
  );
}

/// May be required by UMP even when the user has since bought ad-free.
class PrivacyOptionsButton extends StatelessWidget {
  const PrivacyOptionsButton({super.key});
  @override
  Widget build(BuildContext context) {
    final mon = Monetization.instance;
    if (!mon.supported) return const SizedBox.shrink();
    return AnimatedBuilder(
      animation: mon,
      builder: (context, _) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (mon.privacyRequired) OutlinedButton(
              onPressed: mon.online && !mon.consentBusy ? () async {
                final shown = await mon.showPrivacyOptions();
                if (!shown && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(tr(context, 'Datenschutzeinstellungen momentan nicht verfügbar.', 'Privacy settings currently unavailable.')),
                  ));
                }
              } : null,
              child: Text(tr(context, 'Werbe-Datenschutzeinstellungen', 'Ad privacy settings')),
            ),
          if (!Monetization.releaseAds)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: SelectableText('Ad test: ${mon.adDiagnostic}',
                style: const TextStyle(fontSize: 11)),
            ),
        ],
      ),
    );
  }
}
