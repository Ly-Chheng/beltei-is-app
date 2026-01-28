// import 'package:beltei_is_app/controllers/elearning/lessons/course_document_controller.dart';
// import 'package:beltei_is_app/controllers/elearning/lessons/lesson_controller.dart';
// import 'package:beltei_is_app/controllers/elearning/lessons/video_controller.dart';
// import 'package:beltei_is_app/models/elearning/lessons/course_document_model.dart';
// import 'package:beltei_is_app/screens/elearning/lessons/widget/documents_list_widget.dart';
// import 'package:beltei_is_app/screens/elearning/lessons/widget/lesson_list_widget.dart';
// import 'package:beltei_is_app/screens/elearning/lessons/widget/quiz_list_widget.dart';
// import 'package:beltei_is_app/utils/app_color.dart';
// import 'package:beltei_is_app/utils/app_fonts.dart';
// import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
// import 'package:beltei_is_app/models/elearning/lessons/video_lesson_model.dart';
// import 'package:beltei_is_app/widgets/no_data_widget.dart';
// import 'package:chewie/chewie.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:shimmer/shimmer.dart';

// class TestVideo extends StatefulWidget {
//   final String courseTitle;
//   final int courseId;
//   final bool isFavorite;
//   final bool enrolled;
//   final bool? isNotLoadVideo;
//   const TestVideo({super.key, required this.courseTitle, required this.courseId, this.enrolled = false, this.isNotLoadVideo = false, required this.isFavorite});

//   @override
//   State<TestVideo> createState() => _TestVideoState();
// }

// class _TestVideoState extends State<TestVideo> with TickerProviderStateMixin, WidgetsBindingObserver {
//   late TabController _tabController;
//   ChewieController? _chewieController;
//   final videoController = Get.put(VideoController());
//   final _videoLessonController = Get.put(LessonController());
//   final _courseDocumentController = Get.put(CourseDocumentController());

//   bool isFavorite = false;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);

//     // Set initial favorite state
//     isFavorite = widget.isFavorite;

//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//       // 1. Fetch data from your controller
//       await _videoLessonController.fetchVideoLesson(widget.courseId, videoController.page.value);

//       videoController.videoTitle.value = widget.courseTitle;
//       videoController.courseId.value = widget.courseId;
//       videoController.isEnrolled.value = widget.enrolled;

//       final list = _videoLessonController.videoLesson.value.data ?? [];

//       if (list.isNotEmpty) {
//         int targetIndex = 0;
//         if (widget.enrolled == true) {
//           int lastIndex = list.indexWhere((video) => video.lastWatch == true);
//           targetIndex = (lastIndex != -1) ? lastIndex : 0;
//         }

//         final videoData = list[targetIndex];
//         _updateVideoState(videoData);

//         await videoController.changeVideo(
//           videoData.video ?? '',
//           lastPosition: videoData.lastPosition ?? 0,
//         );
//         // 5. Scroll to the active video in the list
//         if (widget.enrolled == true) {
//           videoController.scrollToVideo(targetIndex);
//         }
//       }
//     });

//     _tabController = TabController(length: 3, vsync: this);
//   }

//   // Helper to update GetX variables
//   void _updateVideoState(dynamic videoData) {
//     videoController.videoTitle.value = videoData.title ?? '';
//     videoController.videoUrl.value = videoData.video ?? '';
//     videoController.videoId.value = videoData.id ?? 0;
//     videoController.videoDuration.value = videoData.duration ?? '';
//     videoController.videoViews.value = videoData.totalViews ?? 0;
//   }

//   @override
//   void dispose() {
//     _chewieController?.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       onPopInvokedWithResult: (didPop, result) {
//         if (didPop) {
//           // if (_chewieController?.isFullScreen == true) {
//           //   _chewieController?.exitFullScreen();
//           //   Future.delayed(const Duration(milliseconds: 300));
//           // }
//           videoController.onClose();
//         }
//       },
//       child: Scaffold(
//           // APP BAR Section
//           appBar: customAppBar(
//             title: widget.courseTitle,
//             context: context,
//             // actions: [
//             //   accessToken != null && isFavorite == false
//             //       ? IconButton(
//             //           onPressed: () => handleFavorite(widget.courseId, context),
//             //           icon: Icon(Icons.favorite_outline),
//             //           color: AppColor().lightCard,
//             //           iconSize: 28,
//             //         )
//             //       : SizedBox(),
//             // ],
//           ),
//           body: Obx(() {
//             final data = _videoLessonController.videoLesson.value.data;
//             final document = _courseDocumentController.documentList.value.data;
//             return Padding(padding: EdgeInsets.all(context.isTablet ? 12.0 : 8), child: (context.isTablet && context.isLandscape) ? _buildTabletLandscapeLayout(context) : _buildDefaultLayout(context, data, document));
//           })),
//     );
//   }

