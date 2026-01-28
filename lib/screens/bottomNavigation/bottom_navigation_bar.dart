import 'dart:async';
import 'package:beltei_is_app/controllers/auth/get_profile_controller.dart';
import 'package:beltei_is_app/controllers/elearning/lessons/video_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
// import 'package:beltei_is_app/services/connectivity_service.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:beltei_is_app/widgets/custom_navigationbar_widget.dart';
import 'package:beltei_is_app/controllers/bottomNavigationBar/navigationbar.dart';

class BottomNavigationBarScreen extends StatefulWidget {
  final int initialIndex;
  final bool openDirectly;
  final String screen;

  const BottomNavigationBarScreen({
    super.key,
    this.initialIndex = 0,
    this.openDirectly = false,
    this.screen = 'home',
  });

  @override
  State<BottomNavigationBarScreen> createState() => _BottomNavigationBarScreenState();
}

class _BottomNavigationBarScreenState extends State<BottomNavigationBarScreen> {
  final controller = Get.put(BottomNavigationBarController());
  final videoController = Get.put(VideoController());
  final _getProfileController = Get.put(GetProfileController());

  StreamSubscription<List<ConnectivityResult>>? subscription;
  // Rx variable to hold the color
  final _controller = Get.put(ColorChange());

  @override
  void initState() {
    super.initState();
    _getProfileController.getUserProfile();

    // 2. Check initial status BEFORE starting the listener
    _handleInitialConnectivity();

    // 3. Start listening to changes, skipping the initial event
    subscription = Connectivity().onConnectivityChanged.skip(1).listen((List<ConnectivityResult> results) {
      for (var result in results) {
        if (result == ConnectivityResult.none) {
          _controller.sheetColor.value = AppColor().dangerColor;
          _controller.connectionTitle.value = 'no_internet'.tr;
          _controller.connectionDesc.value = 'no_internet_desc'.tr;
          _controller.connectionIcon.value = Icons.wifi_off_rounded;
          _showNoInternetBottomSheet();
          // Important: return early after showing the bottom sheet
          return;
        } else if (result == ConnectivityResult.mobile || result == ConnectivityResult.wifi || result == ConnectivityResult.ethernet) {
          if (Get.isBottomSheetOpen ?? false) {
            checkColor();
          }
        }
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.selectedIndex.value = widget.initialIndex;
      if (widget.openDirectly) {
        Get.toNamed('/${widget.screen}');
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

  // -----------------------------
  // COLOR TRANSITION WHEN CONNECTED
  // -----------------------------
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

  void _onItemTapped(int index) {
    controller.selectedIndex.value = index;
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
        body: controller.screenWidget[controller.selectedIndex.value],
        bottomNavigationBar: customNavigationBar(
          currentIndex: controller.selectedIndex.value,
          onTap: _onItemTapped,
          context: context,
          profileUser: _getProfileController.getProfile.value.data?.profile ?? '',
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
            BottomNavigationBarItem(icon: Icon(Icons.book), label: "course"),
            BottomNavigationBarItem(icon: Icon(Icons.school), label: "mylearning"),
            BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: "more"),
          ],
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
