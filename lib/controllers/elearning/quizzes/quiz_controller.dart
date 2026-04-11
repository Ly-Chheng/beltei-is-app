import 'package:beltei_is_app/models/menus/elearning/quizzes/quiz_lesson_model.dart';
import 'package:beltei_is_app/models/menus/elearning/quizzes/quiz_question_model.dart';
import 'package:beltei_is_app/models/menus/elearning/quizzes/quiz_review_model.dart';
import 'package:beltei_is_app/models/menus/elearning/quizzes/submit_quiz_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';

import 'package:get/get.dart';

class QuizController extends GetxController {
  /// ------------------------
  /// QUIZ LESSON SECTION
  /// ------------------------
  Rx<QuizLessonModel> quizLessonList = QuizLessonModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  final RxString laTeX = ''.obs;

  Future<void> fetchQuizLesson(
    final int subjectId,
    final int page,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'quiz/get_lessons?sub_category_id=$subjectId&pagination=$page',
        method: Method.get,
      );
      quizLessonList.value = QuizLessonModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      isLoading(true);
    }
  }

  /// ------------------------
  /// QUESTION SECTION
  /// ------------------------
  Rx<QuizQuestionModel> quizQuestionList = QuizQuestionModel().obs;
  var questionIsLoading = false.obs;
  var questionErrorMessage = ''.obs;

  Future<void> fetchQuizQuestion(
    final int quizLessonId,
  ) async {
    questionIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'quiz/get_quiz?course_video_id=$quizLessonId',
        method: Method.get,
      );
      quizQuestionList.value = QuizQuestionModel.fromJson(response);
      questionIsLoading(false);
    } catch (e) {
      questionIsLoading(true);
    }
  }

  /// ------------------------
  /// SUBMIT QUIZ SECTION
  /// ------------------------
  Rx<SubmitQuizModel> submitQuiz = SubmitQuizModel().obs;
  var submitIsLoading = false.obs;
  var submitErrorMessage = ''.obs;

  Future<void> handleSubmitQuiz(
    final Map<String, dynamic> quizData,
  ) async {
    submitIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'quiz/submit',
        method: Method.post,
        body: quizData,
      );
      submitQuiz.value = SubmitQuizModel.fromJson(response);
      submitIsLoading(false);
    } catch (e) {
      submitIsLoading(true);
    }
  }

  /// ------------------------
  /// REVIEW QUIZ SECTION
  /// ------------------------
  Rx<QuizReviewModel> quizReviewList = QuizReviewModel().obs;
  var reviewIsLoading = false.obs;
  var reviewErrorMessage = ''.obs;

  Future<void> fetchQuizReview(
    final int quizLessonId,
  ) async {
    reviewIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'quiz/preview?course_video_id=$quizLessonId',
        method: Method.get,
      );
      quizReviewList.value = QuizReviewModel.fromJson(response);
      reviewIsLoading(false);
    } catch (e) {
      reviewIsLoading(true);
    }
  }
}