//   /// --------------------------------
//   ///  BUILD DEFAULT LAYOUT (PORTRAIT)
//   /// --------------------------------
//   Widget _buildDefaultLayout(BuildContext context, List<Data>? data, List<DocumentData>? document) {
//     return Column(
//       children: [
//         GetBuilder<VideoController>(
//           builder: (controller) {
//             return controller.chewieController != null && controller.videoPlayerController!.value.isInitialized
//                 ? ClipRRect(
//                     borderRadius: BorderRadius.circular(12),
//                     child: AspectRatio(
//                       aspectRatio: 16 / 9,
//                       child: Theme(
//                         data: Theme.of(context).copyWith(
//                           iconTheme: const IconThemeData(
//                             size: 30,
//                             color: Colors.white,
//                           ),
//                           textTheme: const TextTheme(
//                             labelSmall: TextStyle(fontSize: 215),
//                             bodySmall: TextStyle(fontSize: 215),
//                           ),
//                           sliderTheme: SliderThemeData(
//                             trackHeight: 0,
//                             thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 0.0), // Bigger handle
//                             overlayShape: const RoundSliderOverlayShape(overlayRadius: 10.0), // More space around handle
//                           ),
//                         ),
//                         child: Chewie(
//                           key: ValueKey(controller.videoId.value), // Crucial for refresh
//                           controller: controller.chewieController!,
//                         ),
//                       ),
//                     ),
//                   )
//                 : loadingVideoWidget(context, false);
//           },
//         ),
//         Container(
//           padding: EdgeInsets.symmetric(horizontal: context.isTablet ? 20 : 12, vertical: 10),
//           margin: EdgeInsets.symmetric(vertical: 12),
//           decoration: BoxDecoration(
//             color: AppTheme().cardTheme,
//             borderRadius: BorderRadius.circular(12),
//             boxShadow: [
//               BoxShadow(
//                 color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
//                 offset: Offset(2, 2),
//                 blurRadius: 5,
//               ),
//             ],
//           ),
//           child: Column(
//             children: [
//               Row(
//                 children: [
//                   Expanded(
//                     child: Text(
//                       videoController.videoTitle.value,
//                       style: TextStyle(
//                         fontFamily: AppFontStyle().fontMedium,
//                         fontSize: AppFontSize(context).normalTextSize,
//                         color: AppTheme().textTheme,
//                       ),
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),
//                   IconButton(
//                     onPressed: playBackVideo,
//                     icon: Icon(Icons.speed, color: AppTheme().textTheme),
//                   ),
//                 ],
//               ),

//               // Tab View
//               (data == null)
//                   ? Row(
//                       children: [
//                         ...List.generate(3, (int index) {
//                           return Container(
//                             margin: EdgeInsets.only(bottom: 8, right: 5, top: 14),
//                             child: Shimmer.fromColors(
//                               baseColor: AppTheme().skeletonbaseColorTheme,
//                               highlightColor: AppTheme().skeletonhighlightColorTheme,
//                               enabled: true,
//                               child: Container(
//                                 width: index % 2 != 0 ? 90 : 70,
//                                 height: context.isTablet ? 16 : 14,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10),
//                                   color: AppTheme().disableTheme,
//                                 ),
//                               ),
//                             ),
//                           );
//                         }),
//                       ],
//                     )
//                   : TabBar(
//                       tabAlignment: TabAlignment.start,
//                       isScrollable: true,
//                       padding: EdgeInsets.symmetric(horizontal: 5, vertical: 0),
//                       controller: _tabController,
//                       enableFeedback: false,
//                       dividerColor: Colors.transparent,
//                       labelPadding: EdgeInsets.only(right: 25),
//                       labelColor: AppColor().primaryColor,
//                       unselectedLabelColor: AppColor().secondaryText,
//                       indicatorColor: AppColor().primaryColor,
//                       labelStyle: TextStyle(fontFamily: AppFontStyle().fontMedium, fontSize: AppFontSize(context).normalTextSize, color: AppColor().primaryColor, height: 1),
//                       unselectedLabelStyle: TextStyle(fontFamily: AppFontStyle().fontRegular, fontSize: AppFontSize(context).normalTextSize, color: AppColor().primaryColor, height: 1),
//                       splashFactory: NoSplash.splashFactory,
//                       overlayColor: WidgetStatePropertyAll(Colors.transparent),
//                       indicator: UnderlineTabIndicator(
//                           borderRadius: BorderRadius.circular(10),
//                           borderSide: BorderSide(
//                             width: 3.0,
//                             color: AppColor().primaryColor,
//                           ),
//                           insets: const EdgeInsets.only(left: 0, right: 10, bottom: 8)),
//                       tabs: <Widget>[
//                         Tab(text: '${'video'.tr} (${_videoLessonController.videoLesson.value.meta!.total})'),
//                         Tab(text: '${'document'.tr} '),
//                         Tab(text: '${'exercise'.tr} '),
//                       ],
//                     ),
//             ],
//           ),
//         ),

