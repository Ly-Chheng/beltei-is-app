import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/controllers/my_learning/continue_learning_controller.dart';
import 'package:beltei_is_app/controllers/my_learning/menus_controller.dart';
import 'package:beltei_is_app/screens/auth/sign_in_screen.dart';
import 'package:beltei_is_app/screens/auth/sign_up_screen.dart';
import 'package:beltei_is_app/screens/elearning/lessons/lesson_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class MyLearningScreen extends StatefulWidget {
  const MyLearningScreen({super.key});

  @override
  State<MyLearningScreen> createState() => _MyLearningScreenState();
}

class _MyLearningScreenState extends State<MyLearningScreen> {
  // manage controller
  final _continueLearningController = Get.put(ContinueLearningController());
  final _myLearningController = Get.put(MyLearningMenusController());

  @override
  void initState() {
    super.initState();
    _myLearningController.handleFetchMenus();
    _continueLearningController.fetchContinueLearning(context);
  }

  // final List<Map<String, dynamic>> _menus = [
  //   {
  //     'icon': Icons.ondemand_video_rounded,
  //     'title': 'my_course'.tr,
  //     'routeName': MyCourseScreen(tabIndex: 0), my_course
  //   },
  //   {
  //     'icon': Icons.list_alt_rounded,
  //     'title': 'todo'.tr,
  //     'routeName': TodoListScreen(), todolist
  //   },
  //   {
  //     'icon': Icons.receipt,
  //     'title': 'purchased'.tr,
  //     'routeName': PurchasedScreen(), purchased
  //   },
  // ];

