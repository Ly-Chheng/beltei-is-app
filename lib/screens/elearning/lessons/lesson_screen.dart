import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/controllers/elearning/lessons/course_document_controller.dart';
import 'package:beltei_is_app/controllers/elearning/lessons/lesson_controller.dart';
import 'package:beltei_is_app/controllers/elearning/lessons/video_controller.dart';
import 'package:beltei_is_app/controllers/elearning/quizzes/quiz_controller.dart';
import 'package:beltei_is_app/controllers/my_learning/favorite/favorite_controller.dart';
import 'package:beltei_is_app/models/elearning/lessons/course_document_model.dart';
import 'package:beltei_is_app/models/elearning/lessons/video_lesson_model.dart';
import 'package:beltei_is_app/models/elearning/quizzes/quiz_lesson_model.dart';
import 'package:beltei_is_app/screens/elearning/lessons/widget/documents_list_widget.dart';
import 'package:beltei_is_app/screens/elearning/lessons/widget/lesson_list_widget.dart';
import 'package:beltei_is_app/screens/elearning/lessons/widget/quiz_list_widget.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class LessonScreen extends StatefulWidget {
  final String courseTitle;
  final int courseId;
  final bool isFavorite;
  final bool enrolled;
  final bool? isNotLoadVideo;
  final bool isExtra;
  const LessonScreen({
    super.key,
    required this.courseTitle,
    required this.courseId,
    required this.isFavorite,
    this.isExtra = false,
    this.enrolled = false,
    this.isNotLoadVideo = false,
  });

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> with TickerProviderStateMixin, WidgetsBindingObserver {
  late final TabController _tabController;
  final _videoLessonController = Get.put(LessonController());
  final _courseDocumentController = Get.put(CourseDocumentController());
  final _quizLessonCon = Get.put(QuizController());
  final videoController = Get.put(VideoController());
  final favController = Get.put(FavoriteController());
  final accessToken = GlobalConfig.accessToken;
  bool isFavorite = false;

  List<DeviceOrientation> orientations(BuildContext context) {
    return [
      DeviceOrientation.portraitUp,
      if (context.isTablet) ...[
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ],
    ];
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);
    setState(() => isFavorite = widget.isFavorite);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _videoLessonController.fetchVideoLesson(widget.courseId, videoController.page.value).then((_) {
        videoController.courseTitle.value = widget.courseTitle;
        videoController.courseId.value = widget.courseId;
        videoController.isEnrolled.value = widget.enrolled;
        videoController.isReload.value = true;
        videoController.isExtra.value = widget.isExtra;

        /// ----------------------
        videoController.lessonStatusCode.value = _videoLessonController.videoLesson.value.code ?? 200;
        videoController.isReload.value = false;
        videoController.storage.write('pagination_course_id_${widget.courseId}', videoController.page.value);
        final list = _videoLessonController.videoLesson.value.data ?? [];
        // map to find last watched video
        videoController.lastWatchedIndex = list.indexWhere((video) => video.lastWatch == true);
        // if last watched video is not null will work in this block
        if (widget.enrolled == true) {
          if (videoController.lastWatchedIndex != -1) {
            final lastWatchedVideo = list[videoController.lastWatchedIndex];
            videoController.videoId.value = lastWatchedVideo.id ?? 0;
            videoController.videoUrl.value = lastWatchedVideo.video ?? '';
            videoController.videoTitle.value = lastWatchedVideo.title ?? '';
            videoController.videoDuration.value = lastWatchedVideo.duration ?? '';
            videoController.videoViews.value = lastWatchedVideo.totalViews ?? 0;
            videoController.lastPositions.value = lastWatchedVideo.lastPosition ?? 0;
            videoController.changeVideo(
              videoController.videoUrl.value,
              lastPosition: lastWatchedVideo.lastPosition,
              pagination: videoController.page.value,
            );
            WidgetsBinding.instance.addPostFrameCallback((_) {
              widget.enrolled == true ? videoController.scrollToVideo(videoController.lastWatchedIndex) : null;
            });
            return;
          } else {
            videoController.lastWatchedIndex = 0;
          }
        }
        // if no last watched video, load first video will work this block
        if (_videoLessonController.videoLesson.value.data != null && _videoLessonController.videoLesson.value.data!.isNotEmpty) {
          final videoData = _videoLessonController.videoLesson.value.data!.first;
          videoController.videoTitle.value = videoData.title ?? '';
          videoController.videoUrl.value = videoData.video ?? '';
          videoController.videoId.value = videoData.id ?? 1;
          videoController.videoDuration.value = videoData.duration ?? '';
          videoController.videoViews.value = videoData.totalViews ?? 0;
          videoController.lastPositions.value = videoData.lastPosition ?? 0;
          videoController.changeVideo(
            videoController.videoUrl.value,
            lastPosition: videoController.lastPositions.value,
            pagination: videoController.page.value,
          );
        }
      });
    });
    // fetch data for course document and discussion
    _courseDocumentController.fetchCourseDocuments(widget.courseId, videoController.documentPage.value, context);
    _quizLessonCon.fetchQuizLesson(widget.courseId, videoController.pageQuiz.value);
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (videoController.alreadySwitchedToNativePiP) return;
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive || state == AppLifecycleState.hidden) {
      videoController.trackVideoProgress(context);

      final controller = videoController.flickManager.value!.flickVideoManager?.videoPlayerController;
      if (controller != null && controller.value.isInitialized) {
        videoController.alreadySwitchedToNativePiP = true;
        controller.pause();

        final currentPos = controller.value.position.inSeconds;
        videoController.lastPositions.value = currentPos;

        // Call native PiP via platform channel
        VideoController.playVideoAt(
          url: videoController.videoUrl.value,
          startAt: currentPos,
        );
      }
    }
  }

  @override
  void dispose() {
    final videoPlayerController = videoController.flickManager.value?.flickVideoManager?.videoPlayerController;
    if (videoPlayerController != null && videoPlayerController.value.isPlaying) {
      videoPlayerController.pause();
    }
    videoController.flickManager.value?.dispose();
    videoController.flickManager.value = null;
    videoController.isDisposed = true;
    videoController.isReload.value = false;
    Get.delete<VideoController>();
    Get.delete<LessonController>();
    Get.delete<CourseDocumentController>();
    Get.delete<QuizController>();
    super.dispose();
  }

