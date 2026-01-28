import 'dart:io';

import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/controllers/auth/get_profile_controller.dart';
import 'package:beltei_is_app/screens/auth/sign_in_screen.dart';
import 'package:beltei_is_app/screens/more/about_us_screen.dart';
import 'package:beltei_is_app/screens/more/change_password_screen.dart';
import 'package:beltei_is_app/screens/more/faqs_screen.dart';
import 'package:beltei_is_app/screens/more/feedback_screen.dart';
import 'package:beltei_is_app/screens/more/how_to_use/how_to_use_screen.dart';
import 'package:beltei_is_app/screens/more/support_screen.dart';
import 'package:beltei_is_app/screens/more/terms_and_privacy_screen.dart';
import 'package:beltei_is_app/screens/more/update_profile_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/utils/change_language.dart';
import 'package:beltei_is_app/utils/dark_mode.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/fullscreen_image_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart' hide Data;
import 'package:share_plus/share_plus.dart';
import 'package:shimmer/shimmer.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({
    super.key,
  });

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  final RxBool _showTitle = false.obs;
  final bool _pinned = true;
  final bool _snap = false;
  final bool _floating = true;
  final isGoogleLogin = GetStorage().read("isGoogleLogin");

  late ScrollController _scrollController;
  final _getProfileController = Get.put(GetProfileController());

  @override
  void initState() {
    FirebaseAuth.instance.currentUser?.reload();
    _getProfileController.getUserProfile();
    // isGoogleLogin
    _scrollController = ScrollController();
    _scrollController.addListener(() {
      final double expandedHeight = 80.0;
      _showTitle.value = _scrollController.offset >= expandedHeight;
    });
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  final List<Map<String, dynamic>> _settingsItems = [
    {
      "group": "Profile",
      "items": [
        {
          'id': 1,
          'icon': Icons.person_3_rounded,
          'title': 'edit_profile',
          'route': UpdateProfileScreen(),
          'color': AppColor().primaryColor,
        },
      ]
    },
    {
      "group": "General Information",
      "items": [
        {
          'id': 2,
          'icon': Icons.info_rounded,
          'title': 'about',
          'route': AboutUsScreen(),
          'color': AppColor().successColor,
        },
        {
          'id': 3,
          'icon': Icons.chat_bubble_rounded,
          'title': 'faqs',
          'route': FAQsScreen(),
          'color': AppColor().infoColor,
        },
        {
          'id': 4,
          'icon': Icons.help_rounded,
          'title': 'how_to_use',
          'route': HowToUseScreen(),
          'color': AppColor().dangerColor,
        },
        {
          'id': 5,
          'icon': Icons.description_rounded,
          'title': 'terms_and_conditions',
          'route': TermsAndPrivacyScreen(type: 'terms'),
          'color': AppColor().warningColor,
        },
        {
          'id': 6,
          'icon': Icons.shield_rounded,
          'title': 'privacy_and_policy',
          'route': TermsAndPrivacyScreen(type: 'privacy'),
          'color': const Color.fromARGB(255, 21, 168, 63),
        },
        {
          'id': 7,
          'icon': Icons.headset_mic_rounded,
          'title': 'support',
          'route': SupportScreen(),
          'color': const Color.fromARGB(255, 43, 193, 204),
        },
        {
          'id': 8,
          'icon': Icons.feedback,
          'title': 'feedback',
          'route': FeedbackScreen(),
          'color': const Color.fromARGB(255, 128, 99, 225),
        },
      ]
    },
    {
      "group": "Preferences & Settings",
      "items": [
        {
          'id': 9,
          'icon': Icons.lock,
          'title': 'change_password',
          'route': ChangePasswordScreen(),
          'color': const Color.fromARGB(255, 65, 214, 152),
        },
        {
          'id': 10,
          'icon': Icons.translate_rounded,
          'title': 'change_language',
          'route': null,
          'color': const Color.fromARGB(255, 80, 193, 234),
        },
        {
          'id': 11,
          'icon': Icons.notifications_rounded,
          'title': 'notification',
          'route': null,
          'color': const Color.fromARGB(255, 235, 108, 80),
        },
        {
          'id': 12,
          'icon': Icons.brightness_4_rounded,
          'title': 'dark_mode',
          'route': null,
          'color': const Color.fromARGB(255, 255, 153, 51),
        },
        {
          'id': 13,
          'icon': Icons.delete,
          'title': 'delete_account',
          'route': null,
          'color': const Color.fromARGB(255, 43, 193, 204),
        },
      ]
    },
    {
      "group": "About App",
      "items": [
        {
          'id': 14,
          'icon': Icons.share,
          'title': 'share_app',
          'route': null,
          'color': AppColor().successColor,
        },
        {
          'id': 15,
          'icon': Icons.qr_code_rounded,
          'title': 'qr_code',
          'route': null,
          'color': AppColor().infoColor,
        },
        // {
        //   'id': 17,
        //   'icon': Icons.devices_outlined,
        //   'title': 'our_app',
        //   'route': null,
        //   'color': const Color.fromARGB(255, 43, 193, 204),
        // },
      ]
    },
    {
      "group": "Logout",
      "items": [
        {
          'id': 16,
          'icon': Icons.logout,
          'title': 'logout',
          'route': null,
          'color': AppColor().dangerColor,
        },
      ]
    },
  ];

  // HANDLE LOGOUT FUNCTION
  Future<void> handleLogout() async {
    Get.dialog(
      Center(
        child: Container(
          padding: EdgeInsets.all(25),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: AppTheme().cardTheme,
          ),
          width: 80,
          height: 80,
          child: CircularProgressIndicator(
            strokeWidth: 5,
            strokeCap: StrokeCap.round,
            color: AppColor().primaryColor,
          ),
        ),
      ),
      barrierDismissible: false,
    );

    // Remove token and wait a bit
    await Future.delayed(const Duration(seconds: 2));
    await GlobalConfig.clearTokens();

    await FirebaseAuth.instance.signOut();
    // Close loading and navigate
    Get.back(); // Closes the dialog
    Get.offAll(() => SignInScreen(fromMyLearning: false));
  }

  // HANDLE LOGOUT FUNCTION
  Future<void> handleDelete() async {
    Get.dialog(
      Center(
        child: Container(
          padding: EdgeInsets.all(25),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: AppTheme().cardTheme,
          ),
          width: 80,
          height: 80,
          child: CircularProgressIndicator(
            strokeWidth: 5,
            strokeCap: StrokeCap.round,
            color: AppColor().primaryColor,
          ),
        ),
      ),
      barrierDismissible: false,
    );

    await _getProfileController.deleteAccount();
  }

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 2));
    _getProfileController.getUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        //* Body Section
        body: RefreshIndicator(
          onRefresh: _refresh,
          backgroundColor: AppColor().primaryColor,
          color: AppColor().lightCard,
          strokeWidth: 3,
          child: CustomScrollView(
            controller: _scrollController,
            slivers: <Widget>[
              //* App Bar Section
              SliverAppBar(
                automaticallyImplyLeading: false,
                shadowColor: Colors.transparent,
                pinned: _pinned,
                snap: _snap,
                centerTitle: true,
                floating: _floating,
                expandedHeight: 160.0,
                scrolledUnderElevation: 0,
                flexibleSpace: FlexibleSpaceBar(background: sliverAppBarCustom(context)),
                title: Obx(() {
                  return AnimatedOpacity(
                    opacity: _showTitle.value ? 1.0 : 0.0,
                    duration: Duration(milliseconds: 10),
                    curve: Curves.easeInOut,
                    child: _showTitle.value
                        ? Obx(() {
                            final userProfile = _getProfileController.getProfile.value.data;
                            final accessToken = GlobalConfig.accessToken;

                            return accessToken == null
                                ? Text(
                                    'guest'.tr,
                                    style: TextStyle(
                                      fontFamily: AppFontStyle().fontBold,
                                      fontSize: AppFontSize(context).descriptionLargeSize,
                                      color: AppColor().lightCard,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  )
                                : userProfile != null
                                    ? Text(
                                        userProfile.studentName ?? '',
                                        style: TextStyle(
                                          fontFamily: AppFontStyle().fontBold,
                                          fontSize: AppFontSize(context).descriptionLargeSize,
                                          color: AppColor().lightCard,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      )
                                    : SizedBox();
                          })
                        : null,
                  );
                }),
                backgroundColor: AppColor().primaryColor,
              ),

              //* Setting List Section
              SliverList(
                delegate: SliverChildBuilderDelegate((BuildContext context, int index) {
                  final item = _settingsItems[index];
                  final accessToken = GlobalConfig.accessToken;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),
                      if (accessToken != null && item['group'] == 'delete_account') SizedBox(height: 10),
                      ...item["items"].asMap().entries.map((entry) {
                        final int index = entry.key;
                        final Map<String, dynamic> item = entry.value;
                        final int id = item['id'];
                        final IconData icon = item['icon'] as IconData;
                        final String title = item['title'] as String;
                        final Color color = item['color'] as Color;
                        Widget? route = item['route'] is Widget ? item['route'] as Widget : null;

                        return Builder(builder: (context) {
                          return GestureDetector(
                              onTap: () => _onTapListItemSettings(
                                    context,
                                    index,
                                    id,
                                    icon,
                                    title,
                                    color,
                                    accessToken,
                                    route,
                                    handleDelete,
                                    handleLogout,
                                  ),
                              child: Container(
                                width: double.infinity,
                                margin: EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Theme.of(context).cardColor,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                                      offset: Offset(2, 2),
                                      blurRadius: 5,
                                    ),
                                  ],
                                ),
                                child: _settingsItemCard(context, index, id, icon, title, color, accessToken, handleDelete),
                              ));
                        });
                      }),
                    ],
                  );
                }, childCount: _settingsItems.length),
              ),

              // * App version
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    children: [
                      Text(
                        'version'.tr,
                        style: TextStyle(
                          fontFamily: AppFontStyle().fontMedium,
                          fontSize: AppFontSize(context).normalTextSize,
                          color: AppTheme().textTheme,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'copyright'.tr,
                        style: TextStyle(
                          fontFamily: AppFontStyle().fontRegular,
                          fontSize: AppFontSize(context).smallSize,
                          color: AppTheme().textTheme,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}

Widget sliverAppBarCustom(BuildContext context) {
  final getProfileController = Get.find<GetProfileController>();

  return Container(
    margin: EdgeInsets.only(top: 50),
    color: AppColor().primaryColor,
    child: Stack(
      children: [
        Opacity(
          opacity: 0.2,
          child: Image.asset(
            'assets/images/home/lines_curves.png',
            fit: BoxFit.fill,
            width: double.infinity,
            height: 300,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 25, vertical: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  //* User Profile Image
                  Obx(() {
                    final userProfile = getProfileController.getProfile.value.data;
                    final accessToken = GlobalConfig.accessToken;
                    // print(accessToken);
                    return Expanded(
                      child: Row(
                        children: [
                          accessToken == null
                              // if user not yet login
                              ? GestureDetector(
                                  // if user not yet login
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => FullScreenImage(imageUrl: 'assets/images/others/user_profile.jpg', typeImage: 'asset'),
                                      ),
                                    );
                                  },
                                  child: Image.asset(
                                    'assets/images/others/user_profile.jpg',
                                    fit: BoxFit.cover,
                                    width: 70,
                                    height: 70,
                                    errorBuilder: (context, error, stackTrace) => Shimmer.fromColors(
                                      baseColor: Color(0xFFF0F2F6).withOpacity(.4),
                                      highlightColor: Color.fromARGB(255, 233, 235, 237).withOpacity(.5),
                                      enabled: true,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(100),
                                        child: Container(
                                          width: 70,
                                          height: 70,
                                          color: AppTheme().disableTheme,
                                          child: Icon(Icons.info),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              // if already loading
                              : accessToken.isNotEmpty
                                  ? GestureDetector(
                                      onTap: () {
                                        // View profile
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => FullScreenImage(
                                              imageUrl: userProfile?.profile ?? '',
                                              typeImage: 'network',
                                            ),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        width: 75,
                                        height: 75,
                                        clipBehavior: Clip.antiAlias,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(100),
                                          color: AppTheme().disableTheme,
                                          border: Border.all(
                                            color: AppColor().lightBorder.withOpacity(.1),
                                            width: 3,
                                            strokeAlign: BorderSide.strokeAlignOutside,
                                          ),
                                        ),
                                        child: customImageView(
                                          imageUrl: userProfile?.profile ?? '',
                                          width: 75,
                                          height: 75,
                                          isProfile: true,
                                        ),
                                      ),
                                    )
                                  : Shimmer.fromColors(
                                      baseColor: Color(0xFFF0F2F6).withOpacity(.4),
                                      highlightColor: Color.fromARGB(255, 233, 235, 237).withOpacity(.5),
                                      enabled: true,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Container(
                                          width: 70,
                                          height: 70,
                                          color: AppTheme().disableTheme,
                                        ),
                                      ),
                                    ),
                          SizedBox(width: 15),
                          //* User Name & Welcome Text
                          Flexible(
                            child: accessToken == null
                                ? Column(
                                    // if user not yet login
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'welcome'.tr,
                                        style: TextStyle(
                                          fontFamily: AppFontStyle().fontRegular,
                                          fontSize: AppFontSize(context).subNormalSize,
                                          color: AppColor().lightCard.withOpacity(0.7),
                                        ),
                                      ),
                                      SizedBox(height: 3),
                                      Text(
                                        'guest'.tr,
                                        style: TextStyle(
                                          fontFamily: AppFontStyle().fontBold,
                                          fontSize: AppFontSize(context).subTitleSize,
                                          color: AppColor().lightCard,
                                        ),
                                      ),
                                    ],
                                  )
                                : userProfile != null
                                    ? Column(
                                        // if user already login
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            userProfile.studentName ?? '',
                                            style: TextStyle(
                                              fontFamily: AppFontStyle().fontBold,
                                              fontSize: AppFontSize(context).subTitleSize,
                                              color: AppColor().lightCard,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                          ),
                                          SizedBox(height: 3),
                                          Text(
                                            userProfile.email ?? userProfile.phoneNumber ?? '',
                                            style: TextStyle(
                                              fontFamily: AppFontStyle().fontRegular,
                                              fontSize: AppFontSize(context).subNormalSize,
                                              color: AppColor().lightCard.withOpacity(0.7),
                                            ),
                                          ),
                                        ],
                                      )
                                    // if user not yet login
                                    : Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Shimmer.fromColors(
                                            baseColor: Color(0xFFF0F2F6).withOpacity(.4),
                                            highlightColor: Color.fromARGB(255, 233, 235, 237).withOpacity(.5),
                                            enabled: true,
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(10),
                                              child: Container(
                                                width: 130,
                                                height: 14,
                                                color: AppTheme().disableTheme,
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 12),
                                          Shimmer.fromColors(
                                            baseColor: Color(0xFFF0F2F6).withOpacity(.4),
                                            highlightColor: Color.fromARGB(255, 233, 235, 237).withOpacity(.5),
                                            enabled: true,
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(10),
                                              child: Container(
                                                width: 170,
                                                height: 8,
                                                color: AppTheme().disableTheme,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                          ),
                        ],
                      ),
                    );
                  })
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// SETTINGS ITEMS
ListTile _listTile(
  BuildContext context,
  int index,
  int id,
  IconData icon,
  String title,
  Color cardColors,
) {
  final isTablet = context.isTablet;
  return ListTile(
    contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: isTablet ? 3 : 0),
    leading: Container(
      width: isTablet ? 45 : 40,
      height: isTablet ? 45 : 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: cardColors.withOpacity(0.5),
      ),
      child: Icon(icon, color: AppColor().lightCard),
    ),
    title: Text(
      title.tr,
      style: TextStyle(
        fontFamily: AppFontStyle().fontRegular,
        fontSize: AppFontSize(context).normalTextSize,
        color: id == 16 ? AppColor().dangerColor : AppTheme().textTheme,
      ),
    ),
    trailing: id == 11
        ? Switch.adaptive(
            onChanged: (darkValue) {},
            value: true,
          )
        : Icon(Icons.chevron_right, size: 24, color: AppColor().secondaryText),
  );
}

// RETURN WIDGET ITEM SETTINGS
Widget _settingsItemCard(
  BuildContext context,
  int index,
  int id,
  IconData icon,
  String title,
  Color cardColors,
  String? accessToken,
  Future<void> Function()? handleDelete,
) {
  if ([1, 9, 13, 16].contains(id)) {
    return accessToken == null ? SizedBox() : _listTile(context, index, id, icon, title, cardColors);
  } else if (id == 10) {
    return ChangeLanguageView();
  } else if (id == 12) {
    return DarkModeView();
  } else {
    return _listTile(context, index, id, icon, title, cardColors);
  }
}

// RETURN ONTAP LIST ITEM SETTINGS
Future<void> _onTapListItemSettings(
  BuildContext context,
  int index,
  int id,
  IconData icon,
  String title,
  Color cardColors,
  String? accessToken,
  Widget? routeName,
  Future<void> Function()? handleDelete,
  Future<void> Function()? handleLogout,
) async {
  if (![10, 11, 12, 13, 16].contains(id) && routeName != null) {
    Get.to(() => routeName, preventDuplicates: false);
  } else if (id == 13) {
    handleDeleteFunction(context, handleDelete);
  } else if (id == 16) {
    handleLogoutFunction(context, handleLogout);
  } else if (id == 14) {
    shareApp(context);
  } else if (id == 15) {
    showQrCodeDialog(context);
  } else if (accessToken != null) {
    Get.to(() => routeName);
  }
}

// Delete Account
Widget deleteAccountButton(
  BuildContext context,
  Future<void> Function()? handleDelete,
) {
  return GestureDetector(
    onTap: () => handleDeleteFunction(context, handleDelete),
    child: Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColor().dangerColor.withOpacity(.5), width: 1),
        color: AppColor().dangerColor.withOpacity(.05),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.delete, color: AppColor().dangerColor),
          SizedBox(width: 10),
          Text(
            'delete_account'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).normalTextSize,
              fontFamily: AppFontStyle().fontRegular,
              color: AppColor().dangerColor,
            ),
          ),
        ],
      ),
    ),
  );
}

