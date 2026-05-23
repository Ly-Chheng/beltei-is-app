import 'package:beltei_is_app/controllers/accounts/student/classSchedule/student_class_schedule_controller.dart';
import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/models/accounts/student/classSchedule/student_class_schedule_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart' hide Data;
import 'package:table_calendar/table_calendar.dart';

class ParentClassScheduleScreen extends StatefulWidget {
  const ParentClassScheduleScreen({super.key});

  @override
  State<ParentClassScheduleScreen> createState() => _ParentClassScheduleScreenState();
}

class _ParentClassScheduleScreenState extends State<ParentClassScheduleScreen> {
  final stuClassScheduleCon = Get.put(StudentClassScheduleController());
  final globalCon = Get.put(GlobalController());

  @override
  void initState() {
    super.initState();
    final accountId = GetStorage().read('accountId');
    if (accountId == 0) {
      stuClassScheduleCon.fetchStudentClassSchedule(indexDay: 1, classId: globalCon.classId.value);
    } else {
      stuClassScheduleCon.fetchParentClassSchedule(indexDay: 1, classId: globalCon.classId.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: "${'class_schedule'.tr} - ${globalCon.className.value}", context: context),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Static Date Header
          // 1. Header with Current Date
          Container(
            color: AppTheme().cardTheme,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Table Calendar
                Obx(() {
                  return TableCalendar(
                    availableGestures: AvailableGestures.none,
                    firstDay: DateTime.utc(2020, 1, 1),
                    lastDay: DateTime.utc(2030, 12, 31),
                    focusedDay: stuClassScheduleCon.selectedDate.value,
                    currentDay: DateTime.now(),
                    selectedDayPredicate: (day) => isSameDay(day, stuClassScheduleCon.selectedDate.value),
                    locale: Get.locale == const Locale('km', 'KM')
                        ? 'km_KH'
                        : Get.locale == const Locale('en', 'US')
                            ? 'en_US'
                            : 'zh_CN',
                    calendarFormat: CalendarFormat.week,
                    daysOfWeekHeight: 20,
                    rowHeight: 45,
                    headerStyle: HeaderStyle(
                      leftChevronVisible: false,
                      rightChevronVisible: false,
                      formatButtonVisible: false,
                      titleCentered: false,
                      headerPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      titleTextStyle: TextStyle(
                        color: AppColor().primaryColor,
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
                      tablePadding: const EdgeInsets.symmetric(horizontal: 10),
                      defaultTextStyle: TextStyle(fontSize: AppFontSize(context).subNormalSize, color: AppTheme().textTheme.withOpacity(.8), fontWeight: FontWeight.w700),
                      weekendTextStyle: TextStyle(fontSize: AppFontSize(context).subNormalSize, color: AppColor().dangerColor.withOpacity(.8), fontWeight: FontWeight.w700),
                      outsideTextStyle: TextStyle(fontSize: AppFontSize(context).subNormalSize, color: AppColor().secondaryText.withOpacity(.6), fontWeight: FontWeight.w500),
                      selectedDecoration: BoxDecoration(color: AppColor().primaryColor, shape: BoxShape.circle),
                      selectedTextStyle: TextStyle(fontSize: AppFontSize(context).subNormalSize, color: AppColor().lightCard, fontWeight: FontWeight.bold),
                      todayDecoration: BoxDecoration(color: AppColor().primaryColor.withOpacity(0.5), shape: BoxShape.circle),
                      todayTextStyle: TextStyle(fontSize: AppFontSize(context).subNormalSize, color: AppColor().lightCard, fontWeight: FontWeight.bold),
                    ),
                    onDaySelected: (selectedDay, focusedDay) {
                      stuClassScheduleCon.selectedDate.value = selectedDay;
                      int dayIndex = selectedDay.weekday;
                      stuClassScheduleCon.fetchStudentClassSchedule(classId: globalCon.classId.value, indexDay: dayIndex);
                    },
                  );
                })
              ],
            ),
          ),
          const SizedBox(height: 20),

          Expanded(child: Obx(() {
            final data = stuClassScheduleCon.studentClassSchedule.value.data;
            final statusCode = stuClassScheduleCon.studentClassSchedule.value.code;
            final isLoading = stuClassScheduleCon.isLoading.value;

            if (isLoading && data == null) return loadingWidget(context);
            if (statusCode != 200 || data == null || data.isEmpty) return noDataWidget(context);

            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index];
                final isLast = index == data.length - 1;
                return _buildTimelineItem(item, isLast);
              },
            );
          }))
        ],
      ),
    );
  }

  Widget _buildTimelineItem(Data item, bool isLast) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline Navigation
          SizedBox(
            width: 55,
            child: Column(
              children: [
                const SizedBox(height: 18),
                Text(
                  item.from!,
                  style: TextStyle(
                    color: AppTheme().textTheme,
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontBold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.to!,
                  style: TextStyle(
                    color: AppColor().secondaryText,
                    fontSize: AppFontSize(context).subNormalSize,
                    fontFamily: AppFontStyle().fontRegular,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 15),

          // Schedule Details Card
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme().cardTheme,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6C5CE7).withOpacity(0.04),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
                border: Border.all(color: Colors.blue.withOpacity(0.05)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.subjectName!,
                    style: TextStyle(
                      color: AppTheme().textTheme,
                      fontSize: AppFontSize(context).normalTextSize + 1,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 10,
                        backgroundColor: AppColor().secondaryColor.withOpacity(.2),
                        child: Icon(
                          Icons.person,
                          size: 12,
                          color: AppColor().secondaryColor,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item.teacherName!,
                        style: TextStyle(
                          color: AppColor().secondaryText,
                          fontSize: AppFontSize(context).subNormalSize,
                          fontFamily: AppFontStyle().fontRegular,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Duration Pill
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColor().secondaryColor.withOpacity(.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.timer_outlined, size: 14, color: Colors.blue[600]),
                        const SizedBox(width: 4),
                        Text(
                          item.duration!,
                          style: TextStyle(
                            color: Colors.blue[800],
                            fontWeight: FontWeight.w600,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
