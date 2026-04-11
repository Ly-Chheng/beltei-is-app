import 'dart:async';
import 'package:beltei_is_app/controllers/auth/auth_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/wave_animation_widget.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:beltei_is_app/widgets/custom_navigationbar_widget.dart';
import 'package:beltei_is_app/controllers/bottomTap/bottom_navigation_controller.dart';
import 'package:get_storage/get_storage.dart';

class BottomNavigationBarScreen extends StatefulWidget {
  const BottomNavigationBarScreen({super.key});

  @override
  State<BottomNavigationBarScreen> createState() => _BottomNavigationBarScreenState();
}

class _BottomNavigationBarScreenState extends State<BottomNavigationBarScreen> {
  final controller = Get.put(BottomNavigationBarController());
  final authCon = Get.put(AuthController());

  final _controller = Get.put(ColorChange());
  StreamSubscription<List<ConnectivityResult>>? subscription;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final accountId = GetStorage().read('accountId');
      if (accountId != null) {
        authCon.roleId.value = int.tryParse(accountId.toString());
      }
    });

    _handleInitialConnectivity();

    subscription = Connectivity().onConnectivityChanged.skip(1).listen((List<ConnectivityResult> results) {
      for (var result in results) {
        if (result == ConnectivityResult.none) {
          _controller.sheetColor.value = AppColor().dangerColor;
          _controller.connectionTitle.value = 'no_internet'.tr;
          _controller.connectionDesc.value = 'no_internet_desc'.tr;
          _controller.connectionIcon.value = Icons.wifi_off_rounded;
          _showNoInternetBottomSheet();
          return;
        } else if (result == ConnectivityResult.mobile || result == ConnectivityResult.wifi || result == ConnectivityResult.ethernet) {
          if (Get.isBottomSheetOpen ?? false) {
            checkColor();
          }
        }
      }
    });
  }

  // Separate function to handle the initial status check
  Future<void> _handleInitialConnectivity() async {
    final initialResults = await Connectivity().checkConnectivity();

    if (initialResults.contains(ConnectivityResult.none)) {
      _controller.sheetColor.value = AppColor().dangerColor;
      _controller.connectionTitle.value = 'no_internet'.tr;
      _controller.connectionDesc.value = 'no_internet_desc'.tr;
      _controller.connectionIcon.value = Icons.wifi_off_rounded;
      _showNoInternetBottomSheet();
    }
  }

  Future<void> checkColor() async {
    await Future.delayed(const Duration(milliseconds: 450), () {
      _controller.sheetColor.value = AppColor().progress;
      _controller.connectionTitle.value = 'connecting'.tr;
      _controller.connectionDesc.value = 'connecting_desc'.tr;
      _controller.connectionIcon.value = Icons.wifi_1_bar_rounded;
    });

    await Future.delayed(const Duration(milliseconds: 450), () {
      _controller.sheetColor.value = AppColor().progress;
      _controller.connectionTitle.value = 'connecting'.tr;
      _controller.connectionDesc.value = 'connecting_desc'.tr;
      _controller.connectionIcon.value = Icons.wifi_2_bar_rounded;
    });

    await Future.delayed(const Duration(milliseconds: 900), () {
      _controller.sheetColor.value = AppColor().successColor;
      _controller.connectionTitle.value = 'connected'.tr;
      _controller.connectionDesc.value = 'connected_desc'.tr;
      _controller.connectionIcon.value = Icons.wifi_rounded;
    });

    await Future.delayed(const Duration(milliseconds: 900), () {
      if (Get.isBottomSheetOpen ?? false) Get.back();
    });
  }

  @override
  void dispose() {
    subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: controller.getSelectedScreen(controller.selectedIndex.value),
        floatingActionButton: controller.hideBottomNav ? SizedBox.shrink() : accountButton(context, () => controller.onItemTapped(1)),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: controller.hideBottomNav
            ? SizedBox.shrink()
            : customNavigationBar(
                context: context,
                currentIndex: controller.selectedIndex.value,
                onTap: controller.onItemTapped,
              ),
      );
    });
  }
}

class ColorChange extends GetxController {
  final sheetColor = AppColor().dangerColor.obs;
  RxString connectionTitle = ''.obs;
  RxString connectionDesc = ''.obs;
  Rx<IconData> connectionIcon = Icons.wifi_off_rounded.obs;
}

// Function to check connection and update color
void _showNoInternetBottomSheet() {
  if (Get.isBottomSheetOpen ?? false) return;
  final cardColor = Get.put(ColorChange());

  Get.bottomSheet(
    WillPopScope(
      onWillPop: () async => false,
      child: Obx(() => Container(
            color: AppTheme().cardTheme,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.ease,
              width: double.infinity,
              margin: EdgeInsets.only(bottom: MediaQuery.of(Get.context!).viewInsets.bottom),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                // color: cardColor.sheetColor.value,
                gradient: LinearGradient(
                  colors: [
                    cardColor.sheetColor.value.withOpacity(0.9),
                    cardColor.sheetColor.value,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SafeArea(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(cardColor.connectionIcon.value, size: 38, color: Colors.white),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            cardColor.connectionTitle.value,
                            style: TextStyle(
                              fontSize: AppFontSize(Get.context!).normalTextSize,
                              fontFamily: AppFontStyle().fontBold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            cardColor.connectionDesc.value,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: AppFontSize(Get.context!).subNormalSize,
                              fontFamily: AppFontStyle().fontRegular,
                              color: Colors.white,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )),
    ),
    isDismissible: false,
    enableDrag: false,
    backgroundColor: Colors.transparent,
  );
}
