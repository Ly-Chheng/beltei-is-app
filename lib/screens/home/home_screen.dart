import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:beltei_is_app/controllers/menus/banner/banner_controller.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/screens/home/menus_data.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/splash_screen_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:upgrader/upgrader.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Upgrader upgrader;
  final _bannerController = Get.put(BannerController());

  bool bannerAlert = true;
  int currentIndex = 0;
  RxInt selectIndex = 0.obs;

  @override
  void initState() {
    super.initState();
    upgrader = Upgrader(
      debugLogging: false,
      languageCode: 'en',
      durationUntilAlertAgain: Duration.zero,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _bannerController.fetchBanners();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar Block
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/home/header.png',
              fit: BoxFit.fill,
              height: 43,
            ),
          ],
        ),
        backgroundColor: AppColor().primaryColor,
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        shadowColor: Colors.black12,
        elevation: 2,
      ),

      // BODY BLOCK
      body: Obx(() {
        final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;
        // =============
        // PORTRAIT MODE
        // =============
        if (isPortrait) {
          return Container(
            padding: EdgeInsets.all(context.isTablet ? 12 : 8),
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
              maxHeight: MediaQuery.of(context).size.height,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _bannerSlider(context, currentIndex, isPortrait: isPortrait, setState: (index) => setState(() => currentIndex = index)),
                _buildSlogan(context),
                _buildChangeLanguage(context),
                _menusCard(context, menusTop),
                _menusCard(context, menusMiddle),
                _menusCard(context, menusBottom),
              ],
            ),
          );
        }

        // ==============
        // LANDSCAPE MODE
        // ==============
        return Column(
          children: [
            const SizedBox(height: 20),
            _buildChangeLanguage(context),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                        child: Column(
                      children: [
                        _bannerSlider(context, currentIndex, isPortrait: isPortrait, setState: (index) => setState(() => currentIndex = index)),
                        _buildSlogan(context),
                      ],
                    )),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        children: [
                          _menusCard(context, menusTop, isPortrait: false),
                          _menusCard(context, menusMiddle, isPortrait: false),
                          _menusCard(context, menusBottom, isPortrait: false),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

/// --------------
/// SLOGAN SECTION
/// --------------
Widget _buildSlogan(BuildContext context) {
  final languageCode = Get.locale!.languageCode;
  return Container(
    alignment: Alignment.center,
    padding: EdgeInsets.symmetric(horizontal: context.isTablet ? 12 : 8),
    margin: EdgeInsets.symmetric(vertical: 8),
    height: context.isTablet ? 50 : 40,
    width: double.infinity,
    decoration: BoxDecoration(
      color: AppColor().primaryColor,
      borderRadius: BorderRadius.circular(8),
    ),
    child: DefaultTextStyle(
      style: getSloganFontStyle(languageCode, context),
      child: AnimatedTextKit(
        repeatForever: true,
        animatedTexts: [
          FadeAnimatedText(
            getLocalLang(languageCode),
            textAlign: TextAlign.center,
            duration: const Duration(seconds: 8),
            fadeInEnd: 0.1,
            fadeOutBegin: 0.9,
          ),
          FadeAnimatedText(
            getSlogan(languageCode),
            textAlign: TextAlign.center,
            duration: const Duration(seconds: 8),
            fadeInEnd: 0.1,
            fadeOutBegin: 0.9,
            textStyle: getSloganFontStyle('en', context),
          ),
        ],
        totalRepeatCount: 1,
      ),
    ),
  );
}

/// ---------------------
/// BANNER SLIDER SECTION
/// ---------------------
Widget _bannerSlider(
  BuildContext context,
  int currentIndex, {
  required void Function(int) setState,
  required bool isPortrait,
}) {
  final isTablet = context.isTablet;
  final bannerController = Get.find<BannerController>();
  final bannerList = bannerController.banners.value.data;
  final isEmptyBanner = bannerList == null || bannerList.isEmpty;

  final CarouselSliderController carouselController = CarouselSliderController();

  if (isEmptyBanner) {
    return bannerController.banners.value.code == 404
        ? AspectRatio(
            aspectRatio: isPortrait
                ? isTablet
                    ? 16 / 9
                    : 16 / 10.5
                : 16 / 11,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                height: isTablet ? 350 : 250,
                decoration: BoxDecoration(
                  color: AppTheme().disableTheme.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.broken_image_rounded, color: AppColor().secondaryText, size: 24),
                    SizedBox(height: 8),
                    Text(
                      'no_data'.tr,
                      style: TextStyle(
                        fontFamily: AppFontStyle().fontRegular,
                        fontSize: AppFontSize(context).normalTextSize,
                        color: AppColor().secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        : AspectRatio(
            aspectRatio: isPortrait
                ? isTablet
                    ? 16 / 9
                    : 16 / 10.5
                : 16 / 11,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Shimmer.fromColors(
                baseColor: AppTheme().skeletonbaseColorTheme,
                highlightColor: AppTheme().skeletonhighlightColorTheme,
                child: Container(
                  width: double.infinity,
                  height: isTablet ? 350 : 250,
                  // height: isTablet ? 350 : 250,
                  decoration: BoxDecoration(
                    color: AppTheme().disableTheme,
                  ),
                ),
              ),
            ),
          );
  }

  return ClipRRect(
    borderRadius: BorderRadius.circular(10),
    child: AspectRatio(
      aspectRatio: isPortrait
          ? isTablet
              ? 16 / 9
              : 16 / 10.5
          : 16 / 11,
      child: CarouselSlider(
        carouselController: carouselController,
        options: CarouselOptions(
          initialPage: currentIndex,
          autoPlay: bannerList.length > 1 ? true : false,
          autoPlayAnimationDuration: Duration(milliseconds: 2000),
          enlargeFactor: 1,
          enlargeStrategy: CenterPageEnlargeStrategy.zoom,
          autoPlayCurve: Curves.decelerate,
          autoPlayInterval: Duration(seconds: 10),
          viewportFraction: isTablet ? 1.02 : 1.04,
          enableInfiniteScroll: bannerList.length > 1 ? true : false,
          onPageChanged: (index, reason) {
            setState(index);
          },
        ),
        items: bannerList.map((item) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: customImageView(imageUrl: item.images ?? "", height: double.infinity, fit: BoxFit.fill, borderRadius: 10, radius: 10),
          );
        }).toList(),
      ),
    ),
  );
}

/// -------------
/// MENUS SECTION
/// -------------
Widget _menusCard(BuildContext context, List<Map<String, dynamic>> menus, {bool isPortrait = true}) {
  return Expanded(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: menus.map((menu) {
        final label = menu['label'] as String;
        final icon = menu['icon'] as String;
        final routeName = menu['routeName'];
        final borderColor = context.isDarkMode ? AppColor().darkBackgroundColor : AppColor().lightBorder;
        return Expanded(
          flex: menu['isElearning'] == true ? 2 : 1,
          child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(menu['topLeftRadius'] ?? 0),
                  topRight: Radius.circular(menu['topRightRadius'] ?? 0),
                  bottomLeft: Radius.circular(menu['bottomLeftRadius'] ?? 0),
                  bottomRight: Radius.circular(menu['bottomRightRadius'] ?? 0),
                ),
                border: Border.all(color: borderColor, width: 0.5),
                color: menu['isElearning'] == true ? AppColor().secondaryColor : AppTheme().cardTheme,
              ),
              child: _iconMenusWidget(
                context: context,
                staticIcon: icon,
                categoryTitle: label,
                isElearning: menu['isElearning'],
                isPortrait: isPortrait,
                onPressed: () {
                  if (routeName is String) {
                    launchUrl(Uri.parse(routeName), mode: LaunchMode.inAppWebView);
                  } else if (routeName is Widget) {
                    Get.to(() => routeName);
                  }
                },
              )),
        );
      }).toList(),
    ),
  );
}