//         // Tab Content
//         Expanded(
//           child: TabBarView(
//             controller: _tabController,
//             physics: NeverScrollableScrollPhysics(),
//             children: [
//               // Tab Video
//               data == null
//                   ? _videoLessonController.videoLesson.value.code == 404
//                       ? noDataWidget(context)
//                       : shimmerLessonList(context)
//                   : LessonListWiget(
//                       courses: data,
//                       courseId: widget.courseId,
//                       changeVideo: videoController.changeVideo,
//                       scrollController: videoController.scrollController,
//                     ),

//               Text('Document'),
//               Text('Exercise'),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   /// --------------------------------
//   ///  UPDATED TABLET LANDSCAPE LAYOUT
//   /// --------------------------------
//   Widget _buildTabletLandscapeLayout(BuildContext context) {
//     final data = _videoLessonController.videoLesson.value.data;

//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         /// LEFT SIDE — VIDEO & TITLE
//         Expanded(
//           flex: 6, // 60% of screen width
//           child: Container(
//             color: AppTheme().backgroundTheme,
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 children: [
//                   // --- VIDEO SECTION ---
//                   GetBuilder<VideoController>(
//                     builder: (controller) {
//                       return controller.chewieController != null && controller.videoPlayerController!.value.isInitialized
//                           ? ClipRRect(
//                               borderRadius: BorderRadius.circular(12),
//                               child: AspectRatio(
//                                 aspectRatio: 16 / 9,
//                                 child: Theme(
//                                   data: Theme.of(context).copyWith(
//                                     iconTheme: const IconThemeData(size: 20, color: Colors.white),
//                                     // Your specific padding/margin fixes here
//                                   ),
//                                   child: Chewie(
//                                     key: ValueKey("${controller.videoId.value}_${MediaQuery.of(context).orientation}"),
//                                     controller: controller.chewieController!,
//                                   ),
//                                 ),
//                               ),
//                             )
//                           : loadingVideoWidget(context, false);
//                     },
//                   ),
//                   const SizedBox(height: 12),

//                   // --- TITLE & INFO CARD ---
//                   _buildLandscapeLessonInfo(context),
//                 ],
//               ),
//             ),
//           ),
//         ),

//         /// RIGHT SIDE — TABS + CONTENT
//         Expanded(
//           flex: 4, // 40% of screen width
//           child: Container(
//             decoration: BoxDecoration(
//               border: Border(left: BorderSide(color: AppColor().secondaryText.withOpacity(0.1))),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _buildLandscapeTabBar(data),
//                 Expanded(
//                   child: _buildLandscapeTabContent(data),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   /// Helper: Build the Lesson Title and Viewers info for Landscape
//   Widget _buildLandscapeLessonInfo(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//       decoration: BoxDecoration(
//         color: AppTheme().cardTheme,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Get.isDarkMode ? Colors.black12 : const Color(0xFF9DB2CE).withOpacity(0.2),
//             offset: const Offset(2, 2),
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Expanded(
//                 child: Obx(() => Text(
//                       videoController.videoTitle.value,
//                       style: TextStyle(
//                         fontFamily: AppFontStyle().fontMedium,
//                         fontSize: AppFontSize(context).normalTextSize,
//                         color: AppTheme().textTheme,
//                       ),
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     )),
//               ),
//               IconButton(
//                 onPressed: playBackVideo,
//                 icon: Icon(Icons.speed, color: AppTheme().textTheme),
//               ),
//             ],
//           ),
//           const SizedBox(height: 8),
//           Row(
//             children: [
//               Icon(Icons.access_time_filled_rounded, color: AppColor().infoColor, size: 20),
//               const SizedBox(width: 5),
//               Obx(() => Text(videoController.videoDuration.value,
//                   style: TextStyle(
//                     fontSize: AppFontSize(context).subNormalSize,
//                     fontFamily: AppFontStyle().fontRegular,
//                     color: AppColor().secondaryText,
//                   ))),
//               const SizedBox(width: 25),
//               Icon(Icons.groups_2_rounded, color: AppColor().infoColor, size: 22),
//               const SizedBox(width: 5),
//               Obx(() => Text("${videoController.videoViews.value} ${'viewers'.tr}",
//                   style: TextStyle(
//                     fontSize: AppFontSize(context).subNormalSize,
//                     fontFamily: AppFontStyle().fontRegular,
//                     color: AppColor().secondaryText,
//                   ))),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   /// Helper: TabBar Header
//   Widget _buildLandscapeTabBar(dynamic data) {
//     return TabBar(
//       tabAlignment: TabAlignment.start,
//       controller: _tabController,
//       isScrollable: true,
//       labelColor: AppColor().primaryColor,
//       unselectedLabelColor: AppColor().secondaryText,
//       indicatorColor: AppColor().primaryColor,
//       dividerColor: AppColor().secondaryText.withOpacity(.2),
//       padding: const EdgeInsets.only(top: 10),
//       labelStyle: TextStyle(fontFamily: AppFontStyle().fontMedium, fontSize: AppFontSize(context).normalTextSize),
//       tabs: <Widget>[
//         Tab(text: '${'video'.tr} (${data == null ? 0 : _videoLessonController.videoLesson.value.meta!.total})'),
//         Tab(text: 'document'.tr),
//         Tab(text: 'exercise'.tr),
//       ],
//     );
//   }