  final Map<String, IconData> _menusIcon = {
    'my_course': Icons.ondemand_video_rounded,
    'todo_list': Icons.list_alt_rounded,
    'purchased': Icons.receipt,
  };

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 1));
    _continueLearningController.fetchContinueLearning(context);
    _myLearningController.handleFetchMenus();
  }

  @override
  Widget build(BuildContext context) {
    bool isTablet = context.isTablet;
    final screenWidth = MediaQuery.of(context).size.width;
    final listPadding = isTablet ? 20.0 : 12.0;
    final spacing = 8.0; // Wrap spacing between cards
    double cardWidth = (screenWidth - 2 * listPadding - spacing) / 2;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // --------------------- APP BAR SECTION ---------------------
      appBar: AppBar(
        backgroundColor: AppColor().primaryColor,
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        centerTitle: false,
        title: Text(
          'my_learning'.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).titleSize,
            fontFamily: AppFontStyle().fontMedium,
            color: AppColor().lightCard,
          ),
        ),
        flexibleSpace: Opacity(
          opacity: 0.2,
          child: Image.asset(
            'assets/images/home/lines_curves.png',
            fit: BoxFit.fill,
            width: double.infinity,
            height: 300,
          ),
        ),
      ),

      // --------------------- BODY SECTION ---------------------
      body: Obx(() {
        final data = _continueLearningController.continueLearningList.value.data;
        final statusCode = _continueLearningController.continueLearningList.value.code;
        final isloading = _continueLearningController.isLoading.value;

        final menusData = _myLearningController.menusList.value.data;
        final menusStatusCode = _myLearningController.menusList.value.code;
        final menusIsLoading = _myLearningController.isLoading.value;
        final accessToken = GlobalConfig.accessToken;

        // if (isloading || menusIsLoading) {
        //   return loadingWidget(context);
        // }

        return accessToken == null
            ? Padding(
                padding: const EdgeInsets.all(30.0),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/icons/app_logo_dark.png',
                        width: isTablet ? 230 : 200,
                        height: isTablet ? 230 : 200,
                      ),
                      // Login prompt text
                      // SizedBox(height: 30),
                      // Text(
                      //   'signin'.tr,
                      //   style: TextStyle(
                      //     fontFamily: AppFontStyle().fontMedium,
                      //     fontSize: AppFontSize(context).titleSize,
                      //     color: AppTheme().textTheme,
                      //   ),
                      // ),
                      // SizedBox(height: 10),
                      // Text(
                      //   'login_first'.tr,
                      //   style: TextStyle(
                      //     fontFamily: AppFontStyle().fontRegular,
                      //     fontSize: AppFontSize(context).descriptionLargeSize,
                      //     color: AppColor().secondaryText,
                      //   ),
                      // ),
                      const SizedBox(height: 40.0),
                      // Sign in button
                      Column(
                        children: [
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () => Get.to(() => SignInScreen(fromMyLearning: true)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColor().primaryColor,
                                padding: EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  side: BorderSide(
                                    width: 1.5,
                                    color: AppColor().primaryColor,
                                  ),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                shadowColor: Colors.transparent,
                              ),
                              child: Text(
                                'signin'.tr,
                                style: TextStyle(
                                  fontSize: AppFontSize(context).descriptionLargeSize,
                                  fontFamily: AppFontStyle().fontMedium,
                                  color: AppColor().lightCard,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () => Get.to(() => SignUpScreen(fromSignIn: false)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                padding: EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  side: BorderSide(
                                    width: 1.5,
                                    color: AppColor().primaryColor,
                                  ),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                shadowColor: Colors.transparent,
                              ),
                              child: Text(
                                'signup'.tr,
                                style: TextStyle(
                                  fontSize: AppFontSize(context).descriptionLargeSize,
                                  fontFamily: AppFontStyle().fontMedium,
                                  color: AppColor().primaryColor,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            // if user is logged in
            : RefreshIndicator(
                onRefresh: _refresh,
                backgroundColor: AppColor().primaryColor,
                color: AppColor().lightCard,
                strokeWidth: 3,
                child: ListView(
                  padding: EdgeInsets.all(listPadding),
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10),

                        // Continue Learning
                        data == null
                            ? SizedBox()
                            : Text(
                                'continue_learning'.tr,
                                style: TextStyle(
                                  fontFamily: AppFontStyle().fontBold,
                                  fontSize: AppFontSize(context).subTitleSize,
                                  color: AppTheme().textTheme,
                                ),
                              ),
                        SizedBox(height: data == null && statusCode != 200 ? 0 : 18),

                        // Continue Learning
                        data == null
                            ? SizedBox()
                            : Container(
                                width: double.infinity,
                                padding: EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                                      offset: Offset(2, 2),
                                      blurRadius: 5,
                                    ),
                                  ],
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      AppColor().infoColor,
                                      AppColor().primaryColor,
                                    ],
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    //* Course Thumbnail
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        //* Button play on Thumbnail
                                        Stack(
                                          alignment: AlignmentDirectional.center,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(10),
                                                border: Border.all(
                                                  color: AppColor().lightBorder,
                                                ),
                                              ),
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(10),
                                                child: customImageView(
                                                  imageUrl: data.image ?? '',
                                                  width: 110,
                                                  height: 70,
                                                  fit: BoxFit.fill,
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              child: Container(
                                                width: 40,
                                                height: 40,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(100),
                                                  color: AppColor().darkCard.withOpacity(0.6),
                                                ),
                                                child: Icon(
                                                  Icons.play_arrow,
                                                  color: AppColor().lightCard,
                                                  size: 28,
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                        //* Course Info
                                        Expanded(
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  data.courseTitle ?? '',
                                                  style: TextStyle(
                                                    fontFamily: AppFontStyle().fontMedium,
                                                    fontSize: AppFontSize(context).normalTextSize,
                                                    color: AppColor().darkText,
                                                    // color: AppTheme().textTheme,
                                                  ),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                                SizedBox(height: 5),
                                                //* Course status
                                                Row(
                                                  children: [
                                                    Container(
                                                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                      margin: EdgeInsets.only(right: 10),
                                                      decoration: BoxDecoration(
                                                        color: data.isFree == 1 ? AppColor().secondaryColor.withOpacity(.8) : AppColor().successColor.withOpacity(0.8),
                                                        borderRadius: BorderRadius.circular(8),
                                                      ),
                                                      child: Text(
                                                        '${data.totalVideo} ${"video".tr}',
                                                        style: TextStyle(
                                                          color: AppColor().darkText,
                                                          // color: AppColor().secondaryText,
                                                          fontSize: AppFontSize(context).smallSize,
                                                          fontFamily: AppFontStyle().fontMedium,
                                                        ),
                                                      ),
                                                      //  data.isEnrolled == true
                                                      //     ? Text(
                                                      //         'enrolled'.tr,
                                                      //         style: TextStyle(
                                                      //           color: AppColor().lightCard,
                                                      //           fontSize: AppFontSize(context).smallSize,
                                                      //           fontFamily: AppFontStyle().fontMedium,
                                                      //         ),
                                                      //         maxLines: 1,
                                                      //         overflow: TextOverflow.ellipsis,
                                                      //       )
                                                      //     : data.isFree == 1
                                                      //         ? Text(
                                                      //             'free'.tr,
                                                      //             style: TextStyle(
                                                      //               color: AppColor().lightCard,
                                                      //               fontSize: AppFontSize(context).smallSize,
                                                      //               fontFamily: AppFontStyle().fontMedium,
                                                      //             ),
                                                      //             maxLines: 1,
                                                      //             overflow: TextOverflow.ellipsis,
                                                      //           )
                                                      //         : SizedBox(),
                                                    ),

                                                    // Text(
                                                    //   '${data.totalVideo} ${"video".tr}',
                                                    //   style: TextStyle(
                                                    //     color: AppColor().darkText,
                                                    //     // color: AppColor().secondaryText,
                                                    //     fontSize: AppFontSize(context).smallSize,
                                                    //     fontFamily: AppFontStyle().fontMedium,
                                                    //   ),
                                                    // ),
                                                  ],
                                                ),
                                                SizedBox(height: 10),
                                                //* Progress Bar Section
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: LinearPercentIndicator(
                                                        lineHeight: 6.0,
                                                        percent: double.parse(data.progress.toString()) / 100,
                                                        backgroundColor: AppColor().lightCard.withOpacity(0.3),
                                                        padding: EdgeInsets.zero,
                                                        progressColor: AppColor().lightActive,
                                                        barRadius: Radius.circular(10),
                                                      ),
                                                    ),
                                                    SizedBox(width: 10),
                                                    Text(
                                                      '${data.watchedVideo} / ${data.totalVideo}'.tr,
                                                      style: TextStyle(
                                                        color: AppColor().darkText,
                                                        fontSize: AppFontSize(context).smallSize,
                                                        fontFamily: AppFontStyle().fontMedium,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    //* Button Continue
                                    SizedBox(
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          Get.to(() => LessonScreen(
                                                    courseTitle: data.courseTitle ?? '',
                                                    courseId: data.courseId ?? 1,
                                                    enrolled: data.isEnrolled ?? false,
                                                    isFavorite: true,
                                                  ))!
                                              .then((_) {
                                            _continueLearningController.fetchContinueLearning(context);
                                          });
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColor().lightCard,
                                          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 10),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                          shadowColor: Colors.transparent,
                                        ),
                                        child: Text(
                                          "continue_learning".tr,
                                          style: TextStyle(
                                            fontSize: context.isTablet ? 16 : 14,
                                            color: AppColor().primaryColor,
                                            fontFamily: AppFontStyle().fontMedium,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                        //* My Menu Section
                        SizedBox(height: data == null && statusCode != 200 ? 0 : 18),

                        menusData == null
                            ? SizedBox()
                            : Text(
                                'my_menu'.tr,
                                style: TextStyle(
                                  fontFamily: AppFontStyle().fontBold,
                                  fontSize: AppFontSize(context).subTitleSize,
                                  color: AppTheme().textTheme,
                                ),
                              ),
                        SizedBox(height: 18),

                        //* Menu List Section
                        menusData == null
                            ? SizedBox()
                            : Wrap(
                                spacing: spacing, // space between cards horizontally
                                runSpacing: spacing, // space between rows
                                alignment: WrapAlignment.start,
                                children: [
                                  ...menusData.map((menus) {
                                    final iconMenu = _menusIcon[menus.icon] ?? Icons.help_outline;
                                    return GestureDetector(
                                      onTap: () {
                                        Get.toNamed("/${menus.routeName}");
                                      },
                                      child: Container(
                                        width: cardWidth, // 2 cards per row
                                        padding: const EdgeInsets.symmetric(vertical: 20),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(16),
                                          color: Get.isDarkMode ? const Color(0xFF0067F8).withOpacity(0.1) : const Color(0xFF0067F8).withOpacity(0.05),
                                        ),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.all(16),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(100),
                                                color: const Color(0xFF0067F8).withOpacity(0.08),
                                              ),
                                              child: Icon(
                                                iconMenu,
                                                size: 28,
                                                color: const Color(0xFF0067F8),
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Text(
                                              menus.title.toString().tr,
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontFamily: AppFontStyle().fontMedium,
                                                fontSize: AppFontSize(context).subNormalSize,
                                                color: AppTheme().textTheme,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  })
                                ],
                              ),
                      ],
                    ),
                    if (statusCode != 200 && menusStatusCode != 200 && !isloading && !menusIsLoading) noDataWidget(context),
                    SizedBox(height: 18),
                  ],
                ),
              );
      }),
    );
  }
}

// Shimmer load for continue learning
Widget shimmerContinueLearning(BuildContext context) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: AppTheme().cardTheme,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: AppTheme().borderTheme.withOpacity(.7),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
          offset: Offset(2, 2),
          blurRadius: 5,
        ),
      ],
    ),
    child: Column(
      children: [
        // Course Info
        Row(
          children: [
            // Thumbnail
            Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: shimmerLoadingWidget(width: 110, height: 70, color: AppTheme().borderTheme),
                ),
              ],
            ),
            SizedBox(width: 12),

            //* Course Title
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // title
                  shimmerLoadingWidget(width: double.infinity, height: 16, color: AppTheme().borderTheme),
                  const SizedBox(height: 8),

                  // start date
                  Row(
                    children: [
                      shimmerLoadingWidget(width: 80, height: 14, color: AppTheme().borderTheme),
                      SizedBox(width: 10),
                      shimmerLoadingWidget(width: 80, height: 14, color: AppTheme().borderTheme),
                    ],
                  ),
                  const SizedBox(height: 8),
                  shimmerLoadingWidget(width: double.infinity, height: 10, color: AppTheme().borderTheme),
                  const SizedBox(height: 5),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        shimmerLoadingWidget(width: double.infinity, height: 42, color: AppTheme().borderTheme),
      ],
    ),
  );
}