/// -----------------
/// ICON MENUS WIDGET
/// -----------------
Widget _iconMenusWidget({
  required BuildContext context,
  String? staticIcon,
  String? categoryTitle,
  bool? isElearning,
  bool? isPortrait,
  Function()? onPressed,
}) {
  double screenWidth = MediaQuery.of(context).size.width;
  double iconSize = context.isPhone ? screenWidth * 0.12 : (isPortrait == true ? screenWidth * 0.08 : screenWidth * 0.06); // កំណត់ទំហំ Icon ឱ្យស្មើនឹង 15% នៃទទឹងអេក្រង់ (ឧទាហរណ៍)
  double iconELearningSize = context.isPhone ? screenWidth * 0.18 : screenWidth * 0.12; // កំណត់ទំហំ Icon ឱ្យស្មើនឹង 15% នៃទទឹងអេក្រង់ (ឧទាហរណ៍)

  return CupertinoButton(
    padding: EdgeInsets.zero,
    onPressed: onPressed,
    child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.only(top: 8),
        child: isElearning != true || !context.isTablet || isPortrait == false
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    flex: 2,
                    fit: FlexFit.tight,
                    child: Image.asset(
                      staticIcon ?? 'assets/images/menus/unknown.png',
                      width: isElearning == true ? iconELearningSize : iconSize,
                      height: isElearning == true ? iconELearningSize : iconSize,
                      fit: BoxFit.contain,
                    ),
                  ),
                  // Spacer(),
                  SizedBox(
                      height: context.isTablet
                          ? 12
                          : isElearning == true
                              ? 0
                              : 8),
                  Expanded(
                    flex: 1,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 1.0),
                      child: isElearning == true
                          ? _buildRichText(context)
                          : Text(
                              categoryTitle!.tr,
                              style: TextStyle(
                                fontFamily: Get.locale!.languageCode == 'km' ? AppFontStyle().fontRegular : AppFontStyle().fontMedium,
                                fontSize: AppFontSize(context).subNormalSize - (Get.locale!.languageCode == 'km' ? 0 : 1),
                                color: isElearning == true ? AppColor().lightCard : AppTheme().textTheme.withOpacity(.9),
                                height: 1.2,
                              ),
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                            ),
                    ),
                  ),

                  SizedBox(height: isElearning == true ? 5 : 0),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(width: 20),
                  Flexible(
                    flex: 1,
                    fit: FlexFit.tight,
                    child: Image.asset(
                      staticIcon ?? 'assets/images/menus/unknown.png',
                      width: isElearning == true ? iconELearningSize : iconSize,
                      height: isElearning == true ? iconELearningSize : iconSize,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 1.0),
                    child: isElearning == true
                        ? _buildRichText(context)
                        : Text(
                            categoryTitle!.tr,
                            style: TextStyle(
                              fontFamily: Get.locale!.languageCode == 'km' ? AppFontStyle().fontRegular : AppFontStyle().fontMedium,
                              fontSize: AppFontSize(context).subNormalSize,
                              color: isElearning == true ? AppColor().lightCard : AppTheme().textTheme.withOpacity(.9),
                              height: 1.2,
                            ),
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                          ),
                  ),
                  SizedBox(width: 20),
                ],
              )),
  );
}

