import 'package:beltei_is_app/controllers/accounts/student/attendance/student_attendance_controller.dart';
import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/models/accounts/parent/profile/children_model.dart';
import 'package:beltei_is_app/models/accounts/student/attendance/student_attendance_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class ParentAttendanceScreen extends StatefulWidget {
  const ParentAttendanceScreen({super.key});

  @override
  State<ParentAttendanceScreen> createState() => _StudentAttendanceScreenState();
}

class _StudentAttendanceScreenState extends State<ParentAttendanceScreen> {
  final _studentAttendanceCon = Get.put(StudentAttendanceController());
  final globalCon = Get.put(GlobalController());

  ChildrenData? selectedChild;

  @override
  void initState() {
    super.initState();
    selectedChild = Get.arguments;
    if (selectedChild != null) {
      _studentAttendanceCon.fetchParentAttendance(selectedChild?.studentId ?? '');
      globalCon.studentId.value = selectedChild?.studentId ?? '';
    }
  }

  Color _getStatusColor(String? status) {
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);

    DateTime selected = _studentAttendanceCon.selectedDate.value;
    DateTime selectedDateOnly = DateTime(selected.year, selected.month, selected.day);

    if (selectedDateOnly.isAfter(today)) {
      return Colors.grey.shade600;
    }

