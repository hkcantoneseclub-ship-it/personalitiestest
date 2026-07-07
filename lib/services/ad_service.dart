import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Centralized AdMob ad management service.
///
/// AdMob App ID: ca-app-pub-4064204721154067~2279057825
/// (configured in android/app/src/main/AndroidManifest.xml)
///
/// ✅ PRODUCTION Ad Unit IDs are used in release builds.
/// 🧪 In debug builds, Google's OFFICIAL TEST Ad Unit IDs are used instead.
/// This follows AdMob best practice: never request production ads from
/// development/test devices to avoid invalid traffic and policy violations.
/// See: https://developers.google.com/admob/flutter/test-ads
class AdService {
  AdService._();
  static final AdService instance = AdService._();

  // ---------------------------------------------------------------------
  // PRODUCTION Ad Unit IDs (real, provided by app owner)
  // ---------------------------------------------------------------------
  static const String _prodAppOpenAdUnitId =
      'ca-app-pub-4064204721154067/4566309817';
  static const String _prodInterstitialAdUnitId =
      'ca-app-pub-4064204721154067/7304118400';
  static const String _prodBannerAdUnitId =
      'ca-app-pub-4064204721154067/7798942424';

  // ---------------------------------------------------------------------
  // TEST Ad Unit IDs (Google official test IDs - used only in debug mode)
  // ---------------------------------------------------------------------
  static const String _testAppOpenAdUnitId =
      'ca-app-pub-3940256099942544/9257395921';
  static const String _testInterstitialAdUnitId =
      'ca-app-pub-3940256099942544/1033173712';
  static const String _testBannerAdUnitId =
      'ca-app-pub-3940256099942544/6300978111';

  /// Use test ad unit IDs automatically in debug/profile builds, and the
  /// real production ad unit IDs in release builds.
  String get appOpenAdUnitId =>
      kReleaseMode ? _prodAppOpenAdUnitId : _testAppOpenAdUnitId;
  String get interstitialAdUnitId =>
      kReleaseMode ? _prodInterstitialAdUnitId : _testInterstitialAdUnitId;
  String get bannerAdUnitId =>
      kReleaseMode ? _prodBannerAdUnitId : _testBannerAdUnitId;

  bool _isInitialized = false;
  bool _isShowingAppOpenAd = false;

  AppOpenAd? _appOpenAd;
  InterstitialAd? _interstitialAd;

  DateTime? _appOpenAdLoadTime;
  static const Duration _appOpenAdMaxCacheDuration = Duration(hours: 4);

  /// Initialize the Mobile Ads SDK. Call this once at app startup.
  Future<void> initialize() async {
    if (_isInitialized) return;
    if (kIsWeb) {
      // google_mobile_ads does not support Web; skip gracefully.
      return;
    }
    try {
      await MobileAds.instance.initialize();
      _isInitialized = true;
      // Preload the first App Open Ad and Interstitial Ad right away.
      loadAppOpenAd();
      loadInterstitialAd();
    } catch (e) {
      if (kDebugMode) {
        debugPrint('AdService: MobileAds initialization failed: $e');
      }
    }
  }

  bool get _adsSupported => !kIsWeb;

  // ---------------------------------------------------------------------
  // App Open Ad (Splash / Launch Ad)
  // ---------------------------------------------------------------------
  void loadAppOpenAd() {
    if (!_adsSupported) return;
    AppOpenAd.load(
      adUnitId: appOpenAdUnitId,
      request: const AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          _appOpenAd = ad;
          _appOpenAdLoadTime = DateTime.now();
        },
        onAdFailedToLoad: (error) {
          if (kDebugMode) {
            debugPrint('AdService: AppOpenAd failed to load: $error');
          }
          _appOpenAd = null;
        },
      ),
    );
  }

  bool _isAppOpenAdAvailable() {
    if (_appOpenAd == null || _appOpenAdLoadTime == null) return false;
    final expired =
        DateTime.now().difference(_appOpenAdLoadTime!) >
        _appOpenAdMaxCacheDuration;
    if (expired) {
      _appOpenAd?.dispose();
      _appOpenAd = null;
      return false;
    }
    return true;
  }

  /// Show the App Open Ad if it's ready. Calls [onComplete] when the ad is
  /// dismissed, fails to show, or is unavailable — so callers can safely
  /// continue navigation regardless of ad outcome.
  void showAppOpenAdIfAvailable({VoidCallback? onComplete}) {
    if (!_adsSupported || _isShowingAppOpenAd || !_isAppOpenAdAvailable()) {
      onComplete?.call();
      // Try to warm up the next one for later.
      if (_adsSupported && !_isShowingAppOpenAd) {
        loadAppOpenAd();
      }
      return;
    }

    _appOpenAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        _isShowingAppOpenAd = true;
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        _isShowingAppOpenAd = false;
        ad.dispose();
        _appOpenAd = null;
        loadAppOpenAd();
        onComplete?.call();
      },
      onAdDismissedFullScreenContent: (ad) {
        _isShowingAppOpenAd = false;
        ad.dispose();
        _appOpenAd = null;
        loadAppOpenAd();
        onComplete?.call();
      },
    );

    _appOpenAd!.show();
  }

  // ---------------------------------------------------------------------
  // Interstitial Ad (Between Quiz completion and Result screen)
  // ---------------------------------------------------------------------
  void loadInterstitialAd() {
    if (!_adsSupported) return;
    InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (error) {
          if (kDebugMode) {
            debugPrint('AdService: InterstitialAd failed to load: $error');
          }
          _interstitialAd = null;
        },
      ),
    );
  }

  /// Show the interstitial ad if ready, then invoke [onComplete].
  /// If the ad isn't ready, [onComplete] is invoked immediately so the
  /// app flow (e.g. navigating to the result screen) is never blocked.
  void showInterstitialAd({required VoidCallback onComplete}) {
    if (!_adsSupported || _interstitialAd == null) {
      onComplete();
      // Preload for next time.
      loadInterstitialAd();
      return;
    }

    _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _interstitialAd = null;
        loadInterstitialAd();
        onComplete();
      },
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _interstitialAd = null;
        loadInterstitialAd();
        onComplete();
      },
    );

    _interstitialAd!.show();
    _interstitialAd = null;
  }

  void dispose() {
    _appOpenAd?.dispose();
    _interstitialAd?.dispose();
  }
}

/// Reusable Banner Ad widget that can be placed at the bottom of any screen.
/// Automatically loads and disposes the banner ad with its own lifecycle.
class BannerAdWidget extends StatefulWidget {
  const BannerAdWidget({super.key});

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? _bannerAd;
  bool _isLoaded = false;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      _loadBannerAd();
    }
  }

  void _loadBannerAd() {
    final bannerAd = BannerAd(
      adUnitId: AdService.instance.bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (!mounted) {
            ad.dispose();
            return;
          }
          setState(() {
            _isLoaded = true;
          });
        },
        onAdFailedToLoad: (ad, error) {
          if (kDebugMode) {
            debugPrint('AdService: BannerAd failed to load: $error');
          }
          ad.dispose();
        },
      ),
    );
    _bannerAd = bannerAd;
    _bannerAd!.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb || !_isLoaded || _bannerAd == null) {
      return const SizedBox.shrink();
    }
    return SafeArea(
      top: false,
      child: Container(
        width: _bannerAd!.size.width.toDouble(),
        height: _bannerAd!.size.height.toDouble(),
        alignment: Alignment.center,
        color: Colors.transparent,
        child: AdWidget(ad: _bannerAd!),
      ),
    );
  }
}
