import 'package:beltei_is_app/screens/auth/sign_in_screen.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/utils/change_language.dart';
import 'package:beltei_is_app/widgets/language_icon_view_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:beltei_is_app/utils/app_color.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  int _currentIndex = 0;
  final CarouselSliderController _carouselController = CarouselSliderController();

  final List<Map<String, String>> _onboardingPages = [
    {
      "image": "assets/images/auth/boarding_1.png",
      "title": "on_bording_page_1",
      "description": "on_bording_page_1_des",
    },
    {
      "image": "assets/images/auth/boarding_3.png",
      "title": "on_bording_page_2",
      "description": "on_bording_page_2_des",
    },
    {
      "image": "assets/images/auth/boarding_4.png",
      "title": "on_bording_page_3",
      "description": "on_bording_page_3_des",
    },
  ];

  @override
  void initState() {
    super.initState();
  }

  void _onNext() {
    if (_currentIndex < _onboardingPages.length - 1) {
      setState(() {
        _currentIndex++;
      });
      _carouselController.animateToPage(_currentIndex);
    } else {
      Get.off(const SignInScreen(fromMyLearning: false));
      GetStorage().write("isOnboarding", true);
    }
  }

  void handleSkip() {
    GetStorage().write("isOnboarding", true);
    Get.off(const SignInScreen(fromMyLearning: false));
  }

  @override
  Widget build(BuildContext context) {
    // Get screen size for responsiveness
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    // final bool isTablet = screenWidth >= 600; // Define tablet breakpoint

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        systemOverlayStyle: Get.isDarkMode
            ? SystemUiOverlayStyle.light.copyWith(
                statusBarColor: Colors.transparent,
                systemNavigationBarIconBrightness: Brightness.light,
              )
            : SystemUiOverlayStyle.dark.copyWith(
                statusBarColor: Colors.transparent,
                systemNavigationBarIconBrightness: Brightness.dark,
              ),
        actions: [
          GetBuilder<ChangeLanguageController>(
            init: ChangeLanguageController(),
            builder: (controller) {
              return Padding(
                padding: EdgeInsets.only(right: screenWidth * 0.05),
                child: GestureDetector(
                    onTap: () {
                      buildLanguageDialog(context);
                    },
                    child: languageIconViewWidget(context)),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Carousel Slider
            Expanded(
              flex: 3,
              child: CarouselSlider(
                carouselController: _carouselController,
                options: CarouselOptions(
                  initialPage: _currentIndex,
                  height: screenHeight,
                  viewportFraction: 1,
                  enableInfiniteScroll: false,
                  onPageChanged: (index, reason) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                ),
                items: _onboardingPages.map((item) {
                  return Builder(
                    builder: (controller) {
                      return containerOnBoarding(
                        context: context,
                        image: item['image'].toString(),
                        title: item['title'].toString(),
                        descritption: item['description'].toString(),
                      );
                    },
                  );
                }).toList(),
              ),
            ),
            // Dots Indicator
            Padding(
              padding: EdgeInsets.symmetric(vertical: screenHeight * 0.02),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_onboardingPages.length, (index) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: _currentIndex == index ? 20 : 10,
                    height: 10,
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: _currentIndex == index ? AppColor().primaryColor : AppColor().lightBorder.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  );
                }),
              ),
            ),

            // Buttons Section
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.07,
                vertical: screenHeight * 0.04,
              ),
              child: Row(
                mainAxisAlignment: _currentIndex == _onboardingPages.length - 1 ? MainAxisAlignment.center : MainAxisAlignment.spaceBetween,
                children: [
                  _currentIndex == _onboardingPages.length - 1
                      ? SizedBox.shrink()
                      : ElevatedButton(
                          onPressed: handleSkip,
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.1,
                              vertical: screenHeight * 0.012,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            backgroundColor: Colors.transparent,
                            foregroundColor: Colors.transparent,
                            overlayColor: Colors.transparent,
                            enableFeedback: false,
                            shadowColor: Colors.transparent,
                            elevation: 0,
                          ),
                          child: Text(
                            "skip".tr,
                            style: TextStyle(
                              fontSize: AppFontSize(context).descriptionLargeSize,
                              color: AppTheme().textTheme,
                              fontFamily: AppFontStyle().fontRegular,
                            ),
                          ),
                        ),
                  Expanded(
                    flex: _currentIndex == _onboardingPages.length - 1 ? 1 : 0,
                    child: ElevatedButton(
                      onPressed: _onNext,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor().primaryColor,
                          padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.1,
                            vertical: screenHeight * 0.012,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          shadowColor: Colors.transparent),
                      child: Text(
                        _currentIndex == _onboardingPages.length - 1 ? "signin".tr : "next".tr,
                        style: TextStyle(
                          fontSize: AppFontSize(context).descriptionLargeSize,
                          color: AppColor().lightCard,
                          fontFamily: AppFontStyle().fontMedium,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget containerOnBoarding({
  required BuildContext context,
  required String image,
  required String title,
  required String descritption,
}) {
  final double screenWidth = MediaQuery.of(context).size.width;
  final double screenHeight = MediaQuery.of(context).size.height;
  final bool isTablet = screenWidth >= 600;

  return Container(
    width: screenWidth,
    // color: Colors.red,
    padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        // Image
        Image.asset(
          image,
          width: isTablet ? screenWidth * 0.6 : screenWidth * 0.75,
          height: isTablet ? screenHeight * 0.4 : screenHeight * 0.35,
          fit: BoxFit.contain,
        ),
        // SizedBox(height: screenHeight * 0.05),
        // Title
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              SizedBox(
                width: screenWidth * 0.9,
                child: Text(
                  title.tr,
                  style: TextStyle(
                    fontSize: AppFontSize(context).titleSize,
                    color: AppTheme().textTheme,
                    fontFamily: AppFontStyle().fontMedium,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: screenHeight * 0.015),
              // Description
              SizedBox(
                width: screenWidth * 0.85,
                child: Text(
                  descritption.tr,
                  style: TextStyle(
                    fontSize: AppFontSize(context).descriptionLargeSize,
                    color: AppColor().secondaryText,
                    fontFamily: AppFontStyle().fontRegular,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
