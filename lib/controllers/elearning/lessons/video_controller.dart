import 'package:beltei_is_app/controllers/elearning/lessons/lesson_controller.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:video_player/video_player.dart';

class VideoController extends GetxController {
  final _videoLessonController = Get.put(LessonController());
  // manage pagination
  RxInt page = 20.obs;
  RxInt pageQuiz = 20.obs;
  RxInt documentPage = 10.obs;
  RxInt discussionPage = 10.obs;
  RxBool isLoadingMore = false.obs;

  final TextEditingController commentValue = TextEditingController();
  RxBool isEnableEdit = false.obs;
  RxBool isEnableEditDetail = false.obs;
  RxInt discussionId = 0.obs;
  RxBool isLike = true.obs;
  RxBool isSeeMore = false.obs;
  RxBool isReload = false.obs;
  RxBool isFullscreen = false.obs;
  RxInt lessonStatusCode = 200.obs;
  RxInt isExtra = 0.obs;

  // manage video
  RxString videoTitle = "".obs;
  RxString videoUrl = "".obs;
  RxInt videoId = 0.obs;
  RxInt lastPositions = 0.obs;
  RxBool isPlaying = false.obs;
  bool isChangingVideo = false;
  String? latestRequestedUrl;
  int lastWatchedIndex = 0;
  RxString videoDuration = "".obs;
  RxInt videoViews = 0.obs;
  final storage = GetStorage();

  // Controller video lesson
  final Rx<FlickManager?> flickManager = Rx<FlickManager?>(null);

  // Flag to check if the controller has been disposed
  bool isDisposed = false;

  // FUNCTION FOR TRACKING VIDEO
  Future<void> trackVideoProgress(BuildContext context) async {
    if (isDisposed) return;
    final controller = flickManager.value?.flickVideoManager?.videoPlayerController;
    if (controller != null && controller.value.isInitialized) {
      final seconds = controller.value.position.inSeconds;
      isExtra.value == 1 ? null : await _videoLessonController.handleVideoTracking(videoId.value, seconds);
      isExtra.value == 1 ? null : await _videoLessonController.fetchVideoLesson(courseId.value, page.value);
    }
  }