// Delete Function
Future<void> handleDeleteFunction(
  BuildContext context,
  Future<void> Function()? handleDelete,
) async {
  final TextEditingController confirmController = TextEditingController();
  final ValueNotifier<bool> canDelete = ValueNotifier(false);

  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24))),
        insetPadding: EdgeInsets.all(0),
        backgroundColor: AppTheme().cardTheme,
        title: Text(
          'delete_account'.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).subTitleSize,
            color: AppColor().dangerColor,
            fontFamily: AppFontStyle().fontBold,
          ),
          textAlign: TextAlign.left,
        ),
        content: SizedBox(
          width: MediaQuery.of(context).size.width * (context.isTablet ? .5 : .7),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'delete_acc_alert'.tr,
                style: TextStyle(
                  fontSize: AppFontSize(context).normalTextSize,
                  color: AppColor().secondaryText,
                  fontFamily: AppFontStyle().fontRegular,
                ),
                textAlign: TextAlign.left,
              ),

              SizedBox(height: 15),

              // TextField
              TextField(
                controller: confirmController,
                onChanged: (value) {
                  canDelete.value = value.trim().toLowerCase() == "delete";
                },
                cursorColor: AppColor().primaryColor,
                decoration: InputDecoration(
                  hintText: "type_delete".tr,
                  hintStyle: TextStyle(color: AppColor().secondaryText, fontFamily: AppFontStyle().fontRegular, fontSize: AppFontSize(context).normalTextSize, fontStyle: FontStyle.italic),
                  // filled: true,
                  // fillColor: AppTheme().skeletonbaseColorTheme.withOpacity(.8),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme().skeletonhighlightColorTheme, width: 1)),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme().skeletonhighlightColorTheme, width: 1)),
                ),
                style: TextStyle(
                  color: AppTheme().textTheme,
                  fontFamily: AppFontStyle().fontRegular,
                  fontSize: AppFontSize(context).normalTextSize,
                ),
              ),
            ],
          ),
        ),
        actions: [
          Row(
            children: [
              // Cancel Button
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme().disableTheme.withOpacity(.7),
                    padding: EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    shadowColor: Colors.transparent,
                  ),
                  child: Text(
                    "cancel".tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      color: Get.isDarkMode ? AppColor().lightCard : AppColor().secondaryText,
                      fontFamily: AppFontStyle().fontRegular,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 5),
              // Delete Button with Confirm Text Requirement
              ValueListenableBuilder<bool>(
                valueListenable: canDelete,
                builder: (context, allowed, _) {
                  return Expanded(
                    child: ElevatedButton(
                      onPressed: allowed
                          ? () async {
                              if (handleDelete != null) await handleDelete();
                              Navigator.pop(context);
                            }
                          : () {}, // Disabled when not typed "delete"
                      style: ElevatedButton.styleFrom(
                        backgroundColor: allowed ? AppColor().dangerColor.withOpacity(0.1) : AppColor().dangerColor.withOpacity(0.05),
                        padding: EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        shadowColor: Colors.transparent,
                      ),
                      child: Text(
                        "delete".tr,
                        style: TextStyle(
                          fontSize: AppFontSize(context).normalTextSize,
                          color: allowed ? AppColor().dangerColor : AppColor().dangerColor.withOpacity(.5),
                          fontFamily: AppFontStyle().fontRegular,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      );
    },
  );
}

// DIALOG FOR LOGOUT ACCOUNT
Future<void> handleLogoutFunction(
  BuildContext context,
  Future<void> Function()? handleLogout,
) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24))),
        insetPadding: EdgeInsets.all(0),
        backgroundColor: AppTheme().cardTheme,
        icon: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColor().secondaryText.withOpacity(.2),
                borderRadius: BorderRadius.circular(100),
              ),
              width: 60,
              height: 60,
              child: Icon(
                Icons.logout_outlined,
                size: 24,
              ),
            ),
          ],
        ),
        title: Text(
          'logout'.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).subTitleSize,
            color: AppTheme().textTheme,
            fontFamily: AppFontStyle().fontRegular,
          ),
          textAlign: TextAlign.center,
        ),
        content: SizedBox(
          width: MediaQuery.of(context).size.width * (context.isTablet ? .5 : .7),
          child: Text(
            'logout_msg'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).normalTextSize,
              color: AppColor().secondaryText,
              fontFamily: AppFontStyle().fontRegular,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    //todo
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme().disableTheme,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    shadowColor: Colors.transparent,
                  ),
                  child: Text(
                    "cancel".tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      color: Get.isDarkMode ? AppColor().lightCard : AppColor().secondaryText,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    if (handleLogout != null) await handleLogout();
                    // Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor().dangerColor.withOpacity(0.9),
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    shadowColor: Colors.transparent,
                  ),
                  child: Text(
                    "logout".tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppColor().lightCard,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // SizedBox(height: 3),
        ],
      );
    },
  );
}

