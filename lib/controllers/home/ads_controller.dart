import 'package:beltei_is_app/models/home/ads_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/widgets/welcome_modal_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart' hide Data;

class AdsController extends GetxController {
  Rx<AdsModel> adsList = AdsModel().obs;
  var isLoading = false.obs;

  /// Storage Keys
  final String kHiddenBannerIds = 'hidden_banner_ids';
  final String kCompletedBannerIds = 'completed_banner_ids_today';
  final String kLastModalDate = 'last_modal_date';

  /// ---------
  /// FETCH ADS
  /// ---------
  Future<void> fetchModalAds() async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/ads',
        method: Method.get,
      );
      adsList.value = AdsModel.fromJson(response);
    } catch (e) {
      isLoading(false);
    } finally {
      isLoading(false);
    }
  }

  /// --------------------
  /// MAIN ENTRY
  /// --------------------
  void tryShowModalAds(BuildContext context) {
    _resetDailyProgressIfNeeded();

    final ads = adsList.value.data ?? [];
    if (ads.isEmpty) return;

    final hiddenIds = _getHiddenIds();
    final completedIds = _getCompletedIds();

    /// show banners NOT hidden and NOT completed today
    final remainingAds = ads.where((ad) {
      return ad.id != null && !hiddenIds.contains(ad.id) && !completedIds.contains(ad.id);
    }).toList();

    if (remainingAds.isEmpty) return;

    /// show one by one
    showModalAd(remainingAds.first, context);
  }

  /// --------------------
  /// SHOW MODAL
  /// --------------------
  void showModalAd(Data banner, BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.8),
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (_, __, ___) {
        return Center(
          child: WelcomeModal(
            bannerData: banner,
            onClose: () => _completeBanner(banner.id!, context),
            onDontShowAgain: () => _hideBannerForever(banner.id!, context),
          ),
        );
      },
      transitionBuilder: (_, animation, __, child) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: CurvedAnimation(
              parent: animation,
              curve: Curves.fastOutSlowIn,
            ),
            child: child,
          ),
        );
      },
    );
  }

  /// --------------------
  /// COMPLETE BANNER
  /// --------------------
  void _completeBanner(int bannerId, BuildContext context) {
    final completed = _getCompletedIds();
    if (!completed.contains(bannerId)) {
      completed.add(bannerId);
      GetStorage().write(kCompletedBannerIds, completed);
    }

    Navigator.of(context).pop();

    Future.delayed(const Duration(milliseconds: 300), () {
      tryShowModalAds(context);
    });
  }

  /// --------------------
  /// HIDE FOREVER
  /// --------------------
  void _hideBannerForever(int bannerId, BuildContext context) {
    final hidden = _getHiddenIds();
    if (!hidden.contains(bannerId)) {
      hidden.add(bannerId);
      GetStorage().write(kHiddenBannerIds, hidden);
    }

    Navigator.of(context).pop();

    Future.delayed(const Duration(milliseconds: 300), () {
      tryShowModalAds(context);
    });
  }

  /// --------------------
  /// DAILY RESET
  /// --------------------
  void _resetDailyProgressIfNeeded() {
    final box = GetStorage();
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final savedDate = box.read(kLastModalDate);

    if (savedDate != today) {
      box.write(kLastModalDate, today);
      box.remove(kCompletedBannerIds);
    }
  }

  /// --------------------
  /// HELPERS
  /// --------------------
  List<int> _getHiddenIds() {
    return GetStorage().read<List>(kHiddenBannerIds)?.cast<int>() ?? [];
  }

  List<int> _getCompletedIds() {
    return GetStorage().read<List>(kCompletedBannerIds)?.cast<int>() ?? [];
  }
}
