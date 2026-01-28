import 'package:beltei_is_app/models/elearning/lessons/video_lesson_model.dart';
import 'package:beltei_is_app/models/message_response_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class LessonController extends GetxController {
  Rx<VideoLessonModel> videoLesson = VideoLessonModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchVideoLesson(
    final int courseID,
    final int page,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'subjects/videos?subject_id=$courseID&pagination=$page',
        method: Method.get,
      );
      // print(response);
      videoLesson.value = VideoLessonModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      //  print(e);
      errorMessage.value = 'Failed to load courses: $e';
      isLoading(false);
    }
  }

  // Video Tracking
  Rx<MessageResponseModel> videoTracking = MessageResponseModel().obs;
  var isvideoTrackingLoading = false.obs;
  var videoTrackingErrorMessage = ''.obs;

  Future<void> handleVideoTracking(
    final int videoId,
    int videoPosition,
  ) async {
    isvideoTrackingLoading(true);
    try {
      final body = {
        'course_video_id': videoId,
        'last_position': videoPosition,
      };
      final response = await BaseApiService().requests(
        endpoint: 'videos/progress',
        method: Method.post,
        body: body,
      );
      videoTracking.value = MessageResponseModel.fromJson(response);
      isvideoTrackingLoading(false);
    } catch (e) {
      videoTrackingErrorMessage.value = 'Failed to load courses: $e';
      isvideoTrackingLoading(false);
    }
  }
}
