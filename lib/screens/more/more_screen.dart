import 'dart:io';
import 'package:beltei_is_app/screens/more/about/about_us_screen.dart';
import 'package:beltei_is_app/screens/more/faqs_screen.dart';
import 'package:beltei_is_app/screens/more/how_to_use/how_to_use_screen.dart';
import 'package:beltei_is_app/screens/more/social_media_screen.dart';
import 'package:beltei_is_app/screens/more/terms_and_privacy_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/utils/change_language.dart';
import 'package:beltei_is_app/utils/dark_mode.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  final List<Map<String, dynamic>> _settingsItems = [
    {
      "group": "General Information",
      "items": [
        {
          'id': 1,
          'icon': CupertinoIcons.info_circle,
          'title': 'about',
          'route': AboutUsScreen(),
          'color': AppColor().successColor,
        },
        {
          'id': 2,
          'icon': CupertinoIcons.chat_bubble_2,
          'title': 'faqs',
          'route': FAQsScreen(),
          'color': AppColor().infoColor,
        },
        {
          'id': 3,
          'icon': CupertinoIcons.question_circle,
          'title': 'how_to_use',
          'route': HowToUseScreen(),
          'color': AppColor().dangerColor,
        },
        {
          'id': 4,
          'icon': CupertinoIcons.doc_text,
          'title': 'terms_and_conditions',
          'route': TermsAndPrivacyScreen(),
          'color': AppColor().warningColor,
        },
      ]
    },
    {
      "group": "Preferences & Settings",
      "items": [
        {
          'id': 5,
          'icon': Icons.translate_rounded,
          'title': 'change_language',
          'route': null,
          'color': const Color.fromARGB(255, 80, 193, 234),
        },
        {
          'id': 6,
          'icon': CupertinoIcons.bell,
          'title': 'notification',
          'route': null,
          'color': const Color.fromARGB(255, 235, 108, 80),
        },
        {
          'id': 7,
          'icon': Icons.light_mode_outlined,
          'title': 'dark_mode',
          'route': null,
          'color': const Color.fromARGB(255, 255, 153, 51),
        },
      ]
    },
    {
      "group": "About App",
      "items": [
        {
          'id': 8,
          'icon': CupertinoIcons.globe,
          'title': 'social_media',
          'route': SocialMediaScreen(),
          'color': AppColor().successColor,
        },
        {
          'id': 9,
          'icon': CupertinoIcons.share,
          'title': 'share_app',
          'route': null,
          'color': AppColor().successColor,
        },
        {
          'id': 10,
          'icon': CupertinoIcons.qrcode,
          'title': 'qr_code',
          'route': null,
          'color': AppColor().infoColor,
        },
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor().primaryColor,
        title: Text(
          'more'.tr,
          style: TextStyle(
            color: AppColor().lightCard,
            fontSize: AppFontSize(context).subTitleSize,
            fontFamily: AppFontStyle().fontBold,
          ),
        ),
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 2,
        elevation: 2,
      ),
      body: ListView(
        padding: EdgeInsets.all(context.isTablet ? 20 : 12),
        children: [
          ..._settingsItems.map((item) {
            return Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                margin: EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Theme.of(context).cardColor,
                ),
                child: Column(
                  children: [
                    ...item["items"].map((settingItem) {
                      final id = settingItem['id'] as int;
                      final icon = settingItem['icon'] as IconData;
                      final title = settingItem['title'] as String;
                      final Widget? routeName = settingItem['route'] as Widget?;

                      return _settingsItemCard(context, id, icon, title, routeName);
                    }),
                  ],
                ));
          }),
          SizedBox(height: 20),
          Column(
            children: [
              Text('version'.tr,
                  style: TextStyle(
                    fontSize: AppFontSize(context).smallSize,
                    color: AppTheme().textTheme,
                    fontFamily: AppFontStyle().fontRegular,
                  )),
              Text('copyright'.tr,
                  style: TextStyle(
                    fontSize: AppFontSize(context).smallSize,
                    color: AppTheme().textTheme,
                    fontFamily: AppFontStyle().fontRegular,
                  )),
            ],
          )
        ],
      ),
    );
  }

// SETTINGS ITEMS
  CupertinoButton _listTile(
    BuildContext context,
    int id,
    IconData icon,
    String title,
    Widget? routeName,
  ) {
    Color borderColor = [4, 7, 10].contains(id) ? Colors.transparent : Theme.of(context).highlightColor;
    String currentLang = Get.locale!.languageCode;

    return CupertinoButton(
      onPressed: id == 6 ? null : () => _onTapListItemSettings(context, id, icon, title, routeName),
      padding: EdgeInsets.zero,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          border: Border(
              bottom: BorderSide(
            color: borderColor,
            width: 1,
          )),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColor().secondaryColor, size: 26),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                title.tr,
                style: TextStyle(
                  fontFamily: (currentLang == 'km' && id == 10) ? AppFonts().fontEngRegular : AppFontStyle().fontRegular,
                  fontSize: AppFontSize(context).normalTextSize,
                  color: AppTheme().textTheme,
                ),
              ),
            ),
            if (id == 6)
              Switch.adaptive(
                onChanged: (darkValue) {},
                value: true,
              ),
            if (id != 6) Icon(Icons.chevron_right, size: 24, color: AppColor().secondaryText),
          ],
        ),
      ),
    );
  }

// RETURN WIDGET ITEM SETTINGS
  Widget _settingsItemCard(
    BuildContext context,
    int id,
    IconData icon,
    String title,
    Widget? routeName,
  ) {
    if (id == 5) {
      return ChangeLanguageView();
    } else if (id == 7) {
      return DarkModeView();
    } else {
      return _listTile(context, id, icon, title, routeName);
    }
  }

// RETURN ONTAP LIST ITEM SETTINGS
  Future<void> _onTapListItemSettings(
    BuildContext context,
    int id,
    IconData icon,
    String title,
    Widget? routeName,
  ) async {
    if (routeName != null) {
      Get.to(() => routeName, preventDuplicates: false);
    } else if (id == 9) {
      shareApp(context);
    } else if (id == 10) {
      showQrCodeDialog(context);
    } else {
      Get.to(() => routeName);
    }
  }

// Share App
  Future<void> shareApp(BuildContext context) async {
    final text = 'http://onelink.to/e32wg8';
    final box = context.findRenderObject() as RenderBox?;
    try {
      if (Platform.isIOS) {
        await Share.share(
          text,
          subject: "BELTEI IS APP",
          sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
        );
      } else {
        await Share.share(
          text,
          subject: "BELTEI IS APP",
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
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(context.isTablet ? 50 : 32),
                    color: AppColor().lightCard,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 55),
                      Text(
                        'BELTEI IS APP',
                        style: TextStyle(
                          fontSize: AppFontSize(context).descriptionLargeSize,
                          fontFamily: 'Poppins-Bold',
                          color: AppColor().primaryColor,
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
                  // width: 90,
                  // height: 90,
                  padding: EdgeInsets.all(context.isPhone ? 15 : 20),
                  decoration: BoxDecoration(border: Border.all(color: AppColor().lightCard, width: 3), borderRadius: BorderRadius.circular(100), color: Colors.white),
                  child: Image.asset(
                    'assets/icons/logo.png',
                    fit: BoxFit.contain,
                    height: context.isPhone ? 50 : 90,
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