/// -----------------
/// RICH TEXT SECTION
/// -----------------
Column _buildRichText(BuildContext context) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        'សិក្សាតាមប្រព័ន្ធអេឡិចត្រូនិក',
        style: TextStyle(
          fontSize: context.isTablet ? AppFontSize(context).normalTextSize + 1 : AppFontSize(context).subNormalSize - 1,
          fontFamily: AppFonts().fontKhMedium,
          color: AppColor().lightCard,
          height: 1.2,
        ),
      ),
      SizedBox(height: context.isTablet ? 5 : 0),
      Text(
        'E-LEARNING  在线学习',
        style: TextStyle(
          fontSize: context.isTablet ? AppFontSize(context).subNormalSize + 1 : AppFontSize(context).smallSize - 1,
          fontFamily: AppFonts().fontChiBold,
          color: AppColor().lightCard,
          height: 1.1,
        ),
      ),
    ],
  );
}

/// -----------------------
/// Change Language Section
/// -----------------------
Widget _buildChangeLanguage(BuildContext context) {
  final controller = Get.put(ChangeLanguageController());
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ...controller.languageList.asMap().entries.map((entry) {
          int index = entry.key;
          final item = entry.value;

          return CupertinoButton(
            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.asset(
                      item['image'],
                      width: context.isPhone ? 35 : 50,
                      height: context.isPhone ? 22 : 30,
                      fit: BoxFit.fill,
                    )),
                SizedBox(height: 3),
                Text(item['name'],
                    style: TextStyle(
                      fontFamily: item['name'] == 'English' ? 'Poppins-Regular' : 'Battambang-Regular',
                      fontSize: AppFontSize(context).smallSize,
                      color: AppTheme().textTheme,
                      height: item['name'] == 'ភាសាខ្មែរ' ? 1.3 : 1.1,
                      fontFamilyFallback: [item['key'] == 'en' ? 'Poppins-Regular' : 'Battambang-Regular'],
                    )),
              ],
            ),
            onPressed: () async {
              controller.updateLanguage(controller.langs[index]);
            },
          );
        }),
      ],
    ),
  );
}