// HANDLE FAVORITE
  Future<void> handleFavorite(int subjectId, BuildContext context) async {
    await favController.addStudentFavorite(subjectId, context);
    if (favController.addToFavorite.value.code == 200) {
      setState(() {
        isFavorite = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().successColor,
          content: Row(
            children: [
              Icon(Icons.favorite, color: AppColor().lightCard),
              SizedBox(width: 20),
              Expanded(
                child: Text(favController.addToFavorite.value.message ?? 'somethingWrong'.tr,
                    style: TextStyle(
                      color: AppColor().lightCard,
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontMedium,
                    )),
              ),
            ],
          ),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  // Move your cleanup logic to a helper method to keep it clean
  void _handleCleanup(BuildContext context) {
    videoController.getVideoPaid();
    videoController.trackVideoProgress(context);
    videoController.isDisposed = true;

    if (context.isTablet && context.isLandscape) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    } else {
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    }
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: videoController.flickManager.value?.flickControlManager?.isFullscreen != true,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          _handleCleanup(context);
          return;
        }
        if (videoController.flickManager.value?.flickControlManager?.isFullscreen == true) {
          videoController.flickManager.value?.flickControlManager?.exitFullscreen();
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        // APP BAR Section
        appBar: customAppBar(
          title: widget.courseTitle,
          context: context,
          actions: [
            accessToken != null && isFavorite == false
                ? IconButton(
                    onPressed: () => handleFavorite(widget.courseId, context),
                    icon: Icon(Icons.favorite_outline),
                    color: AppColor().lightCard,
                    iconSize: 28,
                  )
                : SizedBox(),
          ],
        ),

        // BODY Section
        body: Obx(() {
          final data = _videoLessonController.videoLesson.value.data;
          final document = _courseDocumentController.documentList.value.data;
          final quizData = _quizLessonCon.quizLessonList.value.data;
          final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;
          final screenWidth = MediaQuery.of(context).size.width;
          final videoAspectRatio = 16 / 9;
          final videoHeight = screenWidth / videoAspectRatio;
          final heightOnTablet = widget.isExtra ? 60.0 : 110.0;
          final heightOnPhone = widget.isExtra ? 50.0 : 85.0;
          final otherHeights = context.isTablet ? heightOnTablet : heightOnPhone;
          final expandedHeight = videoHeight + otherHeights;
          if (context.isTablet && !isPortrait) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              videoController.flickManager.value?.flickControlManager?.enterFullscreen();
              videoController.isFullscreen.value = true;
            });
          }
          return _buildDefaultLayout(context, expandedHeight, videoAspectRatio, data, document, quizData, widget.isExtra);
        }),
      ),
    );
  }

  /// ==============
  /// DEFAULT LAYOUT
  /// ==============
  Widget _buildDefaultLayout(
    BuildContext context,
    double expandedHeight,
    double videoAspectRatio,
    List<Data>? data,
    List<DocumentData>? document,
    List<QuizLessonData>? quizData,
    bool isExtra,
  ) {
    return CustomScrollView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      slivers: [
        _buildHeaderSection(context, expandedHeight, videoAspectRatio, data, document, quizData, isExtra),
        _buildContentSection(context, data, document, quizData),
      ],
    );
  }

  /// ==============
  /// HEADER SECTION
  /// ==============
  Widget _buildHeaderSection(
    BuildContext context,
    double expandedHeight,
    double videoAspectRatio,
    List<Data>? data,
    List<DocumentData>? document,
    List<QuizLessonData>? quizData,
    bool isExtra,
  ) {
    return videoController.lessonStatusCode.value == 404
        ? SliverToBoxAdapter(child: SizedBox())
        : SliverPersistentHeader(
            pinned: true,
            floating: true,
            delegate: FixedHeaderDelegate(
              minHeight: expandedHeight,
              maxHeight: expandedHeight,
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme().cardTheme,
                  boxShadow: [
                    BoxShadow(
                      color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                      offset: Offset(2, 2),
                      blurRadius: 5,
                    ),
                  ],
                ),
                padding: EdgeInsets.only(left: 12, right: 12, top: 12),
                child: Column(
                  children: [
                    _buildVideoLesson(context, videoAspectRatio),
                    _buildTitleVideoLesson(context, data, document),
                    if (!isExtra) _buildTabBarHeader(context, data, document, quizData),
                  ],
                ),
              ),
            ),
          );
  }

  // ==================
  // VIDEO LESSON (FLICK VIDEO PLAYER)
  // ==================
  Widget _buildVideoLesson(BuildContext context, dynamic videoAspectRatio) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: AspectRatio(
        aspectRatio: videoAspectRatio,
        child: videoController.flickManager.value == null
            ? Container(
                color: Colors.black,
                child: Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 6,
                    backgroundColor: AppColor().secondaryText.withOpacity(0.2),
                    strokeCap: StrokeCap.round,
                    color: AppColor().primaryColor,
                  ),
                ),
              )
            : FlickVideoPlayer(
                preferredDeviceOrientation: orientations(context),
                preferredDeviceOrientationFullscreen: [
                  if (context.isTablet) DeviceOrientation.portraitUp,
                  DeviceOrientation.landscapeLeft,
                  DeviceOrientation.landscapeRight,
                ],
                flickManager: videoController.flickManager.value!,
                flickVideoWithControls: Obx(() {
                  return FlickVideoWithControls(
                    controls: videoController.isFullscreen.value ? SafeArea(child: CustomControls(flickManager: videoController.flickManager.value!)) : CustomControls(flickManager: videoController.flickManager.value!),
                    videoFit: BoxFit.contain,
                    playerLoadingFallback: Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 6,
                        backgroundColor: AppColor().secondaryText.withOpacity(0.2),
                        strokeCap: StrokeCap.round,
                        color: AppColor().primaryColor,
                      ),
                    ),
                  );
                }),
                wakelockEnabled: false,
                wakelockEnabledFullscreen: true,
              ),
      ),
    );
  }

  // ==================
  // TAB BAR HEADER
  // ==================
  Widget _buildTabBarHeader(
    BuildContext context,
    List<Data>? data,
    List<DocumentData>? document,
    List<QuizLessonData>? quizData,
  ) {
    return (data == null && document == null)
        ? Row(
            children: [
              ...List.generate(3, (int index) {
                return Container(
                  margin: EdgeInsets.only(bottom: 8, right: 5, top: 14),
                  child: Shimmer.fromColors(
                    baseColor: AppTheme().skeletonbaseColorTheme,
                    highlightColor: AppTheme().skeletonhighlightColorTheme,
                    enabled: true,
                    child: Container(
                      width: index % 2 != 0 ? 90 : 70,
                      height: context.isTablet ? 16 : 14,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppTheme().disableTheme,
                      ),
                    ),
                  ),
                );
              }),
            ],
          )
        : TabBar(
            tabAlignment: TabAlignment.start,
            isScrollable: true,
            padding: EdgeInsets.symmetric(horizontal: 5, vertical: 0),
            controller: _tabController,
            enableFeedback: false,
            dividerColor: Colors.transparent,
            labelPadding: EdgeInsets.only(right: 25),
            labelColor: AppColor().primaryColor,
            unselectedLabelColor: AppColor().secondaryText,
            indicatorColor: AppColor().primaryColor,
            labelStyle: TextStyle(fontFamily: AppFontStyle().fontMedium, fontSize: AppFontSize(context).normalTextSize, color: AppColor().primaryColor, height: 1),
            unselectedLabelStyle: TextStyle(fontFamily: AppFontStyle().fontRegular, fontSize: AppFontSize(context).normalTextSize, color: AppColor().primaryColor, height: 1),
            splashFactory: NoSplash.splashFactory,
            overlayColor: WidgetStatePropertyAll(Colors.transparent),
            indicator: UnderlineTabIndicator(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  width: 3.0,
                  color: AppColor().primaryColor,
                ),
                insets: const EdgeInsets.only(left: 0, right: 20, bottom: 5)),
            tabs: <Widget>[
              Tab(text: '${'video'.tr} (${data == null ? 0 : _videoLessonController.videoLesson.value.meta!.total})'),
              Tab(text: '${'document'.tr} (${document == null ? 0 : _courseDocumentController.documentList.value.meta!.total})'),
              Tab(text: '${'exercise'.tr} (${quizData == null ? 0 : quizData.length})'),
            ],
          );
  }

  // ==================
  // TITLE VIDEO LESSON
  // ==================
  Widget _buildTitleVideoLesson(BuildContext context, List<Data>? data, List<DocumentData>? document) {
    return Container(
      padding: EdgeInsets.only(top: 12, bottom: context.isTablet ? 10 : 0),
      child: Row(
        children: [
          if (videoController.videoTitle.value.isEmpty)
            Expanded(
              child: Shimmer.fromColors(
                baseColor: AppTheme().skeletonbaseColorTheme,
                highlightColor: AppTheme().skeletonhighlightColorTheme,
                enabled: true,
                child: Container(
                  width: context.isTablet ? 200 : 150,
                  height: context.isTablet ? 18 : 14,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppTheme().disableTheme,
                  ),
                ),
              ),
            ),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text(
                videoController.videoTitle.value,
                style: TextStyle(
                  fontFamily: AppFontStyle().fontMedium,
                  fontSize: AppFontSize(context).normalTextSize,
                  color: AppTheme().textTheme,
                ),
                // maxLines: 1,
              ),
            ),
          ),
          SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              videoController.flickManager.value == null
                  ? null
                  : showModalBottomSheet(
                      context: context,
                      constraints: BoxConstraints(maxWidth: double.infinity),
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                              color: AppTheme().cardTheme,
                            ),
                            child: SafeArea(
                              child: Material(
                                color: AppTheme().cardTheme,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ...["0.5", "1.0", "1.5", "2.0"].map((value) {
                                      final playbackSpeed = videoController.flickManager.value!.flickVideoManager?.videoPlayerController?.value.playbackSpeed.toString();
                                      return InkWell(
                                        onTap: () {
                                          Get.back();
                                          videoController.flickManager.value!.flickVideoManager?.videoPlayerController?.setPlaybackSpeed(double.parse(value));
                                        },
                                        splashColor: AppTheme().disableTheme,
                                        highlightColor: AppTheme().disableTheme,
                                        borderRadius: BorderRadius.circular(10),
                                        child: Container(
                                          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10),
                                            color: playbackSpeed.toString() == value ? AppTheme().disableTheme : Colors.transparent,
                                          ),
                                          child: Row(
                                            children: [
                                              playbackSpeed.toString() == value ? Icon(Icons.check, color: AppColor().primaryColor) : SizedBox(width: 26),
                                              SizedBox(width: 16),
                                              Text(
                                                "${value}x",
                                                style: TextStyle(
                                                  fontFamily: AppFontStyle().fontMedium,
                                                  fontSize: AppFontSize(context).descriptionLargeSize,
                                                  color: AppTheme().textTheme,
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
                            ),
                          ),
                        );
                      },
                    );
            },
            child: Icon(Icons.speed, color: AppTheme().textTheme),
          ),
        ],
      ),
    );
  }

  /// ==============
  /// CONTENT SECTION
  /// ==============
  Widget _buildContentSection(BuildContext context, List<Data>? data, List<DocumentData>? document, List<QuizLessonData>? quizData) {
    return SliverFillRemaining(
      child: TabBarView(
        controller: _tabController,
        physics: NeverScrollableScrollPhysics(),
        children: [
          // Tab Video
          data == null || videoController.isReload.value
              ? _videoLessonController.videoLesson.value.code == 404
                  ? noDataWidget(context)
                  : shimmerLessonList(context)
              : LessonListWiget(
                  courses: data,
                  courseId: widget.courseId,
                  changeVideo: videoController.changeVideo,
                  scrollController: videoController.scrollController,
                  videoIsLoading: videoController.flickManager.value,
                ),
          // Tab Document
          document == null
              ? _courseDocumentController.documentList.value.code == 404
                  ? noDataWidget(context)
                  : shimmerLessonList(context)
              : DocumentListWiget(document: document, courseId: widget.courseId),

          // Tab Exercise
          quizData == null
              ? _quizLessonCon.quizLessonList.value.code == 404
                  ? noDataWidget(context)
                  : shimmerLessonList(context)
              : ExerciseListWiget(
                  subjectTitle: widget.courseTitle,
                  subjectId: widget.courseId,
                  enrolled: widget.enrolled,
                  quizLessonList: quizData,
                ),
        ],
      ),
    );
  }
}

// CUSTOM CONTROLLERS VIDEO
class CustomControls extends StatelessWidget {
  final FlickManager flickManager;

  const CustomControls({super.key, required this.flickManager});

  @override
  Widget build(BuildContext context) {
    final videoController = Get.find<VideoController>();
    flickManager.flickControlManager!.addListener(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        videoController.isFullscreen.value = flickManager.flickControlManager!.isFullscreen;
      });
    });
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        FlickPortraitControls(
          iconSize: 28,
          fontSize: AppFontSize(context).normalTextSize,
          progressBarSettings: FlickProgressBarSettings(
            height: 6.0,
            playedColor: AppColor().dangerColor,
            handleRadius: 6,
            curveRadius: 6,
          ),
        ),
      ],
    );
  }
}

class FixedHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double minHeight;
  final double maxHeight;
  final Widget child;

  FixedHeaderDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox(child: child);
  }

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => maxHeight;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}
