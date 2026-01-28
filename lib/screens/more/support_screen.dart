import 'package:beltei_is_app/controllers/more/about_us_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final AboutUsController aboutUsController = Get.put(AboutUsController());

  @override
  void initState() {
    aboutUsController.fetchAboutUs();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // final telegram = 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/82/Telegram_logo.svg/2048px-Telegram_logo.svg.png';
    final email = 'https://cdn-icons-png.freepik.com/256/888/888853.png';
    return Scaffold(
        appBar: customAppBar(title: 'support'.tr, context: context),
        body: Obx(() {
          final aboutUsData = aboutUsController.about.value.data;

          if (aboutUsController.isLoading.value) {
            return loadingWidget(context);
          }

          if (aboutUsController.errorMessage.isNotEmpty) {
            return noDataWidget(context);
          }

          if (aboutUsData == null) {
            return noDataWidget(context);
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                Text(
                  "how_can_we_help".tr,
                  style: TextStyle(
                    fontSize: AppFontSize(context).descriptionLargeSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppTheme().textTheme,
                  ),
                ),
                const SizedBox(height: 20),
                // SupportItem(
                //   icon: telegram,
                //   title: "telegram".tr,
                //   subtitle: "chat_with_support".tr,
                //   onTap: () => launchUrl(Uri.parse(aboutUsData.telegram ?? '')),
                // ),
                SupportItem(
                  icon: email,
                  title: "email".tr,
                  subtitle: "sent_us_your_issue".tr,
                  onTap: () {
                    final Uri emailLaunchUri = Uri(
                      scheme: 'mailto',
                      path: aboutUsData.email ?? '',
                    );
                    launchUrl(emailLaunchUri);
                  },
                ),
              ],
            ),
          );
        }));
  }
}

class SupportItem extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const SupportItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 8),
      color: AppTheme().cardTheme,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppTheme().borderTheme, width: 1),
      ),
      shadowColor: AppTheme().backgroundTheme,
      child: ListTile(
        splashColor: Colors.transparent,
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: context.isTablet ? 10 : 0),
        leading: customImageView(
          imageUrl: icon.toString(),
          width: context.isTablet ? 50 : 35,
          height: context.isTablet ? 50 : 35,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: AppFontSize(context).descriptionLargeSize,
            fontFamily: AppFontStyle().fontMedium,
            color: AppTheme().textTheme,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: AppFontSize(context).subNormalSize,
            fontFamily: AppFontStyle().fontRegular,
            color: AppColor().secondaryText,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