  // FUNCTION FOR SCROLL VIDEO
  final scrollController = ScrollController();
  void scrollToVideo(int index) {
    double itemHeight = 80;
    try {
      scrollController.animateTo(
        index * itemHeight,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } catch (e) {
      debugPrint(" Scroll failed: $e");
    }
  }

  void stopAndCleanupVideo() {
    // Set the disposed flag immediately to stop all other operations.
    isDisposed = true;

    // Pause and dispose of the video player
    final videoPlayerController = flickManager.value?.flickVideoManager?.videoPlayerController;
    if (videoPlayerController != null && videoPlayerController.value.isInitialized) {
      videoPlayerController.pause();
      videoPlayerController.dispose();
    }

    // Dispose of FlickManager
    flickManager.value?.dispose();
    flickManager.value = null;

    // Clear any pending operations
    latestRequestedUrl = null;
    isChangingVideo = false;
  }

  // FUNCTION HANDLE CHANGE VIDEO
  Future<void> changeVideo(
    String newVideoUrl, {
    // int? lastPosition,
    int? previousVideoId,
    int? pagination,
    BuildContext? context,
  }) async {
    if (isDisposed) return;

    if (pagination != null) {
      storage.write('pagination_course_id_$courseId', pagination);
    }

    if (latestRequestedUrl == newVideoUrl || isChangingVideo) return;

    isChangingVideo = true;
    latestRequestedUrl = newVideoUrl;

    try {
      // Pause and dispose of the old controller
      final oldController = flickManager.value?.flickVideoManager?.videoPlayerController;
      if (oldController != null && oldController.value.isInitialized) {
        await oldController.pause();
        final secondsWatched = oldController.value.position.inSeconds;

        isExtra.value == 1 ? null : await _videoLessonController.handleVideoTracking(previousVideoId ?? videoId.value, secondsWatched);
        if (_videoLessonController.videoTracking.value.code == 200) {
          _videoLessonController.fetchVideoLesson(courseId.value, page.value);
        }
        await oldController.dispose();
      }
      flickManager.value = null;

      if (isDisposed) return;

      // Setup new video
      final newController = VideoPlayerController.networkUrl(Uri.parse(newVideoUrl));
      await newController.initialize();

      if (isDisposed) {
        await newController.dispose();
        return;
      }

      // if (lastPosition != null && lastPosition > 0) {
      //   final duration = newController.value.duration;
      //   final seekTo = Duration(seconds: lastPosition);
      //   if (seekTo < duration) {
      //     await newController.seekTo(seekTo);
      //     final secondsWatcheds = newController.value.position.inSeconds;
      //     isExtra.value == 1 ? null : await _videoLessonController.handleVideoTracking(videoId.value, secondsWatcheds);
      //     if (_videoLessonController.videoTracking.value.code == 200) {
      //       _videoLessonController.fetchVideoLesson(courseId.value, page.value);
      //     }
      //   }
      // }

      final newFlickManager = FlickManager(
        videoPlayerController: newController,
        autoPlay: true,
        onVideoEnd: () async {
          if (flickManager.value!.flickControlManager?.isFullscreen == true) {
            flickManager.value!.flickControlManager?.exitFullscreen();
          }
          Future.delayed(Duration(milliseconds: 300));
          if (isDisposed) return;
          final secondsWatched = newController.value.position.inSeconds;
          // final list = _videoLessonController.videoLesson.value.data ?? [];
          // final currentIndex = list.indexWhere((video) => video.id == videoId.value);
          isExtra.value == 1 ? null : await _videoLessonController.handleVideoTracking(videoId.value, secondsWatched);
          // if (currentIndex != -1 && currentIndex + 1 < list.length) {
          //   final nextVideo = list[currentIndex + 1];
          //   final isFree = nextVideo.free != 0;
          //   final isPaid = nextVideo.paid == true;
          //   if (isPaid || isFree) {
          //     videoTitle.value = nextVideo.title ?? '';
          //     videoUrl.value = nextVideo.video ?? '';
          //     videoId.value = nextVideo.id ?? 0;
          //     lastPosition = nextVideo.lastPosition ?? 0;
          //     changeVideo(nextVideo.videos ?? '', lastPosition: nextVideo.lastPosition, previousVideoId: list[currentIndex].id, pagination: page.value, context: context);
          //   } else {
          //     debugPrint("Next video is locked (not paid & not free)");
          //   }
          // } else {
          //   debugPrint("No more videos to play");
          // }
        },
      );
      flickManager.value = newFlickManager;
      if (!isDisposed) {
        await newController.play();
      }
    } catch (e) {
      if (!isDisposed) {
        debugPrint("Error changing video: $e");
      }
    } finally {
      if (!isDisposed) {
        isChangingVideo = false;
      }
    }
  }

  @override
  void onInit() {
    super.onInit();
    setupMethodChannelListener();
  }

  bool alreadySwitchedToNativePiP = false;
  static const MethodChannel _channel = MethodChannel('videoPlatform');
  static Future<void> playVideoAt({required String url, required int startAt}) async {
    try {
      await _channel.invokeMethod('playWithPosition', {
        'url': url,
        'startAt': startAt,
      });
    } catch (e) {
      debugPrint('------Failed to start PiP video: $e');
    }
  }

  void setupMethodChannelListener() {
    const platform = MethodChannel('videoPlatform');
    platform.setMethodCallHandler((call) async {
      if (call.method == 'restoreFlutterVideo') {
        final url = call.arguments['url'] as String;
        final startAt = call.arguments['startAt'] as int;
        if (flickManager.value != null) {
          await flickManager.value?.dispose();
          flickManager.value = null;
        }
        await initVideo(url: url, startAt: startAt);
      }
    });
  }

  Future<void> initVideo({required String url, int? startAt}) async {
    if (isDisposed) return;

    if (flickManager.value != null) {
      await flickManager.value!.dispose();
      flickManager.value = null;
    }

    final videoController = VideoPlayerController.networkUrl(Uri.parse(url));
    await videoController.initialize();

    if (isDisposed) {
      await videoController.dispose();
      return;
    }

    if (startAt != null && startAt > 0) {
      final duration = videoController.value.duration;
      final seekTo = Duration(seconds: startAt);
      if (seekTo < duration) {
        await videoController.seekTo(seekTo);
      }
    }

    flickManager.value = FlickManager(
      videoPlayerController: videoController,
      autoPlay: true,
      onVideoEnd: () {},
    );
  }

  @override
  void dispose() {
    stopAndCleanupVideo();
    scrollController.dispose();
    commentValue.dispose();
    super.dispose();
  }

  // Manage for pinned video
  final isPinVideoPlay = true.obs;
  final isPlayingVideo = true.obs;
  final isNotLoadVideo = false.obs;
  final isVideoPaid = false.obs;
  final isPause = false.obs;
  final courseTitle = ''.obs;
  final courseId = 0.obs;
  final isEnrolled = false.obs;

  void getVideoPaid() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (isDisposed) return;
      final list = _videoLessonController.videoLesson.value.data ?? [];
      final currentIndex = list.indexWhere((video) => video.id == videoId.value);
      final nextVideo = list[currentIndex + 1];
      isVideoPaid.value = nextVideo.paid == true;
      if (isVideoPaid.value == true) {
        isPinVideoPlay.value = true;
        isPlayingVideo.value = true;
        if (isPause.value == false) {
          resumeVideo();
        } else {
          pauseVideo();
        }
      } else {
        closePinnedVideoPlay();
      }
    });
  }

  void pauseVideo() {
    if (isDisposed) return;
    final controller = flickManager.value?.flickVideoManager?.videoPlayerController;
    if (controller != null && controller.value.isInitialized) {
      flickManager.value?.flickControlManager?.pause();
      isPlayingVideo.value = false;
      isPause.value = true;
    }
  }

  void resumeVideo() {
    if (isDisposed) return;
    final controller = flickManager.value?.flickVideoManager?.videoPlayerController;
    if (controller != null && controller.value.isInitialized) {
      flickManager.value?.flickControlManager?.play();
      isPlayingVideo.value = true;
    }
  }

  void closePinnedVideoPlay() {
    if (isDisposed) return;
    final controller = flickManager.value?.flickVideoManager?.videoPlayerController;
    if (controller != null && controller.value.isInitialized) {
      controller.pause();
    }
    isPinVideoPlay.value = false;
  }
}
