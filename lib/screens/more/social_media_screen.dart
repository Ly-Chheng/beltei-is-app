import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../controllers/more/social_media_controller.dart';

class SocialMediaScreen extends StatelessWidget {
  SocialMediaScreen({super.key});

  final SocialMediaController controller = Get.put(SocialMediaController());

  @override
  Widget build(BuildContext context) {
    Get.find<SocialMediaController>().fetchSocialMedia();

    return Scaffold(
      appBar: customAppBar(title: 'social_media'.tr, context: context),
      body: Obx(() {
        final data = controller.socialMedia.value.data;
        final statusCode = controller.socialMedia.value.code;

        if (controller.isLoading.value && data == null) {
          return loadingWidget(context);
        }

        if (statusCode == 404 || data == null || data.isEmpty) {
          return noDataWidget(context);
        }

        return RefreshIndicator(
          onRefresh: () => Get.find<SocialMediaController>().fetchSocialMedia(forceRefresh: true),
          backgroundColor: AppColor().primaryColor,
          color: AppColor().lightCard,
          strokeWidth: 3,
          child: ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];
          
              return _SocialMediaCard(
                title: item.title ?? '',
                iconUrl: item.icon ?? '',
                link: item.link ?? '',
              );
            },
          ),
        );
      }),
    );
  }
}

class _SocialMediaCard extends StatelessWidget {
  final String title;
  final String iconUrl;
  final String link;

  const _SocialMediaCard({
    required this.title,
    required this.iconUrl,
    required this.link,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      borderRadius: BorderRadius.circular(14),
      padding: EdgeInsets.zero,
      onPressed: () async {
        final uri = Uri.parse(link);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          color: AppTheme().cardTheme,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme().activeTheme.withOpacity(0.8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.network(
                iconUrl,
                errorBuilder: (_, __, ___) => const Icon(Icons.broken_image_sharp),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFonts().fontEngRegular,
                  color: AppTheme().textTheme,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColor().secondaryText.withOpacity(.5),
            ),
          ],
        ),
      ),
    );
  }
}
