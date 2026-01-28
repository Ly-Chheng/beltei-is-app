import 'package:beltei_is_app/controllers/more/how_to_use_controller.dart';
import 'package:beltei_is_app/screens/more/how_to_use/how_to_use_detail_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class HowToUseScreen extends StatefulWidget {
  const HowToUseScreen({super.key});

  @override
  State<HowToUseScreen> createState() => _HowToUseScreenState();
}

class _HowToUseScreenState extends State<HowToUseScreen> {
  final _howToUseController = Get.put(HowToUseController());
  @override
  void initState() {
    super.initState();
    _howToUseController.fetchHowToUse();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      //* APP BAR Section
      appBar: AppBar(
        //* title
        title: Text(
          'how_to_use'.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).titleSize,
            fontFamily: AppFontStyle().fontMedium,
            color: AppColor().lightCard,
          ),
        ),
        centerTitle: false,
        automaticallyImplyLeading: true,
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
        scrolledUnderElevation: 0,
        backgroundColor: AppColor().primaryColor,
      ),

      //* Body Section
      body: Obx(() {
        final data = _howToUseController.howToUse.value.data;
        final statusCode = _howToUseController.howToUse.value.code;
        return data == null
            ? statusCode == 404
                ? noDataWidget(context)
                : ListView(
                    children: List.generate(5, (index) {
                      return Container(
                        margin: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: AppTheme().cardTheme,
                          borderRadius: BorderRadius.circular(8.0),
                          border: Border.all(color: AppTheme().borderTheme, width: 1),
                        ),
                        child: Column(
                          children: [
                            Shimmer.fromColors(
                              baseColor: AppTheme().skeletonbaseColorTheme,
                              highlightColor: AppTheme().skeletonhighlightColorTheme,
                              enabled: true,
                              child: Container(
                                width: double.infinity,
                                height: 200,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: AppTheme().disableTheme,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16.0),
                            Shimmer.fromColors(
                              baseColor: AppTheme().skeletonbaseColorTheme,
                              highlightColor: AppTheme().skeletonhighlightColorTheme,
                              enabled: true,
                              child: Container(
                                width: double.infinity,
                                height: 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: AppTheme().disableTheme,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  )
            : ListView.builder(
                itemCount: data.length,
                padding: const EdgeInsets.all(16.0),
                itemBuilder: (context, index) {
                  final dataItem = data[index];
                  return GestureDetector(
                    onTap: () {
                      Get.to(
                        () => HowToUseDetailScreen(
                          videoUrl: dataItem.video ?? '',
                          description: dataItem.desc ?? '',
                          thumbnail: dataItem.thumbnail ?? '',
                          imageAlbums: dataItem.albums ?? [],
                        ),
                      );
                    },
                    child: Container(
                        padding: const EdgeInsets.all(16.0),
                        margin: const EdgeInsets.only(bottom: 16.0),
                        decoration: BoxDecoration(
                          color: AppTheme().cardTheme,
                          borderRadius: BorderRadius.circular(8.0),
                          border: Border.all(color: AppTheme().borderTheme, width: 1),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(5.0),
                              child: customImageView(
                                imageUrl: dataItem.thumbnail ?? '',
                                height: 200,
                              ),
                            ),
                            const SizedBox(height: 16.0),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    dataItem.title ?? '',
                                    style: TextStyle(
                                      fontSize: AppFontSize(context).normalTextSize,
                                      fontFamily: AppFontStyle().fontMedium,
                                      color: AppTheme().textTheme,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 10.0),
                                  child: Icon(Icons.chevron_right, color: AppTheme().textTheme),
                                ),
                              ],
                            ),
                          ],
                        )),
                  );
                },
              );
      }),
    );
  }
}