//   /// Helper: TabBarView Content
//   Widget _buildLandscapeTabContent(dynamic data) {
//     return TabBarView(
//       controller: _tabController,
//       physics: const NeverScrollableScrollPhysics(),
//       children: [
//         data == null
//             ? shimmerLessonList(context)
//             : LessonListWiget(
//                 courses: data,
//                 courseId: widget.courseId,
//                 changeVideo: videoController.changeVideo,
//                 scrollController: videoController.scrollController,
//               ),
//         DocumentListWiget(courseId: widget.courseId),
//         ExerciseListWiget(
//           subjectTitle: widget.courseTitle,
//           subjectId: widget.courseId,
//           enrolled: widget.enrolled,
//         ),
//       ],
//     );
//   }

//   // Playback speed
//   void playBackVideo() {
//     // We use a double because Sliders require numeric values
//     // Get current speed or default to 1.0
//     double currentSpeed = videoController.videoPlayerController?.value.playbackSpeed ?? 1.0;

//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       builder: (context) {
//         // We use StatefulBuilder so the Slider moves smoothly while the sheet is open
//         return StatefulBuilder(
//           builder: (context, setModalState) {
//             return Container(
//               padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
//               decoration: BoxDecoration(
//                 borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
//                 color: AppTheme().cardTheme,
//               ),
//               child: SafeArea(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Text(
//                       "${'playback'.tr}: ${currentSpeed.toStringAsFixed(2)}x",
//                       style: TextStyle(
//                         fontFamily: AppFontStyle().fontBold,
//                         fontSize: AppFontSize(context).descriptionLargeSize,
//                         color: AppTheme().textTheme,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     SliderTheme(
//                       data: SliderTheme.of(context).copyWith(
//                         activeTrackColor: AppColor().primaryColor,
//                         inactiveTrackColor: AppColor().primaryColor.withOpacity(0.2),
//                         thumbColor: AppColor().primaryColor,
//                         overlayColor: AppColor().primaryColor.withOpacity(0.1),
//                         valueIndicatorTextStyle: const TextStyle(color: Colors.white),
//                       ),
//                       child: Slider(
//                         value: currentSpeed,
//                         min: 0.25,
//                         max: 2.0,
//                         divisions: 7, // (2.0 - 0.25) / 0.25 = 7 steps
//                         label: "${currentSpeed}x",
//                         onChanged: (double value) {
//                           setModalState(() {
//                             currentSpeed = value;
//                           });
//                           // Update the actual video player speed
//                           videoController.videoPlayerController?.setPlaybackSpeed(value);
//                         },
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text("0.25x", style: TextStyle(color: AppColor().secondaryText)),
//                         Text("1.0x (Normal)", style: TextStyle(color: AppColor().secondaryText)),
//                         Text("2.0x", style: TextStyle(color: AppColor().secondaryText)),
//                       ],
//                     ),
//                     const SizedBox(height: 20),
//                     ElevatedButton(
//                       onPressed: () => Get.back(),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: AppColor().primaryColor,
//                         minimumSize: const Size(double.infinity, 45),
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                       ),
//                       child: Text("ok".tr, style: TextStyle(color: Colors.white, fontFamily: AppFontStyle().fontMedium)),
//                     )
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }

// // Loading video widget
// Widget loadingVideoWidget(BuildContext context, bool isPlaceholder) {
//   return AspectRatio(
//     aspectRatio: 16 / 9,
//     child: Container(
//       decoration: BoxDecoration(
//         color: Colors.black87,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: const Center(child: CircularProgressIndicator()),
//     ),
//   );
// }
