import 'package:beltei_is_app/controllers/elearning/program/main_program_controller.dart';
import 'package:beltei_is_app/models/menus/elearning/program/main_program_model.dart';
import 'package:beltei_is_app/screens/menus/elearning/grade/grade_level_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_pull_refresh_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainProgramScreen extends StatefulWidget {
  const MainProgramScreen({super.key});

  @override
  State<MainProgramScreen> createState() => _MainProgramScreenState();
}

class _MainProgramScreenState extends State<MainProgramScreen> {
  final mainProgramCon = Get.put(MainProgramController());

  @override
  void initState() {
    Get.find<MainProgramController>().fetchMainProgram();
    super.initState();
  }

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 1));
    mainProgramCon.fetchMainProgram(forceRefresh: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'e_learning'.tr, context: context),
      body: Column(
        children: [
          _buildHeaderTitle(context),
          Expanded(
            child: Obx(() {
              final data = mainProgramCon.mainProgramList.value.data;
              final statusCode = mainProgramCon.mainProgramList.value.code;

              if (mainProgramCon.isLoading.value && data == null) return loadingWidget(context);
              if (statusCode == 404 || data == null || data.isEmpty) return noDataWidget(context);

              return CustomPullRefresh(
                onRefresh: _refresh,
                child: ListView(
                  padding: EdgeInsets.all(10),
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    ...data.map((item) {
                      return _buildProgramCard(context, item);
                    })
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

Widget _buildProgramCard(BuildContext context, MainProgramData item) {
  Color hexToColor(String hex) {
    hex = hex.replaceAll('#', '');
    if (hex.length == 6) hex = 'FF$hex';
    return Color(int.parse(hex, radix: 16));
  }

  return CupertinoButton(
    padding: EdgeInsets.zero,
    onPressed: () => Get.to(GradeLevelScreen(
      programId: item.id ?? 1,
      title: item.title ?? '',
    )),
    child: Container(
      margin: EdgeInsets.only(bottom: 8),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: hexToColor(item.color ?? ''),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          /// Image Thumbnail
          Container(
            padding: EdgeInsets.all(5),
            color: AppColor().lightCard,
            child: customImageView(
              imageUrl: item.images ?? '',
              width: context.isPhone ? 70 : 90,
              height: context.isPhone ? 70 : 90,
              fit: BoxFit.fill,
            ),
          ),

          /// Title
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                item.title ?? '',
                style: TextStyle(
                  fontFamily: AppFontStyle().fontMedium,
                  fontSize: AppFontSize(context).normalTextSize,
                  color: AppColor().lightCard,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          )
        ],
      ),
    ),
  );
}

Widget _buildHeaderTitle(BuildContext context) {
  return Container(
    padding: EdgeInsets.all(18),
    color: AppTheme().cardTheme,
    width: double.infinity,
    alignment: Alignment.center,
    child: Text(
      'choose_program'.tr,
      style: TextStyle(
        fontSize: AppFontSize(context).normalTextSize,
        fontFamily: AppFontStyle().fontMedium,
        color: AppColor().secondaryColor,
      ),
    ),
  );
}
