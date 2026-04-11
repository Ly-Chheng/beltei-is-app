import 'package:beltei_is_app/controllers/elearning/lessons/lesson_controller.dart';
import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/models/menus/elearning/lessons/video_lesson_model.dart';
import 'package:beltei_is_app/controllers/elearning/lessons/video_controller.dart';
import 'package:beltei_is_app/screens/menus/elearning/lessons/report_video_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class LessonListWiget extends StatefulWidget {
  final List<Data> courses;
  final int courseId;
  final ScrollController scrollController;
  final FlickManager? videoIsLoading;
  final Function(String, {int? previousVideoId, int? pagination}) changeVideo;
  const LessonListWiget({
    super.key,
    required this.courses,
    required this.courseId,
    required this.changeVideo,
    required this.scrollController,
    this.videoIsLoading,
  });

  @override
  State<LessonListWiget> createState() => _LessonListWigetState();
}

class _LessonListWigetState extends State<LessonListWiget> {
  final videoController = Get.put(VideoController());
  final _customController = Get.put(GlobalController());
  final _videoLessonController = Get.put(LessonController());

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 1));
    _videoLessonController.fetchVideoLesson(widget.courseId, videoController.page.value);
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollEndNotification>(
      onNotification: (notification) {
        if (notification.metrics.pixels >= notification.metrics.maxScrollExtent - 50) {
          if (videoController.page.value >= int.parse(_videoLessonController.videoLesson.value.total.toString())) {
            _customController.isLoadingMore.value = false;
          } else {
            videoController.page.value += 10;
            _customController.isLoadingMore.value = true;
          }
          _videoLessonController.fetchVideoLesson(widget.courseId, videoController.page.value);
        }
        return false;
      },
      child: RefreshIndicator(
        onRefresh: _refresh,
        backgroundColor: AppColor().primaryColor,
        color: AppColor().lightCard,
        strokeWidth: 3,
        child: ListView(
          controller: widget.scrollController,
          children: [
            ...widget.courses.map((item) {
              final isPaid = item.paid == true;
              final isFree = item.access != false;
              // final percentage = double.parse(item.positionPercent.toString()) / 100;
              final isPlaying = videoController.videoId.value == item.id;
              videoController.isPlaying.value = isPlaying;
              return Opacity(
                opacity: isFree
                    ? 1
                    : isPaid
                        ? 1
                        : 0.5,
                child: Container(
                  margin: EdgeInsets.only(top: 8, left: 5, right: 5),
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
                      shadowColor: Colors.transparent,
                      padding: EdgeInsets.zero,
                      overlayColor: isPaid
                          ? isFree
                              ? AppColor().primaryColor.withOpacity(0.4)
                              : Colors.transparent
                          : Colors.transparent,
                    ),
                    onPressed: () {
                      final previousVideoId = videoController.videoId.value;
                      if (videoController.isChangingVideo) return;
                      if (videoController.videoId.value == item.id) {
                        return;
                      }
                      if (!isPaid) {
                        if (!isFree) {
                          return;
                        } else {
                          // Proceed to play the video
                          videoController.videoTitle.value = item.title ?? '';
                          videoController.videoUrl.value = item.videos ?? '';
                          videoController.videoId.value = item.id ?? 0;
                          // videoController.videoDuration.value = item.duration ?? '';
                          // videoController.videoViews.value = item.totalViews ?? 0;
                          widget.changeVideo(item.videos ?? '', previousVideoId: previousVideoId, pagination: videoController.page.value);
                        }
                      } else {
                        // Proceed to play the video
                        videoController.videoTitle.value = item.title ?? '';
                        videoController.videoUrl.value = item.videos ?? '';
                        videoController.videoId.value = item.id ?? 0;
                        // videoController.videoDuration.value = item.duration ?? '';
                        // videoController.videoViews.value = item.totalViews ?? 0;
                        widget.changeVideo(item.videos ?? '', previousVideoId: previousVideoId, pagination: videoController.page.value);
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: videoController.isPlaying.value ? AppColor().primaryColor.withOpacity(0.15) : Colors.transparent,
                      ),
                      child: Row(
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              // Circular progress ring
                              // SizedBox(
                              //   width: 50,
                              //   height: 50,
                              //   child: CircularProgressIndicator(
                              //     value: item.isWatched == 1 ? 1 : double.parse(percentage.toStringAsFixed(2)),
                              //     strokeWidth: 3,
                              //     strokeCap: StrokeCap.round,
                              //     valueColor: AlwaysStoppedAnimation<Color>(item.isCompleted == true ? AppColor().successColor : AppColor().dangerColor.withOpacity(.9)),
                              //     backgroundColor: AppColor().primaryColor.withOpacity(0.1),
                              //   ),
                              // ),

                              // Main icon container
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color: item.isWatched == 1 ? AppColor().successColor.withOpacity(0.15) : AppColor().primaryColor.withOpacity(0.15),
                                  // color: item.isCompleted == true ? AppColor().successColor.withOpacity(0.15) : AppColor().primaryColor.withOpacity(0.15),
                                ),
                                width: 47,
                                height: 47,
                                child: Icon(
                                  isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                                  size: 32,
                                  color: item.isWatched == 1 ? AppColor().successColor : AppColor().primaryColor,
                                  // color: item.isCompleted == true ? AppColor().successColor : AppColor().primaryColor,
                                ),
                              ),
                            ],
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
                                    item.title ?? "No Title",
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
                                  Row(
                                    children: [
                                      Icon(Icons.schedule, color: AppColor().secondaryText, size: 18),
                                      SizedBox(width: 5),
                                      Text(
                                        item.duration.toString(),
                                        // item.duration ?? '0h 00mn',
                                        style: TextStyle(
                                          fontFamily: AppFontStyle().fontRegular,
                                          fontSize: AppFontSize(context).subNormalSize,
                                          color: AppColor().secondaryText,
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      if (item.isWatched == 1) Icon(Icons.check, color: AppColor().successColor, size: 18),
                                      SizedBox(width: 3),
                                      if (item.isWatched == 1)
                                        Text(
                                          'watched'.tr,
                                          style: TextStyle(
                                            fontFamily: AppFontStyle().fontMedium,
                                            fontSize: AppFontSize(context).subNormalSize,
                                            color: AppColor().successColor,
                                          ),
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),

                          //* Icon Locked
                          if (isPlaying)
                            GestureDetector(
                                onTap: () {
                                  videoController.pauseVideo();
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    useSafeArea: true,
                                    isDismissible: false,
                                    enableDrag: false,
                                    builder: (_) {
                                      return ReportVideoScreen(
                                        videoId: item.id!,
                                        videoTitle: item.title,
                                        isLesson: true,
                                        questionId: 0,
                                        type: 'lesson',
                                      );
                                    },
                                  ).then((_) {
                                    _videoLessonController.fetchVideoLesson(widget.courseId, videoController.page.value);
                                  });
                                },
                                child: Padding(padding: const EdgeInsets.only(right: 8.0), child: Icon(Icons.info_outline_rounded, size: 24, color: AppColor().primaryColor)))
                          else
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: item.paid == false
                                  ? item.access == false
                                      ? Icon(Icons.lock_rounded, size: 18, color: AppColor().secondaryText.withOpacity(.6))
                                      : SizedBox()
                                  : SizedBox(),
                            )
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            if (_customController.isLoadingMore.value) videoLoadMoreData(context)
          ],
        ),
      ),
    );
    // });
  }
}

//* video lesson List
Widget videoLoadMoreData(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      children: [
        ...List.generate(2, (int index) {
          return Container(
            margin: EdgeInsets.only(bottom: 8),
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppTheme().cardTheme,
              ),
              child: Row(
                children: [
                  // 👤 Avatar placeholder (circle)
                  Shimmer.fromColors(
                    baseColor: AppTheme().borderTheme,
                    highlightColor: AppTheme().skeletonhighlightColorTheme,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),

                  // 📝 Text placeholders
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Shimmer.fromColors(
                          baseColor: AppTheme().borderTheme,
                          highlightColor: AppTheme().skeletonhighlightColorTheme,
                          child: Container(
                            height: 12,
                            width: 200,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Shimmer.fromColors(
                          baseColor: AppTheme().borderTheme,
                          highlightColor: AppTheme().skeletonhighlightColorTheme,
                          child: Container(
                            height: 12,
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        })
      ],
    ),
  );
}

//* lesson List
Widget shimmerLessonList(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.all(10.0),
    child: SingleChildScrollView(
      child: Column(
        children: [
          ...List.generate(10, (int index) {
            return Container(
              margin: EdgeInsets.only(bottom: 8),
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppTheme().cardTheme,
                ),
                child: Row(
                  children: [
                    // 👤 Avatar placeholder (circle)
                    Shimmer.fromColors(
                      baseColor: AppTheme().borderTheme,
                      highlightColor: AppTheme().skeletonhighlightColorTheme,
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 12),

                    // 📝 Text placeholders
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Shimmer.fromColors(
                            baseColor: AppTheme().borderTheme,
                            highlightColor: AppTheme().skeletonhighlightColorTheme,
                            child: Container(
                              height: 12,
                              width: 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(height: 8),
                          Shimmer.fromColors(
                            baseColor: AppTheme().borderTheme,
                            highlightColor: AppTheme().skeletonhighlightColorTheme,
                            child: Container(
                              height: 12,
                              width: 100,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          })
        ],
      ),
    ),
  );
}
