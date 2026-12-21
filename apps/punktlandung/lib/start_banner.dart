import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Explicitly enabled development-only banner. Production ads are disabled.
class StartBanner extends StatefulWidget {
  const StartBanner({super.key});
  static const enabled = kDebugMode &&
      bool.fromEnvironment('JUXILO_TEST_ADS');
  @override
  State<StartBanner> createState() => _StartBannerState();
}

class _StartBannerState extends State<StartBanner> {
  BannerAd? _ad;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    if (StartBanner.enabled && !kIsWeb &&
        (Platform.isIOS || Platform.isAndroid)) {
      _load();
    }
  }

  Future<void> _load() async {
    try {
      await MobileAds.instance.initialize();
      if (!mounted) return;
      final ad = BannerAd(
        adUnitId: Platform.isIOS
            ? 'ca-app-pub-3940256099942544/2934735716'
            : 'ca-app-pub-3940256099942544/6300978111',
        size: AdSize.banner,
        request: const AdRequest(nonPersonalizedAds: true),
        listener: BannerAdListener(
          onAdLoaded: (ad) {
            if (mounted && identical(_ad, ad)) {
              setState(() => _loaded = true);
            }
          },
          onAdFailedToLoad: (ad, error) {
            if (identical(_ad, ad)) {
              _ad = null;
              if (mounted) setState(() => _loaded = false);
              ad.dispose();
            }
          },
        ),
      );
      _ad = ad;
      await ad.load();
    } catch (_) {
      final ad = _ad;
      _ad = null;
      if (mounted) setState(() => _loaded = false);
      ad?.dispose();
    }
  }

  @override
  void dispose() {
    _ad?.dispose();
    _ad = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ad = _ad;
    if (!_loaded || ad == null ||
        MediaQuery.sizeOf(context).width < 364 ||
        MediaQuery.sizeOf(context).height < 740) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: SizedBox(
        width: 320,
        height: 50,
        child: AdWidget(ad: ad),
      ),
    );
  }
}

