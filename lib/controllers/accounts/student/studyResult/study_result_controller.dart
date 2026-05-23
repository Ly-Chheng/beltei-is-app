import 'package:beltei_is_app/models/accounts/student/studyResult/academic_year_model.dart';
import 'package:beltei_is_app/models/accounts/student/studyResult/grade_level_model.dart';
import 'package:beltei_is_app/models/accounts/student/studyResult/study_program_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class StudentStudyResultController extends GetxController {
  Rx<AcademicYearModel> academicYearList = AcademicYearModel().obs;
  Rx<StudyProgramModel> studyProgramList = StudyProgramModel().obs;
  Rx<GradeLevelModel> gradeLevelList = GradeLevelModel().obs;

  var academicIsLoading = false.obs;
  var errorMessageAcademic = ''.obs;

  var programIsLoading = false.obs;
  var errorMessageProgram = ''.obs;

  var gradeLevelIsLoading = false.obs;
  var errorMessageGradeLevel = ''.obs;

  var selectedYear = ''.obs;
  var selectedProgram = ''.obs;
  var selectedGrade = ''.obs;
  var selectedMonth = ''.obs;

  // ទិន្នន័យគំរូតាមប៊ូតុងក្នុងរូបភាព
  final List<String> months = ['វិច្ឆិកា', 'ធ្នូ', 'មករា', 'កុម្ភៈ', 'ឆមាសទី ១', 'មីនា', 'មេសា', 'ឧសភា'];

  void selectYear(String value) {
    selectedYear.value = value;
    fetchStudyProgram(academicYearId: int.parse(value));
    selectedProgram.value = '';
    selectedGrade.value = '';
    selectedMonth.value = '';
  }

  void selectProgram(String value) {
    if (selectedYear.isEmpty) return;
    selectedProgram.value = value;
    fetchGradeLevelResult(academicYearId: int.parse(selectedYear.value), schoolLevelId: int.parse(value));
    selectedGrade.value = '';
    selectedMonth.value = '';
  }

  void selectGrade(String value) {
    if (selectedProgram.isEmpty) return;
    selectedGrade.value = value;
    selectedMonth.value = '';
  }

  void selectMonth(String value) {
    if (selectedGrade.isEmpty) return;
    selectedMonth.value = value;
  }

  bool get isAllSelected => selectedYear.isNotEmpty && selectedProgram.isNotEmpty && selectedGrade.isNotEmpty && selectedMonth.isNotEmpty;

  // ===============================
  // GET STUDENT ACADEMIC YEAR
  // ===============================
  Future<void> fetchAcademicYear() async {
    academicIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-student-year',
        baseUrl: BaseUrl.student,
        method: Method.get,
      );
      academicYearList.value = AcademicYearModel.fromJson(response);
    } catch (e) {
      errorMessageAcademic.value = 'somethingWrong'.tr;
    } finally {
      academicIsLoading(false);
    }
  }

  // ===============================
  // GET STUDENT STUDY PROGRAM
  // ===============================
  Future<void> fetchStudyProgram({required int academicYearId}) async {
    programIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-program-card?year_id=$academicYearId',
        baseUrl: BaseUrl.student,
        method: Method.get,
      );
      studyProgramList.value = StudyProgramModel.fromJson(response);
    } catch (e) {
      errorMessageProgram.value = 'somethingWrong'.tr;
    } finally {
      programIsLoading(false);
    }
  }

  // ===============================
  // GET STUDENT STUDY PROGRAM
  // ===============================
  Future<void> fetchGradeLevelResult({required int academicYearId, required int schoolLevelId}) async {
    gradeLevelIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-student-card?year_id=$academicYearId&school_level_id=$schoolLevelId',
        baseUrl: BaseUrl.student,
        method: Method.get,
      );
      gradeLevelList.value = GradeLevelModel.fromJson(response);
    } catch (e) {
      errorMessageGradeLevel.value = 'somethingWrong'.tr;
    } finally {
      gradeLevelIsLoading(false);
    }
  }
}
