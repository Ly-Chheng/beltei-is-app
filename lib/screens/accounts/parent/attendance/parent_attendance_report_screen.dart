import 'package:beltei_is_app/controllers/accounts/student/attendance/student_attendance_controller.dart';
import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class ParentAttendanceReportScreen extends StatefulWidget {
  const ParentAttendanceReportScreen({super.key});

  @override
  State<ParentAttendanceReportScreen> createState() => _ParentAttendanceReportScreenState();
}

class _ParentAttendanceReportScreenState extends State<ParentAttendanceReportScreen> {
  final _studentAttendanceCon = Get.put(StudentAttendanceController());
  final globalCon = Get.put(GlobalController());

  @override
  void initState() {
    super.initState();
    _studentAttendanceCon.fetchParentAttendanceReport(globalCon.studentId.value, _studentAttendanceCon.selectedClassId.value);
  }

  void _showTableCalendar(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 40),
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          decoration: BoxDecoration(
            color: AppTheme().cardTheme,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle for the bottom sheet
              Container(
                margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              // Table Calendar
              Obx(() {
                return TableCalendar(
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  focusedDay: _studentAttendanceCon.selectedDate.value,
                  currentDay: DateTime.now(),
                  selectedDayPredicate: (day) => isSameDay(day, _studentAttendanceCon.selectedDate.value),
                  // Format for Khmer/English/Chinese (uses Get.locale)
                  locale: Get.locale == const Locale('km', 'KM')
                      ? 'km_KH'
                      : Get.locale == const Locale('en', 'US')
                          ? 'en_US'
                          : 'zh_CN',

                  calendarFormat: CalendarFormat.month,
                  daysOfWeekHeight: 50,
                  rowHeight: 45,
                  headerStyle: HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: false,
                    titleTextStyle: TextStyle(
                      color: AppTheme().textTheme,
                      fontSize: AppFontSize(context).descriptionLargeSize,
                      fontFamily: AppFontStyle().fontMedium,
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
                    Navigator.pop(context);
                    _studentAttendanceCon.fetchParentAttendanceReport(globalCon.studentId.value, _studentAttendanceCon.selectedClassId.value);
                  },
                );
              })
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Initialize your custom style classes
    final fontStyle = AppFontStyle();
    final fontSize = AppFontSize(context);
    final theme = AppTheme();
    final colors = AppColor();
    final locale = Get.locale == const Locale('cn', 'CN') ? Locale('zh', 'CN') : Get.locale;

    return Scaffold(
      appBar: customAppBar(title: 'attendance_report'.tr, context: context),
      body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Obx(() {
            final data = _studentAttendanceCon.studentAttendanceReport.value.data;

            if (data == null) return loadingWidget(context);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildReportTypeSelector(theme, colors, fontStyle, fontSize),
                const SizedBox(height: 20),
                // 1. Class Name
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _studentAttendanceCon.selectedClassName.value,
                          style: TextStyle(
                            fontFamily: fontStyle.fontMedium,
                            fontSize: fontSize.descriptionLargeSize,
                            color: theme.textTheme,
                          ),
                        ),
                        Text(
                          _studentAttendanceCon.selectedClassProgram.value,
                          style: TextStyle(
                            fontFamily: fontStyle.fontRegular,
                            fontSize: fontSize.subNormalSize,
                            color: colors.secondaryText,
                          ),
                        ),
                      ],
                    ),
                    // date picker
                    if (_studentAttendanceCon.reportType.value != "yearly")
                      Obx(() {
                        return GestureDetector(
                          onTap: () => _showTableCalendar(context),
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(16, 4, 10, 4),
                            decoration: BoxDecoration(
                              color: AppColor().secondaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColor().secondaryColor.withOpacity(.1), width: 1),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.calendar_month, color: AppColor().secondaryColor, size: 18),
                                const SizedBox(width: 7),
                                Text(
                                  DateFormat.yMMMM(locale.toString()).format(_studentAttendanceCon.selectedDate.value),
                                  style: TextStyle(
                                    color: AppColor().secondaryColor,
                                    fontFamily: AppFontStyle().fontRegular,
                                    fontSize: AppFontSize(context).subNormalSize + 1,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(Icons.arrow_drop_down_rounded, color: AppColor().secondaryColor, size: 24),
                              ],
                            ),
                          ),
                        );
                      }),
                  ],
                ),
                const SizedBox(height: 20),
                Container(child: _buildSummarySection(present: data.attend ?? '0', absent: data.absent ?? '0', late: data.late ?? '0', permission: data.permission ?? '0')),
                const SizedBox(height: 15),
                Expanded(
                  child: _studentAttendanceCon.reportType.value == "yearly" ? _buildYearlyAttendanceList(theme, fontStyle, fontSize, colors) : _buildAttendanceList(theme, fontStyle, fontSize, colors),
                ),
              ],
            );
          })),
    );
  }

  Widget _buildReportTypeSelector(AppTheme theme, AppColor colors, AppFontStyle fontStyle, AppFontSize fontSize) {
    return Row(
      children: [
        _navItem("monthly".tr, 'monthly', theme, colors, fontStyle, fontSize),
        const SizedBox(width: 16),
        _navItem("yearly".tr, 'yearly', theme, colors, fontStyle, fontSize),
      ],
    );
  }

  Widget _navItem(String title, String type, AppTheme theme, AppColor colors, AppFontStyle fontStyle, AppFontSize fontSize) {
    bool isSelected = _studentAttendanceCon.reportType.value == type;
    return GestureDetector(
      onTap: () {
        _studentAttendanceCon.reportType.value = type;
        _studentAttendanceCon.fetchParentAttendanceReport(globalCon.studentId.value, _studentAttendanceCon.selectedClassId.value);
      },
      child: Container(
        padding: const EdgeInsets.fromLTRB(0, 5, 0, 8),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: isSelected ? colors.secondaryColor : Colors.transparent, width: 2)),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontFamily: isSelected ? fontStyle.fontBold : fontStyle.fontRegular,
              fontSize: fontSize.normalTextSize,
              color: isSelected ? colors.secondaryColor : theme.textTheme.withOpacity(0.6),
              letterSpacing: 0,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummarySection({
    required String present,
    required String absent,
    required String late,
    required String permission,
  }) {
    return Row(
      children: [
        _statCard("present", present),
        const SizedBox(width: 5),
        _statCard("absent", absent),
        const SizedBox(width: 5),
        _statCard("late", late),
        const SizedBox(width: 5),
        _statCard("permission", permission),
      ],
    );
  }

  Widget _statCard(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: _getStatusColor(label).withOpacity(0.05),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _getStatusColor(label).withOpacity(0.05)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontFamily: AppFontStyle().fontBold,
                fontSize: AppFontSize(context).titleSize,
                color: _getStatusColor(label),
              ),
            ),
            Text(
              label.tr,
              style: TextStyle(
                fontFamily: AppFontStyle().fontRegular,
                fontSize: AppFontSize(context).smallSize,
                color: AppTheme().textTheme.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ========================
  // ATTENDANCE LIST
  // ========================
  Widget _buildAttendanceList(
    AppTheme theme,
    AppFontStyle fontStyle,
    AppFontSize fontSize,
    AppColor colors,
  ) {
    return Obx(() {
      final data = _studentAttendanceCon.studentAttendanceReport.value.data;
      final statusCode = _studentAttendanceCon.studentAttendanceReport.value.code;
      final isLoading = _studentAttendanceCon.isLoading.value;

      if (isLoading && data == null && data!.attendants == null) return loadingWidget(context);
      if (statusCode != 200 || data == null || data.attendants == null || data.attendants!.isEmpty) return noDataWidget(context);
      return Container(
        margin: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        decoration: BoxDecoration(
          color: theme.cardTheme,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            // Table Header
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
              decoration: BoxDecoration(
                color: theme.cardTheme,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                border: Border(bottom: BorderSide(color: theme.borderTheme, width: 1)),
              ),
              child: Row(
                children: [
                  Expanded(flex: 1, child: _headerText("date", fontStyle, fontSize, colors)),
                  Expanded(flex: 1, child: _headerText("time_in", fontStyle, fontSize, colors)),
                  Expanded(flex: 1, child: _headerText("time_out", fontStyle, fontSize, colors)),
                  Expanded(flex: 1, child: _headerText("status", fontStyle, fontSize, colors)),
                ],
              ),
            ),

            // Table Body
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => _studentAttendanceCon.fetchParentAttendanceReport(globalCon.studentId.value, _studentAttendanceCon.selectedClassId.value),
                backgroundColor: AppColor().primaryColor,
                color: AppColor().lightCard,
                strokeWidth: 3,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: data.attendants?.length,
                  itemBuilder: (context, index) {
                    final item = data.attendants?[index];
                    final bool isEven = index % 2 == 0;
                    final Color rowBgColor = isEven ? theme.cardTheme : colors.secondaryText.withOpacity(0.05);
                    final Color statusColor = _getStatusColor(item?.status ?? '');

                    return Container(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      decoration: BoxDecoration(
                        color: rowBgColor,
                        border: Border(bottom: BorderSide(color: theme.borderTheme, width: 0.5)),
                      ),
                      child: Row(
                        children: [
                          Expanded(flex: 1, child: _rowDataText(item?.date ?? '-', fontStyle, fontSize, theme, false)),
                          Expanded(flex: 1, child: _rowDataText(item?.timeIn ?? '-', fontStyle, fontSize, theme, true)),
                          Expanded(flex: 1, child: _rowDataText(item?.timeOut ?? '-', fontStyle, fontSize, theme, true)),
                          Expanded(flex: 1, child: _statusBadge(item?.status ?? '', fontStyle, fontSize, statusColor)),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  // ========================
  // YEARLY ATTENDANCE
  // ========================
  Widget _buildYearlyAttendanceList(AppTheme theme, AppFontStyle fontStyle, AppFontSize fontSize, AppColor colors) {
    final data = _studentAttendanceCon.studentAttendanceReport.value.data;

    double attend = double.tryParse(data?.attend ?? "0") ?? 0;
    double permission = double.tryParse(data?.permission ?? "0") ?? 0;
    double absent = double.tryParse(data?.absent ?? "0") ?? 0;
    double lateCount = double.tryParse(data?.late ?? "0") ?? 0;

    return Obx(() {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 1. Chart Section
          Container(
            height: 220,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // The Pie Chart
                Expanded(
                  flex: 5,
                  child: PieChart(
                    PieChartData(
                      startDegreeOffset: 270,
                      sectionsSpace: 0,
                      centerSpaceRadius: 45,
                      sections: [
                        _buildSection(attend, AppColor().successColor, "Attend"),
                        _buildSection(absent, AppColor().dangerColor, "Abs"),
                        _buildSection(lateCount, AppColor().warningColor, "Late"),
                        _buildSection(permission, AppColor().secondaryColor, "Permission"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          // Summary Section
          Column(
            children: [
              _buildSimpleRow("present".tr, attend, Colors.green, fontStyle, fontSize, colors),
              _buildSimpleRow("absent".tr, absent, Colors.red, fontStyle, fontSize, colors),
              _buildSimpleRow("late".tr, lateCount, Colors.orange, fontStyle, fontSize, colors),
              _buildSimpleRow("permission".tr, permission, Colors.blue, fontStyle, fontSize, colors),
            ],
          ),
          const SizedBox(height: 25),
        ],
      );
    });
  }

  // ========================
  // YEARLY SUMMARY
  // ========================
  Widget _buildSimpleRow(String label, double value, Color color, AppFontStyle fontStyle, AppFontSize fontSize, AppColor colors) {
    // Calculate percentage
    double total =
        (double.tryParse(_studentAttendanceCon.studentAttendanceReport.value.data?.attend ?? "0") ?? 0) + (double.tryParse(_studentAttendanceCon.studentAttendanceReport.value.data?.permission ?? "0") ?? 0) + (double.tryParse(_studentAttendanceCon.studentAttendanceReport.value.data?.absent ?? "0") ?? 0) + (double.tryParse(_studentAttendanceCon.studentAttendanceReport.value.data?.late ?? "0") ?? 0);

    String percent = total > 0 ? "${((value / total) * 100).toStringAsFixed(1)}%" : "0%";

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Label and Color Dot
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 10),
              Text(
                label,
                style: TextStyle(
                  fontFamily: fontStyle.fontMedium,
                  fontSize: fontSize.normalTextSize,
                  color: AppTheme().textTheme,
                ),
              ),
            ],
          ),

          // Value and Percentage
          Row(
            children: [
              Text(
                value.toInt().toString(),
                style: TextStyle(
                  fontFamily: fontStyle.fontBold,
                  fontSize: fontSize.normalTextSize,
                  color: AppTheme().textTheme,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                "($percent)",
                style: TextStyle(
                  fontFamily: fontStyle.fontRegular,
                  fontSize: fontSize.subNormalSize,
                  color: colors.secondaryText,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ========================
  // YEARLY PIE CHART
  // ========================
  PieChartSectionData _buildSection(double value, Color color, String title) {
    return PieChartSectionData(
      color: color,
      value: value == 0 ? 0.001 : value,
      radius: 50,
      titleStyle: const TextStyle(
        fontSize: 0,
        fontWeight: FontWeight.bold,
        color: Colors.transparent,
      ),
    );
  }

  // ========================
  // HEADER TEXT
  // ========================
  Widget _headerText(String label, AppFontStyle fontStyle, AppFontSize fontSize, AppColor colors) {
    return Text(
      label.tr,
      style: TextStyle(
        fontFamily: fontStyle.fontBold,
        fontSize: fontSize.normalTextSize - 1,
        color: AppTheme().textTheme,
        letterSpacing: 0,
      ),
      textAlign: TextAlign.center,
    );
  }

  // ========================
  // ROW DATA TEXT
  // ========================
  Widget _rowDataText(String label, AppFontStyle fontStyle, AppFontSize fontSize, AppTheme theme, bool isTime) {
    return Text(
      label.tr,
      style: TextStyle(
        fontFamily: fontStyle.fontRegular,
        fontSize: fontSize.subNormalSize,
        color: isTime ? AppColor().secondaryColor : theme.textTheme.withOpacity(.7),
        letterSpacing: 0,
      ),
      textAlign: TextAlign.center,
    );
  }

  // ========================
  // STATUS BADGE
  // ========================
  Widget _statusBadge(String status, AppFontStyle fontStyle, AppFontSize fontSize, Color colors) {
    return Container(
      padding: const EdgeInsets.fromLTRB(6, 2, 6, 2),
      decoration: BoxDecoration(
        color: _getStatusColor(status).withOpacity(0.2),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        _getStatusLabel(status),
        style: TextStyle(
          color: AppTheme().textTheme,
          fontFamily: AppFontStyle().fontRegular,
          fontSize: AppFontSize(context).subNormalSize + 1,
          letterSpacing: 0,
        ),
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  // ========================
  // HELPER FOR STATUS COLOR
  // ========================
  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'present':
        return AppColor().successColor;
      case 'permission':
        return AppColor().secondaryColor;
      case 'late':
        return AppColor().warningColor;
      case 'absent':
        return AppColor().dangerColor;
      default:
        return AppColor().secondaryText;
    }
  }

  // ========================
  // HELPER FOR STATUS LABEL
  // ========================
  String _getStatusLabel(String? status) {
    switch (status?.toLowerCase()) {
      case 'present':
        return "present".tr; // Present
      case 'late':
        return "late".tr; // Late
      case 'absent':
        return "absent".tr; // Absent
      case 'permission':
        return "permission".tr; // Permission
      default:
        return "no_attendance".tr; // N/A / Pending
    }
  }
}
