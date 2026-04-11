import 'package:beltei_is_app/controllers/elearning/lessons/course_document_controller.dart';
import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/controllers/elearning/lessons/video_controller.dart';
import 'package:beltei_is_app/models/menus/elearning/lessons/course_document_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DocumentListWiget extends StatefulWidget {
  final List<DocumentData> document;
  final int courseId;
  const DocumentListWiget({super.key, required this.courseId, required this.document});

  @override
  State<DocumentListWiget> createState() => _DocumentListWigetState();
}

class _DocumentListWigetState extends State<DocumentListWiget> {
  final videoController = Get.put(VideoController());
  final _customController = Get.put(GlobalController());
  final _documentController = Get.put(CourseDocumentController());

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 1));
    _documentController.fetchCourseDocuments(widget.courseId, videoController.documentPage.value, context);
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollEndNotification>(onNotification: (notification) {
      if (notification.metrics.pixels >= notification.metrics.maxScrollExtent - 50) {
        if (videoController.page.value >= int.parse(_documentController.documentList.value.meta!.total.toString())) {
          _customController.isLoadingMore.value = false;
        } else {
          videoController.page.value += 10;
          _customController.isLoadingMore.value = true;
        }
        _documentController.fetchCourseDocuments(widget.courseId, videoController.documentPage.value, context);
      }
      return false;
    }, child: Obx(() {
      final document = _documentController.documentList.value.data;
      if (document == null) return noDataWidget(context);
      return RefreshIndicator(
        onRefresh: _refresh,
        backgroundColor: AppColor().primaryColor,
        color: AppColor().lightCard,
        strokeWidth: 3,
        child: SingleChildScrollView(
          child: Column(
            children: [
              ...widget.document.map((item) {
                return Container(
                  margin: EdgeInsets.only(top: 5, left: 5, right: 5),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                        offset: Offset(2, 2),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme().cardTheme,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      shadowColor: Colors.transparent,
                    ),
                    onPressed: () {},
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: AppColor().warningColor.withOpacity(0.15),
                          ),
                          width: 50,
                          height: 50,
                          child: Icon(
                            Icons.picture_as_pdf_rounded,
                            size: 32,
                            color: AppColor().warningColor,
                          ),
                        ),
                        //* Lesson details
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                //* lesson Title
                                Text(
                                  item.course ?? 'No title',
                                  style: TextStyle(
                                    fontFamily: AppFontStyle().fontMedium,
                                    fontSize: AppFontSize(context).normalTextSize,
                                    color: AppTheme().textTheme,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 8),
                                //* DUration
                                Text(
                                  item.fileSize!,
                                  style: TextStyle(
                                    fontFamily: AppFontStyle().fontMedium,
                                    fontSize: AppFontSize(context).subNormalSize,
                                    color: AppColor().secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        //* Icon Locked
                        Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: item.free == 0 ? Icon(Icons.lock_rounded, size: 18, color: AppColor().secondaryText.withOpacity(.6)) : SizedBox(),
                        )
                      ],
                    ),
                  ),
                );
              })
            ],
          ),
        ),
      );
    }));
  }
}
