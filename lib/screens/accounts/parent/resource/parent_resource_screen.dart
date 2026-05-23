import 'package:beltei_is_app/controllers/accounts/parent/resource/parent_resource_controller.dart';
import 'package:beltei_is_app/models/accounts/parent/resource/parent_resourse_model.dart';
import 'package:beltei_is_app/screens/accounts/parent/resource/parent_resource_detail_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ParentResourseScreen extends StatelessWidget {
  const ParentResourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final parentResourceCon = Get.put(ParentResourceController());
    return Scaffold(
        appBar: customAppBar(title: 'resource'.tr, context: context),
        body: Obx(() {
          final data = parentResourceCon.parentResource.value.data;
          final statusCode = parentResourceCon.parentResource.value.code;
          final isLoading = parentResourceCon.isLoading.value;

          if (isLoading && data == null) return loadingWidget(context);
          if (statusCode != 200 || data == null || data.isEmpty) return noDataWidget(context);

          // map data
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];
              return FeedCard(item: item);
            },
          );
        }));
  }
}

// RESOURCE CARD
class FeedCard extends StatelessWidget {
  final Data item;
  const FeedCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppTheme().cardTheme,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ParentResourceDetailScreen(item: item))),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  customImageView(
                    imageUrl: item.posterImage ?? '',
                    fit: BoxFit.cover,
                    height: 45,
                    width: 45,
                    radius: 100,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.poster ?? 'Unknown',
                        style: TextStyle(
                          fontSize: AppFontSize(context).normalTextSize,
                          fontFamily: AppFontStyle().fontMedium,
                          color: AppTheme().textTheme,
                        ),
                      ),
                      Text(item.date ?? 'No date available.',
                          style: TextStyle(
                            fontSize: AppFontSize(context).subNormalSize,
                            fontFamily: AppFontStyle().fontRegular,
                            color: AppColor().secondaryText,
                          )),
                    ],
                  )
                ],
              ),
              const SizedBox(height: 12),
              Text(
                item.title ?? 'Untitled',
                style: TextStyle(
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontMedium,
                  color: AppTheme().textTheme,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                item.description ?? 'No description available.',
                maxLines: 2,
                style: TextStyle(
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontRegular,
                  color: AppTheme().textTheme.withOpacity(0.7),
                ),
              ),
              const SizedBox(height: 10),
              customImageView(imageUrl: item.thumbnail ?? '', fit: BoxFit.cover, height: 200, width: double.infinity, radius: 0, borderRadius: 0),
            ],
          ),
        ),
      ),
    );
  }
}
