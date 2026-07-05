// Minimal AdManager wrapper for google_mobile_ads
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdManager {
  static Future<void> initialize() async {
    // Already initialized in main; placeholder for any preloading logic
  }

  static InterstitialAd? _interstitial;

  static void loadInterstitial() {
    InterstitialAd.load(
      adUnitId: '<YOUR_INTERSTITIAL_AD_UNIT>',
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(onAdLoaded: (ad) {
        _interstitial = ad;
      }, onAdFailedToLoad: (err) {
        _interstitial = null;
      }),
    );
  }

  static void showInterstitial() {
    if (_interstitial == null) return;
    _interstitial!.show();
    _interstitial = null;
    loadInterstitial();
  }

  static Future<void> showRewarded(Function(RewardItem) onRewarded) async {
    await RewardedAd.load(
      adUnitId: '<YOUR_REWARDED_AD_UNIT>',
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(onAdLoaded: (ad) {
        ad.show(onUserEarnedReward: (ad, reward) => onRewarded(reward));
      }, onAdFailedToLoad: (err) {}),
    );
  }
}