// Share App
Future<void> shareApp(BuildContext context) async {
  final text = 'https://onelink.to/bu777v';
  final box = context.findRenderObject() as RenderBox?;
  try {
    if (Platform.isIOS) {
      await Share.share(
        text,
        subject: "BELTEI E-Learning Cambodia",
        sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
      );
    } else {
      await Share.share(
        text,
        subject: "BELTEI E-Learning Cambodia",
        sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
      );
    }
  } catch (e) {
    debugPrint("Error sharing text: $e");
  }
}

// Show QR Code Dialog
void showQrCodeDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      final screenWidth = MediaQuery.of(context).size.width;
      return Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(context.isTablet ? 50 : 32)),
        insetPadding: EdgeInsets.symmetric(
          horizontal: screenWidth * (context.isPhone ? 0.1 : (context.isLandscape ? 0.30 : 0.25)),
          vertical: 24,
        ),
        child: Stack(
          alignment: AlignmentGeometry.center,
          clipBehavior: Clip.none,
          children: [
            Container(
                // width: MediaQuery.of(context).size.width / (context.isPhone ? 1 : 1),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(context.isTablet ? 50 : 32),
                  color: AppColor().lightCard,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 65),
                    Text(
                      'BELTEI E-Learning Cambodia',
                      style: TextStyle(
                        fontSize: AppFontSize(context).normalTextSize,
                        fontFamily: 'Poppins-Bold',
                        color: AppColor().darkCard,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 20, bottom: 20, left: 50, right: 50),
                      padding: EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColor().lightDisableColor, width: 1),
                      ),
                      child: Image.asset(
                        'assets/images/others/app_qr_code.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                    Text(
                      'scan_to_download'.tr,
                      style: TextStyle(
                        fontSize: AppFontSize(context).subNormalSize,
                        fontFamily: AppFontStyle().fontRegular,
                        color: AppColor().secondaryText,
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                )),
            Positioned(
              top: context.isPhone ? -35 : -48,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColor().lightCard, width: 3),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Image.asset(
                  'assets/icons/logo_app.png',
                  fit: BoxFit.contain,
                  width: context.isPhone ? 70 : 90,
                ),
              ),
            )
          ],
        ),
      );
    },
  );
}
