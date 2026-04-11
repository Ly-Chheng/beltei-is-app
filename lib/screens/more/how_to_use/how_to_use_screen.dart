import 'package:beltei_is_app/controllers/more/how_to_use_controller.dart';
import 'package:beltei_is_app/screens/more/how_to_use/how_to_use_detail_screen.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HowToUseScreen extends StatefulWidget {
  const HowToUseScreen({super.key});

  @override
  State<HowToUseScreen> createState() => _HowToUseScreenState();
}

class _HowToUseScreenState extends State<HowToUseScreen> {
  final _howToUseController = Get.put(HowToUseController());
  @override
  void initState() {
    Get.find<HowToUseController>().fetchHowToUse();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      //* APP BAR Section
      appBar: customAppBar(title: 'how_to_use'.tr, context: context),

      //* Body Section
      body: Obx(() {
        final data = _howToUseController.howToUse.value.data;
        final statusCode = _howToUseController.howToUse.value.code;

        if (_howToUseController.isLoading.value && data == null) return loadingWidget(context);
        if (statusCode == 404 || data == null || data.isEmpty) return noDataWidget(context);

        return ListView.builder(
          itemCount: data.length,
          padding: const EdgeInsets.all(10.0),
          itemBuilder: (context, index) {
            final dataItem = data[index];
            return GestureDetector(
              onTap: () {
                Get.to(
                  () => HowToUseDetailScreen(
                    videoUrl: dataItem.videos ?? '',
                    description: dataItem.remark ?? '',
                    thumbnail: dataItem.thumbnail ?? '',
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 15),
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5.0),
                      child: customImageView(
                        imageUrl: dataItem.thumbnail ?? '',
                        height: 200,
                        width: double.infinity,
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        height: 120,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(8.0),
                            bottomRight: Radius.circular(8.0),
                          ),
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Colors.black87,
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 20.0),
                        alignment: Alignment.bottomLeft,
                        child: Text(
                          dataItem.title ?? '',
                          style: TextStyle(color: Colors.white, fontFamily: AppFontStyle().fontMedium, fontSize: AppFontSize(context).normalTextSize, height: 1.5, letterSpacing: 0),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
