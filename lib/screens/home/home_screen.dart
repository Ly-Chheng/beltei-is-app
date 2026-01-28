import 'package:beltei_is_app/controllers/home/ads_controller.dart';
import 'package:beltei_is_app/controllers/home/banner_controller.dart';
import 'package:beltei_is_app/controllers/home/main_program_controller.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/screens/elearning/grade/grade_level_screen.dart';
import 'package:beltei_is_app/screens/menus/contacts/contact_screen.dart';
import 'package:beltei_is_app/screens/menus/facebook_pages/facebooks_pages_screen.dart';
import 'package:beltei_is_app/screens/menus/history_location/campuses_screen.dart';
import 'package:beltei_is_app/screens/menus/job_opportunity/job_opportunity_screen.dart';
import 'package:beltei_is_app/screens/menus/main_program/main_program_screen.dart';
import 'package:beltei_is_app/screens/menus/news/news_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:beltei_is_app/widgets/update_app_widget.dart';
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
  // Create an instance of BannerController
  final _bannerController = Get.put(BannerController());
  final _mainprogram = Get.put(MainProgramController());
  final controller = Get.put(ChangeLanguageController());
  final _adsController = Get.put(AdsController());
  bool bannerAlert = true;
  int currentIndex = 0;
  RxInt selectIndex = 0.obs;

  List<Map<String, dynamic>> menusTop = [
    {
      'label': 'news',
      'icon': 'assets/images/menus/news.png',
      'routeName': NewsScreen(),
    },
    {
      'label': 'history_location',
      'icon': 'assets/images/menus/about.png',
      'routeName': CampusesScreen(),
    },
    {
      'label': 'main_program',
      'icon': 'assets/images/menus/main_program.png',
      'routeName': MainProgramScreen(),
    },
    {
      'label': 'contact',
      'icon': 'assets/images/menus/contact.png',
      'routeName': ContactScreen(),
    },
  ];

  List<Map<String, dynamic>> menusBottom = [
    {
      'label': 'website',
      'icon': 'assets/images/menus/website.png',
      'routeName': 'https://www.belteigroup.com.kh/index2.html',
    },
    {
      'label': 'facebook',
      'icon': 'assets/images/menus/social_media.png',
      'routeName': FacebooksPagesScreen(),
    },
    {
      'label': 'video_youtube',
      'icon': 'assets/images/menus/video.png',
      'routeName': 'https://www.youtube.com/c/BELTEIGROUP',
    },
    {
      'label': 'job_opportunity',
      'icon': 'assets/images/menus/job_opp.png',
      'routeName': JobOpportunityScreen(),
    },
  ];

  @override
  void initState() {
    super.initState();
    upgrader = Upgrader(
      debugLogging: false,
      languageCode: 'en',
      durationUntilAlertAgain: Duration.zero,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) async {

    });


    _bannerController.fetchBanners();
    Get.find<MainProgramController>().fetchMainProgram();
  }

  // Update your check function to return a boolean
  Future<bool> _checkForUpdate() async {
    await upgrader.initialize();

    if (!mounted) return false;

    if (upgrader.isUpdateAvailable()) {
      showCustomUpgradeDialog(context, upgrader);
      // return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar Block
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(
              'assets/images/home/header.png',
              fit: BoxFit.fill,
              height: 40,
            )
          ],
        ),
        backgroundColor: AppColor().primaryColor,
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        shadowColor: AppColor().secondaryText,
        elevation: 2,
      ),

      // BODY BLOCK
      body: Obx(() {
        final data = _mainprogram.categories.value.data;
        final statusCode = _mainprogram.categories.value.code;
        final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;
        // -------------------- PORTRAIT --------------------
        if (isPortrait) {
          return Container(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
              maxHeight: MediaQuery.of(context).size.height,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /// ------------------------
                /// BANNER SLIDER SECTION
                /// ------------------------
                bannerSlider(context, currentIndex, isPortrait: isPortrait, setState: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                }),

                /// ------------------------
                /// CHANGE LANGUAGE SECTION
                /// ------------------------
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...controller.languageList.asMap().entries.map((entry) {
                        int index = entry.key;
                        final item = entry.value;

                        return CupertinoButton(
                          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 6),
                          child: Column(
                            children: [
                              const SizedBox(height: 10),
                              ClipRRect(
                                  borderRadius: BorderRadius.circular(2),
                                  child: Image.asset(
                                    item['image'],
                                    width: context.isPhone ? 35 : 50,
                                    height: context.isPhone ? 22 : 30,
                                    fit: BoxFit.fill,
                                  )),
                              SizedBox(height: 5),
                              Text(item['name'],
                                  style: TextStyle(
                                    fontFamily: item['name'] == 'English' ? 'Poppins-Regular' : 'Battambang-Regular',
                                    fontSize: AppFontSize(context).smallSize,
                                    color: AppTheme().textTheme,
                                    height: 1.2,
                                    fontFamilyFallback: [item['key'] == 'en' ? 'Poppins-Regular' : 'Battambang-Regular'],
                                  )),
                            ],
                          ),
                          onPressed: () async {
                            controller.updateLanguage(controller.langs[index]);
                            await _mainprogram.fetchMainProgram();
                          },
                        );
                      }),
                    ],
                  ),
                ),

                /// ------------------------
                /// MENUS SECTION
                /// ------------------------
                menusCard(context, menusTop),
                // Row 2
                if (data != null)
                  if (statusCode == 200)
                    Expanded(
                      child: Row(
                        children: [
                          ...data.map((category) {
                            final colorValue = Color(int.parse(category.color!.replaceFirst('#', ''), radix: 16) | 0xFF000000).withOpacity(0.5);
                            return Flexible(
                              flex: 1,
                              fit: FlexFit.tight,
                              child: Container(
                                decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Get.isDarkMode ? AppColor().darkDisableColor.withOpacity(0.2) : AppColor().secondaryText.withOpacity(0.1),
                                    ),
                                    color: colorValue.withOpacity(.5)),
                                child: iconMenusWidget(
                                  context: context,
                                  categoryIcon: category.icon ?? 'assets/images/menus/unknown.png',
                                  categoryTitle: category.title ?? '',
                                  categoryId: category.id ?? 0,
                                  onPressed: () => Get.to(() => GradeLevelScreen(categoryId: category.id ?? 0, title: category.title ?? '')),
                                ),
                              ),
                            );
                          })
                        ],
                      ),
                    ),
                if (data == null) statusCode == 404 ? SizedBox() : menusLoadingWidget(context),
                // Row 3
                menusCard(context, menusBottom)
              ],
            ),
          );
        }

        // -------------------- LANDSCAPE --------------------
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ...controller.languageList.asMap().entries.map((entry) {
                  int index = entry.key;
                  final item = entry.value;

                  return CupertinoButton(
                    padding: const EdgeInsets.only(top: 18, right: 10),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 7.0),
                      child: Column(
                        children: [
                          const SizedBox(width: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(2),
                            child: Image.asset(
                              item['image'],
                              width: context.isPhone ? 32 : 50,
                              height: context.isPhone ? 22 : 30,
                              fit: BoxFit.fill,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(item['name'],
                              style: TextStyle(
                                fontFamily: item['name'] == 'English' ? 'Poppins-Regular' : 'Battambang-Regular',
                                fontSize: AppFontSize(context).smallSize,
                                color: AppTheme().textTheme,
                                height: 1.2,
                                fontFamilyFallback: [item['key'] == 'en' ? 'Poppins-Regular' : 'Battambang-Regular'],
                              )),
                        ],
                      ),
                    ),
                    onPressed: () async {
                      controller.updateLanguage(controller.langs[index]);
                      await _mainprogram.fetchMainProgram();
                    },
                  );
                }),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // BANNER SECTION
                    Expanded(
                      child: bannerSlider(context, currentIndex, isPortrait: isPortrait, setState: (index) {
                        setState(() {
                          currentIndex = index;
                        });
                      }),
                    ),
                    SizedBox(width: 20),
                    // MENU SECTION
                    Expanded(
                      child: Column(
                        children: [
                          // Row 1
                          menusCard(context, menusTop),
                          // Row 2
                          Expanded(
                            child: Row(
                              children: [
                                if (data == null)
                                  statusCode == 404 ? SizedBox() : menusLoadingWidget(context)
                                else
                                  ...data.map((category) {
                                    final colorValue = Color(int.parse(category.color!.replaceFirst('#', ''), radix: 16) | 0xFF000000).withOpacity(0.5);
                                    return Flexible(
                                      flex: 1,
                                      fit: FlexFit.tight,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: Get.isDarkMode ? AppColor().darkDisableColor.withOpacity(0.2) : AppColor().secondaryText.withOpacity(0.1),
                                          ),
                                          color: colorValue,
                                        ),
                                        child: CupertinoButton(
                                          padding: EdgeInsets.zero,
                                          onPressed: () {
                                            Get.to(() => GradeLevelScreen(
                                                  categoryId: category.id ?? 0,
                                                  title: category.title ?? '',
                                                ));
                                          },
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Image.network(
                                                category.icon ?? 'assets/images/menus/unknown.png',
                                                width: context.isPhone ? 48 : 60,
                                                height: context.isPhone ? 48 : 60,
                                              ),
                                              const SizedBox(height: 15),
                                              Flexible(
                                                child: Text(
                                                  category.title!.tr,
                                                  style: TextStyle(
                                                    fontFamily: AppFontStyle().fontRegular,
                                                    fontSize: AppFontSize(context).subNormalSize,
                                                    color: AppTheme().textTheme,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  })
                              ],
                            ),
                          ),
                          // Row 3
                          menusCard(context, menusBottom),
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

Widget homecourseShimmerLoader(BuildContext context) {
  final isTablet = context.isTablet;
  return Column(
    children: List.generate(4, (index) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //* Course Card List
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Shimmer.fromColors(
                baseColor: AppTheme().skeletonbaseColorTheme,
                highlightColor: AppTheme().skeletonhighlightColorTheme,
                enabled: true,
                child: Container(
                  width: isTablet ? 237 : 140,
                  height: isTablet ? 22 : 18,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppTheme().disableTheme,
                  ),
                ),
              ),
              Shimmer.fromColors(
                baseColor: AppTheme().skeletonbaseColorTheme,
                highlightColor: AppTheme().skeletonhighlightColorTheme,
                enabled: true,
                child: Container(
                  width: isTablet ? 100 : 80,
                  height: isTablet ? 18 : 14,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppTheme().disableTheme,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ...List.generate(5, (index) {
                  return Container(
                    margin: EdgeInsets.only(right: 12),
                    width: isTablet ? 255 : 180,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //* Image with duration overlay
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Shimmer.fromColors(
                            baseColor: AppTheme().skeletonbaseColorTheme,
                            highlightColor: AppTheme().skeletonhighlightColorTheme,
                            enabled: true,
                            child: Container(
                              width: isTablet ? 255 : 180,
                              height: isTablet ? 140 : 105,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: AppTheme().disableTheme,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        //* Course title
                        Shimmer.fromColors(
                          baseColor: AppTheme().skeletonbaseColorTheme,
                          highlightColor: AppTheme().skeletonhighlightColorTheme,
                          enabled: true,
                          child: Container(
                            width: isTablet ? 180 : 140,
                            height: isTablet ? 18 : 14,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppTheme().disableTheme,
                            ),
                          ),
                        ),
                        SizedBox(height: 4),
                        Shimmer.fromColors(
                          baseColor: AppTheme().skeletonbaseColorTheme,
                          highlightColor: AppTheme().skeletonhighlightColorTheme,
                          enabled: true,
                          child: Container(
                            width: isTablet ? 200 : 170,
                            height: isTablet ? 12 : 10,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppTheme().disableTheme,
                            ),
                          ),
                        ),
                        SizedBox(height: 4),
                        Shimmer.fromColors(
                          baseColor: AppTheme().skeletonbaseColorTheme,
                          highlightColor: AppTheme().skeletonhighlightColorTheme,
                          enabled: true,
                          child: Container(
                            width: isTablet ? 140 : 80,
                            height: isTablet ? 18 : 14,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppTheme().disableTheme,
                            ),
                          ),
                        ),
                        SizedBox(height: 4),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
          SizedBox(height: 20),
          Divider(color: AppTheme().borderTheme),
          SizedBox(height: 20),
        ],
      );
    }),
  );
}

/// ------------------------
/// BANNER SLIDER SECTION
/// ------------------------
Widget bannerSlider(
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
              child: Container(
                width: double.infinity,
                height: isTablet ? 350 : 250,
                decoration: BoxDecoration(
                  color: AppTheme().disableTheme.withOpacity(0.7),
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

  return AspectRatio(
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
        autoPlayAnimationDuration: Duration(milliseconds: 1200),
        enlargeFactor: 1,
        enlargeStrategy: CenterPageEnlargeStrategy.zoom,
        autoPlayCurve: Curves.decelerate,
        viewportFraction: isTablet ? 1.02 : 1.04,
        enableInfiniteScroll: bannerList.length > 1 ? true : false,
        onPageChanged: (index, reason) {
          setState(index);
        },
      ),
      items: bannerList.map((item) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: customImageView(imageUrl: item.banner ?? "", height: double.infinity, fit: BoxFit.fill, borderRadius: 0, radius: 0),
        );
      }).toList(),
    ),
  );
}

/// ------------------------
/// MENUS SECTION
/// ------------------------
Widget menusCard(BuildContext context, List<Map<String, dynamic>> menus) {
  return Expanded(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: menus.map((menu) {
        final label = menu['label'] as String;
        final icon = menu['icon'] as String;
        final routeName = menu['routeName'];
        return Expanded(
          child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppTheme().borderTheme.withOpacity(.6),
                ),
                color: AppTheme().cardTheme,
              ),
              child: iconMenusWidget(
                context: context,
                staticIcon: icon,
                categoryTitle: label,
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

/// ------------------------
/// MENUS SECTION LOADING
/// ------------------------
Widget menusLoadingWidget(BuildContext context) {
  return Expanded(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: List.generate(
        4,
        (index) => Expanded(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: Get.isDarkMode ? AppColor().darkDisableColor.withOpacity(0.2) : AppColor().secondaryText.withOpacity(0.1),
              ),
              color: AppTheme().cardTheme,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                shimmerLoadingWidget(
                  height: context.isPhone ? 48 : 60,
                  width: context.isPhone ? 48 : 60,
                  borderRadius: 100,
                ),
                SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: shimmerLoadingWidget(
                    height: context.isPhone ? 12 : 16,
                    width: double.infinity,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

/// ------------------------
/// ICON MENUS WIDGET
/// ------------------------
Widget iconMenusWidget({
  required BuildContext context,
  String? categoryIcon,
  String? staticIcon,
  String? categoryTitle,
  int? categoryId,
  Function()? onPressed,
}) {
  return CupertinoButton(
    padding: EdgeInsets.zero,
    onPressed: onPressed,
    child: Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.only(top: 8),
      // color: AppTheme().cardTheme,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(
              flex: 2,
              fit: FlexFit.tight,
              child: staticIcon != null
                  ? Image.asset(
                      staticIcon,
                      width: context.isPhone ? 48 : 60,
                      height: context.isPhone ? 48 : 60,
                      fit: BoxFit.contain,
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        customImageView(
                          imageUrl: categoryIcon ?? 'assets/images/menus/unknown.png',
                          width: context.isPhone ? 48 : 60,
                          height: context.isPhone ? 48 : 60,
                          fit: BoxFit.contain,
                          errorHeight: context.isPhone ? 48 : 60,
                          borderRadius: 100,
                        ),
                      ],
                    )),
          // Spacer(),
          SizedBox(height: context.isTablet ? 12 : 8),
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 1.0),
              child: Text(
                categoryTitle!.tr,
                style: TextStyle(
                  fontFamily: AppFontStyle().fontRegular,
                  fontSize: AppFontSize(context).subNormalSize,
                  color: AppTheme().textTheme.withOpacity(.9),
                  height: 1.2,
                ),
                maxLines: 2,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
