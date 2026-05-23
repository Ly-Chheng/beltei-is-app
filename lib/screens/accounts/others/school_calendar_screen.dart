import 'package:beltei_is_app/controllers/accounts/others/school_calendar_controller.dart';
import 'package:beltei_is_app/models/accounts/others/school_calendar_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';

class SchoolCalendarScreen extends StatefulWidget {
  const SchoolCalendarScreen({super.key});

  @override
  State<SchoolCalendarScreen> createState() => _SchoolCalendarScreenState();
}

class _SchoolCalendarScreenState extends State<SchoolCalendarScreen> {
  final schoolCalendar = Get.put(SchoolCalendarController());

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay = DateTime.now();
  var ismonth = true.obs;

  @override
  void initState() {
    super.initState();
    schoolCalendar.fetchSchoolCalendar();
  }

  // Helper to filter events for the list below
  List<Data> _getEventsForVisibleMonth(DateTime focusedMonth) {
    final list = schoolCalendar.schoolCalendar.value.data ?? [];
    return list.where((element) {
      if (element.date == null) return false;
      try {
        DateTime eventDate = DateTime.parse(element.date!);
        return eventDate.month == focusedMonth.month && eventDate.year == focusedMonth.year;
      } catch (e) {
        return false;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'calendar'.tr, context: context),
      body: Column(
        children: [
          Obx(() {
            final calendarData = schoolCalendar.schoolCalendar.value.data ?? [];

            return Container(
              padding: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppTheme().cardTheme,
                      AppTheme().backgroundTheme,
                    ],
                    stops: [0.6, 1.0],
                  )),
              child: Stack(
                children: [
                  TableCalendar(
                    locale: Get.locale?.languageCode == 'km' ? 'km_KH' : 'en_US',
                    firstDay: DateTime.utc(2025, 1, 1),
                    lastDay: DateTime.utc(2030, 12, 31),
                    focusedDay: _focusedDay,
                    selectedDayPredicate: (day) => isSameDay(day, _selectedDay),
                    calendarFormat: ismonth.value ? CalendarFormat.month : CalendarFormat.week,
                    onPageChanged: (focusedDay) {
                      schoolCalendar.month.value = focusedDay.month;
                      schoolCalendar.year.value = focusedDay.year;
                      schoolCalendar.fetchSchoolCalendar();
                      setState(() {
                        _focusedDay = focusedDay;
                      });
                    },
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        _selectedDay = selectedDay;
                        _focusedDay = focusedDay;
                      });
                    },
                    calendarBuilders: CalendarBuilders(
                      markerBuilder: (context, day, events) {
                        final dateString = DateFormat('yyyy-MM-dd').format(day);
                        bool hasEvent = calendarData.any((element) => element.date == dateString && (element.events?.isNotEmpty ?? false));

                        if (hasEvent) {
                          return Positioned(
                            bottom: 4,
                            child: Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(color: AppColor().warningColor, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1)),
                            ),
                          );
                        }
                        return null;
                      },
                    ),
                    daysOfWeekHeight: 25,
                    rowHeight: 48,
                    headerStyle: HeaderStyle(
                      leftChevronVisible: false,
                      rightChevronVisible: false,
                      formatButtonVisible: false,
                      titleCentered: false,
                      headerPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      titleTextStyle: TextStyle(
                        color: AppColor().primaryColor,
                        fontSize: AppFontSize(context).descriptionLargeSize,
                        fontFamily: AppFontStyle().fontBold,
                      ),
                    ),
                    daysOfWeekStyle: DaysOfWeekStyle(
                      weekdayStyle: TextStyle(fontFamily: AppFontStyle().fontMedium, fontSize: AppFontSize(context).subNormalSize, color: AppColor().secondaryText),
                      weekendStyle: TextStyle(fontFamily: AppFontStyle().fontMedium, fontSize: AppFontSize(context).subNormalSize, color: AppColor().dangerColor),
                    ),
                    calendarStyle: CalendarStyle(
                      tablePadding: const EdgeInsets.symmetric(horizontal: 10),
                      defaultTextStyle: TextStyle(fontSize: AppFontSize(context).subNormalSize, color: AppTheme().textTheme, fontWeight: FontWeight.w600),
                      weekendTextStyle: TextStyle(fontSize: AppFontSize(context).subNormalSize, color: AppColor().dangerColor, fontWeight: FontWeight.w600),
                      outsideTextStyle: TextStyle(fontSize: AppFontSize(context).subNormalSize, color: AppColor().secondaryText.withOpacity(.4)),
                      selectedDecoration: BoxDecoration(color: AppColor().secondaryColor, shape: BoxShape.rectangle, borderRadius: BorderRadius.circular(10)),
                      todayDecoration: BoxDecoration(color: AppColor().secondaryColor.withOpacity(0.2), shape: BoxShape.rectangle, borderRadius: BorderRadius.circular(10)),
                      todayTextStyle: TextStyle(color: AppColor().secondaryColor, fontWeight: FontWeight.bold),
                      defaultDecoration: BoxDecoration(shape: BoxShape.rectangle, borderRadius: BorderRadius.circular(10)),
                      weekendDecoration: BoxDecoration(shape: BoxShape.rectangle, borderRadius: BorderRadius.circular(10)),
                      outsideDecoration: const BoxDecoration(shape: BoxShape.rectangle),
                    ),
                  ),
                  
                  // Expand/Collapse toggle button
                  Positioned(
                    top: 15,
                    right: 16,
                    child: GestureDetector(
                      onTap: () => ismonth.value = !ismonth.value,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColor().secondaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Icon(ismonth.value ? Icons.expand_less : Icons.expand_more, size: 18, color: AppColor().secondaryColor),
                            const SizedBox(width: 4),
                            Text(
                              ismonth.value ? "week".tr : "month".tr,
                              style: TextStyle(
                                color: AppColor().secondaryColor,
                                fontFamily: AppFontStyle().fontMedium,
                                fontSize: AppFontSize(context).subNormalSize,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),

          // MONTHLY EVENTS LIST
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: Obx(() {
                final monthEvents = _getEventsForVisibleMonth(_focusedDay);

                return monthEvents.isEmpty
                    ? noDataWidget(context)
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 20),
                        itemCount: monthEvents.length,
                        itemBuilder: (context, index) {
                          final dayData = monthEvents[index];
                          final date = DateTime.parse(dayData.date!);

                          return Column(
                            children: (dayData.events ?? [])
                                .map((e) => EventTile(
                                      day: DateFormat('dd').format(date),
                                      month: DateFormat('MMM').format(date),
                                      title: e.title ?? "",
                                      isSelected: isSameDay(date, _selectedDay),
                                    ))
                                .toList(),
                          );
                        },
                      );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class EventTile extends StatelessWidget {
  final String day, month, title;
  final bool isSelected;
  const EventTile({super.key, required this.day, required this.month, required this.title, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 55,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? AppColor().secondaryColor : AppTheme().cardTheme,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isSelected ? AppColor().secondaryColor : AppColor().secondaryText.withOpacity(0.1)),
            ),
            child: Column(
              children: [
                Text(day, style: TextStyle(fontSize: AppFontSize(context).subTitleSize, fontWeight: FontWeight.bold, color: isSelected ? Colors.white : AppTheme().textTheme)),
                Text(month, style: TextStyle(fontSize: 11, color: isSelected ? Colors.white70 : AppColor().secondaryText)),
              ],
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme().cardTheme,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                title,
                style: TextStyle(
                  fontSize: AppFontSize(context).normalTextSize,
                  color: AppTheme().textTheme,
                  fontFamily: AppFontStyle().fontRegular,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