    switch (status?.toLowerCase()) {
      case 'present':
        return AppColor().successColor;
      case 'late':
        return AppColor().warningColor;
      case 'absent':
        return AppColor().dangerColor;
      case 'permission':
        return AppColor().secondaryColor;
      default:
        return Colors.grey.shade600;
    }
  }

  IconData _getStatusIcon(String? status) {
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);

    DateTime selected = _studentAttendanceCon.selectedDate.value;
    DateTime selectedDateOnly = DateTime(selected.year, selected.month, selected.day);

    if (selectedDateOnly.isAfter(today)) {
      return Icons.info_rounded;
    }

    switch (status?.toLowerCase()) {
      case 'present':
        return Icons.check_circle_rounded;
      case 'late':
        return Icons.access_time_filled_rounded;
      case 'absent':
        return Icons.cancel_rounded;
      case 'permission':
        return Icons.description_rounded;
      default:
        return Icons.info_rounded;
    }
  }

  String _getStatusLabel(String? status) {
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);

    DateTime selected = _studentAttendanceCon.selectedDate.value;
    DateTime selectedDateOnly = DateTime(selected.year, selected.month, selected.day);

    if (selectedDateOnly.isAfter(today)) {
      return 'no_attendance'.tr;
    }

    switch (status?.toLowerCase()) {
      case 'present':
        return 'present'.tr;
      case 'late':
        return 'late'.tr;
      case 'absent':
        return 'absent'.tr;
      case 'permission':
        return 'permission'.tr;
      default:
        return 'no_attendance'.tr;
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = Get.locale == const Locale('cn', 'CN') ? Locale('zh', 'CN') : Get.locale;

    return Scaffold(
      appBar: customAppBar(title: 'attendance'.tr, context: context),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: AppTheme().cardTheme,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Table Calendar
                Obx(() {
                  return TableCalendar(
                    firstDay: DateTime.utc(2020, 1, 1),
                    lastDay: DateTime.utc(2030, 12, 31),
                    focusedDay: _studentAttendanceCon.selectedDate.value,
                    currentDay: DateTime.now(),
                    selectedDayPredicate: (day) => isSameDay(day, _studentAttendanceCon.selectedDate.value),
                    locale: Get.locale == const Locale('km', 'KM')
                        ? 'km_KH'
                        : Get.locale == const Locale('en', 'US')
                            ? 'en_US'
                            : 'zh_CN',
                    calendarFormat: CalendarFormat.week,
                    daysOfWeekHeight: 20,
                    rowHeight: 45,
                    headerStyle: HeaderStyle(
                      formatButtonVisible: false,
                      leftChevronVisible:false,
                      rightChevronVisible:false,
                      titleCentered: true,
                      titleTextStyle: TextStyle(
                        color: AppTheme().textTheme,
                        fontSize: AppFontSize(context).normalTextSize - 1,
                        fontFamily: AppFontStyle().fontMedium,
                        letterSpacing: 0,
                      ),
                      leftChevronIcon: Icon(Icons.chevron_left, color: AppTheme().textTheme),
                      rightChevronIcon: Icon(Icons.chevron_right, color: AppTheme().textTheme),
                    ),
                    daysOfWeekStyle: DaysOfWeekStyle(
                      weekdayStyle: TextStyle(fontFamily: AppFontStyle().fontMedium, fontSize: AppFontSize(context).subNormalSize, color: AppColor().secondaryText, height: 1.2, letterSpacing: 0),
                      weekendStyle: TextStyle(fontFamily: AppFontStyle().fontMedium, fontSize: AppFontSize(context).subNormalSize, color: AppColor().secondaryText, height: 1.2, letterSpacing: 0),
                    ),
                    calendarStyle: CalendarStyle(
                      defaultTextStyle: TextStyle(fontSize: AppFontSize(context).subNormalSize, color: AppTheme().textTheme.withOpacity(.8), fontWeight: FontWeight.w700),
                      weekendTextStyle: TextStyle(fontSize: AppFontSize(context).subNormalSize, color: AppColor().dangerColor.withOpacity(.8), fontWeight: FontWeight.w700),
                      outsideTextStyle: TextStyle(fontSize: AppFontSize(context).subNormalSize, color: AppColor().secondaryText.withOpacity(.6), fontWeight: FontWeight.w500),
                      selectedDecoration: BoxDecoration(color: AppColor().primaryColor, shape: BoxShape.circle),
                      selectedTextStyle: TextStyle(fontSize: AppFontSize(context).subNormalSize, color: AppColor().lightCard, fontWeight: FontWeight.bold),
                      todayDecoration: BoxDecoration(color: AppColor().primaryColor.withOpacity(0.5), shape: BoxShape.circle),
                      todayTextStyle: TextStyle(fontSize: AppFontSize(context).subNormalSize, color: AppColor().lightCard, fontWeight: FontWeight.bold),
                    ),
                    onDaySelected: (selectedDay, focusedDay) {
                      _studentAttendanceCon.selectedDate.value = selectedDay;
                      _studentAttendanceCon.fetchParentAttendance(selectedChild?.studentId ?? '');
                    },
                  );
                })
              ],
            ),
          ),
          _buildHeader(context, locale.toString()),

          // 2. The Attendance List
          Obx(() {
            final data = _studentAttendanceCon.studentAttendance.value.data;
            final statusCode = _studentAttendanceCon.studentAttendance.value.code;
            final isLoading = _studentAttendanceCon.isLoading.value;

            if (isLoading && data == null) return Expanded(child: loadingWidget(context));
            if (statusCode != 200 || data == null || data.isEmpty) return Expanded(child: noDataWidget(context));

            return Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final item = data[index];
                  return _buildModernClassCard(item);
                },
              ),
            );
          })
        ],
      ),
    );
  }

  // ========================
  // HEADER WITH DATE PICKER
  // ========================
  Widget _buildHeader(BuildContext context, String locale) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'todays_attendance'.tr, // Today's Attendance
            style: TextStyle(
              fontFamily: AppFontStyle().fontBold,
              fontSize: AppFontSize(context).descriptionLargeSize,
            ),
          ),
          const SizedBox(height: 4),
          Obx(() {
            return Row(
              children: [
                const SizedBox(width: 7),
                Text(
                  DateFormat.yMMMMEEEEd(locale.toString()).format(_studentAttendanceCon.selectedDate.value),
                  style: TextStyle(
                    color: AppColor().secondaryText,
                    fontFamily: AppFontStyle().fontRegular,
                    fontSize: AppFontSize(context).subNormalSize,
                  ),
                ),
                const SizedBox(width: 4),
              ],
            );
          })
        ],
      ),
    );
  }

  // ========================
  // MODERN CLASS CARD
  // ========================
  Widget _buildModernClassCard(Data item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppTheme().cardTheme,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColor().primaryColor.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
            child: Row(
              children: [
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: AppColor().primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(Icons.school_rounded, color: AppColor().primaryColor),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.className ?? '',
                        style: TextStyle(
                          fontFamily: AppFontStyle().fontMedium,
                          fontSize: AppFontSize(context).descriptionLargeSize,
                          color: AppTheme().textTheme,
                        ),
                      ),
                      Text(
                        item.mainProgramName ?? '',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                          fontFamily: AppFontStyle().fontRegular,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Bottom Section: Summary & Action
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColor().secondaryColor.withOpacity(0.03), // Subtle background
              border: Border(top: BorderSide(color: AppTheme().borderTheme, width: 0.5)),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 1. Total Attendance Summary
                Row(
                  children: [
                    // 1. Dynamic Status Icon
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: _getStatusColor(item.status).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _getStatusIcon(item.status),
                        color: _getStatusColor(item.status),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 8),

                    // 2. Dynamic Status Label
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontFamily: AppFontStyle().fontRegular,
                          fontSize: 13,
                          color: AppColor().secondaryText,
                        ),
                        children: [
                          TextSpan(
                              text: "${"status".tr}: ",
                              style: TextStyle(
                                fontSize: AppFontSize(context).normalTextSize,
                                fontFamily: AppFontStyle().fontRegular,
                                color: AppColor().secondaryText,
                              )),
                          TextSpan(
                            text: _getStatusLabel(item.status),
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontBold,
                              color: _getStatusColor(item.status),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // // 2. View Detail Button
                InkWell(
                  onTap: () {
                    _studentAttendanceCon.selectedClassId.value = item.classId ?? '';
                    _studentAttendanceCon.selectedClassName.value = item.className ?? '';
                    _studentAttendanceCon.selectedClassProgram.value = item.mainProgramName ?? '';
                    Get.toNamed('/parent/attendance/report');
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColor().primaryColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'view_detail'.tr, // View Detail in Khmer
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: AppFontSize(context).normalTextSize,
                            fontFamily: AppFontStyle().fontMedium,
                            letterSpacing: 0,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 14),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
