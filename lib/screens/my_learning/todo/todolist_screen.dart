import 'dart:async';
import 'package:beltei_is_app/controllers/my_learning/todo/categories/todo_category_controller.dart';
import 'package:beltei_is_app/controllers/my_learning/todo/task/create_todolist_controller.dart';
import 'package:beltei_is_app/controllers/my_learning/todo/task/delete_todolist_controller.dart';
import 'package:beltei_is_app/controllers/my_learning/todo/task/todolist_controller.dart';
import 'package:beltei_is_app/controllers/my_learning/todo/task/update_todolist_controller.dart';
import 'package:beltei_is_app/models/my_learning/todo/todo_category_model.dart';
import 'package:beltei_is_app/screens/my_learning/todo/categories_todo_screen.dart';
import 'package:beltei_is_app/services/notification_service.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:table_calendar/table_calendar.dart';

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  Timer? _alertTimer;
  // declare for manage date
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();

  // Get the player_id from local storage
  final playerId = GetStorage().read('playerId');

  // Call the controllers
  final todolistController = Get.put(TodolistController());
  final todoCategoryController = Get.put(TodoCategoryController());

  @override
  void initState() {
    super.initState();
    todolistController.fetchTodolist(context);
    todoCategoryController.fetchTodoCategory(context);
  }

  @override
  void dispose() {
    _alertTimer?.cancel();
    super.dispose();
  }

  // CONVERT API TASKS
  List<Map<String, dynamic>> _getTasksForDay(DateTime day) {
    final data = todolistController.todolist.value.data;

    if (data == null || data.isEmpty) return [];

    for (var entry in data) {
      try {
        // Parse API date (dd-MM-yyyy) to DateTime
        List<String> parts = entry.date!.split('-');
        DateTime entryDate = DateTime(
          int.parse(parts[2]), // year
          int.parse(parts[1]), // month
          int.parse(parts[0]), // day
        );

        // Check if the entry date matches the selected day
        if (entryDate.year == day.year && entryDate.month == day.month && entryDate.day == day.day) {
          // Map API tasks to UI-compatible format
          return entry.tasks!
              .map((task) => {
                    'id': task.id,
                    'title': task.title,
                    'category': task.category,
                    'time': task.time,
                    'isCompleted': task.status == 1,
                    'date': entryDate,
                    'color': _hexToColor(task.color),
                    'description': task.description,
                    'alert': task.alert,
                    'category_id': task.categoryId,
                  })
              .toList();
        }
      } catch (e) {
        // print('Error parsing date or mapping tasks: $e');
        // Continue to next entry if parsing fails
      }
    }

    return [];
  }

  // COVERT AND FORMART TIME
  TimeOfDay parseTime(String timeString) {
    final format = DateFormat.Hm();
    final dateTime = format.parse(timeString);
    return TimeOfDay.fromDateTime(dateTime);
  }

  // CONVERT HEX COLOR TO COLOR
  Color _hexToColor(String? hexString) {
    if (hexString == null || hexString.isEmpty) {
      return Colors.grey;
    }
    try {
      final buffer = StringBuffer();
      if (hexString.length == 7) {
        buffer.write('FF');
        buffer.write(hexString.replaceFirst('#', ''));
      } else if (hexString.length == 9) {
        buffer.write(hexString.replaceFirst('#', ''));
      }
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (e) {
      // print('Error parsing color $hexString: $e');
      return Colors.grey;
    }
  }

  // FUNCTION TO REFRESH THE TODOLIST
  Future<void> refresh() async {
    await Future.delayed(Duration(seconds: 1));
    await todolistController.fetchTodolist(context);
    await todoCategoryController.fetchTodoCategory(context);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        // APP BAR SECTION
        appBar: AppBar(
          backgroundColor: AppColor().primaryColor,
          automaticallyImplyLeading: true,
          scrolledUnderElevation: 0,
          centerTitle: false,
          title: Text(
            'todo'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).titleSize,
              fontFamily: AppFontStyle().fontMedium,
              color: AppColor().lightCard,
            ),
          ),
          iconTheme: IconThemeData(color: AppColor().lightCard),
          actions: [
            Obx(() {
              final data = todoCategoryController.todoCategory.value.data;
              return IconButton(
                onPressed: () {
                  if (data == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: AppColor().darkBorder,
                        content: Row(
                          children: [
                            Icon(Icons.category, color: AppColor().lightCard),
                            SizedBox(width: 20),
                            Expanded(
                              child: Text(
                                'please_create_category'.tr,
                                style: TextStyle(
                                  fontSize: AppFontSize(context).normalTextSize,
                                  fontFamily: AppFontStyle().fontMedium,
                                  color: AppColor().lightCard,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Get.to(() => CategoriesTodoScreen()),
                              child: Text(
                                'create'.tr,
                                style: TextStyle(
                                  fontSize: AppFontSize(context).normalTextSize,
                                  fontFamily: AppFontStyle().fontRegular,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColor().lightCard,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        duration: Duration(seconds: 3),
                      ),
                    );
                  }
                  createTodoTask(context, data, 0, 0, '', '', DateTime.now(), TimeOfDay.now(), 0);
                },
                icon: Icon(Icons.add),
              );
            }),
            Padding(
              padding: const EdgeInsets.only(right: 15.0),
              child: IconButton(
                // padding: EdgeInsets.only(right: 30),
                icon: Icon(Icons.category_outlined),
                onPressed: () {
                  Get.to(() => CategoriesTodoScreen());
                },
              ),
            ),
          ],
        ),

        // BODY SECTION
        body: Obx(() {
          final data = todolistController.todolist.value.data;
          final categories = todoCategoryController.todoCategory.value.data;
          return Column(
            children: [
              // Table Calendar
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 0),
                child: TableCalendar(
                  firstDay: DateTime.utc(2025, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) {
                    return isSameDay(day, _selectedDay);
                  },
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  calendarFormat: CalendarFormat.week,
                  headerStyle: HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                    titleTextStyle: TextStyle(
                      color: AppTheme().textTheme,
                      fontSize: AppFontSize(context).subTitleSize,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                    leftChevronIcon: Icon(Icons.chevron_left, color: AppTheme().textTheme),
                    rightChevronIcon: Icon(Icons.chevron_right, color: AppTheme().textTheme),
                  ),
                  daysOfWeekStyle: DaysOfWeekStyle(
                    weekdayStyle: TextStyle(
                      fontFamily: AppFontStyle().fontMedium,
                      fontSize: AppFontSize(context).subNormalSize,
                      color: AppColor().secondaryText,
                    ),
                    weekendStyle: TextStyle(
                      fontFamily: AppFontStyle().fontMedium,
                      fontSize: AppFontSize(context).subNormalSize,
                      color: AppColor().secondaryText,
                    ),
                  ),
                  calendarStyle: CalendarStyle(
                    defaultTextStyle: TextStyle(
                      fontFamily: AppFontStyle().fontMedium,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppColor().secondaryText,
                    ),
                    weekendTextStyle: TextStyle(
                      fontFamily: AppFontStyle().fontMedium,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppColor().secondaryText,
                    ),
                    selectedDecoration: BoxDecoration(
                      color: AppColor().primaryColor,
                      shape: BoxShape.circle,
                    ),
                    selectedTextStyle: TextStyle(
                      fontFamily: AppFontStyle().fontMedium,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppColor().lightCard,
                    ),
                    todayDecoration: BoxDecoration(
                      color: AppColor().primaryColor.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                    todayTextStyle: TextStyle(
                      fontFamily: AppFontStyle().fontMedium,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppColor().lightCard,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Task List
              _getTasksForDay(_selectedDay).isEmpty
                  ? todolistController.todolist.value.code == 404
                      ? Container(
                          margin: EdgeInsets.only(top: MediaQuery.of(context).size.height * (context.isTablet ? 0.1 : 0.08)),
                          child: Text(
                            'no_task'.tr,
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontRegular,
                              fontSize: AppFontSize(context).normalTextSize,
                              color: AppColor().secondaryText,
                            ),
                          ),
                        )
                      : data == null
                          ? Container(
                              margin: EdgeInsets.only(top: MediaQuery.of(context).size.height * (context.isTablet ? 0.1 : 0.08)),
                              child: Text(
                                'loading'.tr,
                                style: TextStyle(
                                  fontFamily: AppFontStyle().fontRegular,
                                  fontSize: AppFontSize(context).normalTextSize,
                                  color: AppColor().secondaryText,
                                ),
                              ),
                            )
                          : Container(
                              margin: EdgeInsets.only(top: MediaQuery.of(context).size.height * (context.isTablet ? 0.1 : 0.08)),
                              child: Text(
                                'no_task'.tr,
                                style: TextStyle(
                                  fontFamily: AppFontStyle().fontRegular,
                                  fontSize: AppFontSize(context).normalTextSize,
                                  color: AppColor().secondaryText,
                                ),
                              ),
                            )
                  : Expanded(
                      // ListView for tasks
                      child: RefreshIndicator(
                        onRefresh: refresh,
                        strokeWidth: 3,
                        backgroundColor: AppColor().primaryColor,
                        color: AppColor().lightCard,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Column(
                            children: [
                              ..._getTasksForDay(_selectedDay).map((task) {
                                final time = parseTime(task['time']);
                                return GestureDetector(
                                  onTap: () {
                                    // Show the task detail dialog when the card is tapped
                                    showTaskDetailDialog(context, task);
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Card(
                                      margin: EdgeInsets.zero,
                                      color: task['color'].withOpacity(0.08),
                                      shadowColor: Colors.transparent,
                                      elevation: 0,
                                      child: ListTile(
                                        contentPadding: const EdgeInsets.only(left: 16, top: 8, bottom: 8, right: 8),
                                        title: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    task['title'],
                                                    style: TextStyle(
                                                      fontFamily: AppFontStyle().fontMedium,
                                                      fontSize: AppFontSize(context).normalTextSize,
                                                      color: AppTheme().textTheme,
                                                    ),
                                                    maxLines: 2,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    task['description'] == '' ? 'add_description'.tr : task['description'],
                                                    style: TextStyle(
                                                      fontFamily: AppFontStyle().fontRegular,
                                                      fontSize: AppFontSize(context).subNormalSize,
                                                      color: AppColor().secondaryText,
                                                      fontStyle: (task['description'] == null || task['description'].trim().isEmpty) ? FontStyle.italic : FontStyle.normal,
                                                    ),
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                  const SizedBox(height: 6),
                                                  Row(
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    children: [
                                                      Container(
                                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                                        decoration: BoxDecoration(
                                                          color: task['color'].withOpacity(0.1),
                                                          borderRadius: BorderRadius.circular(16),
                                                        ),
                                                        child: Text(
                                                          task['category'],
                                                          style: TextStyle(
                                                            fontFamily: AppFontStyle().fontMedium,
                                                            fontSize: AppFontSize(context).subNormalSize,
                                                            color: task['color'],
                                                          ),
                                                        ),
                                                      ),
                                                      if (task['alert'] == 1) ...[
                                                        const SizedBox(width: 5),
                                                        Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                                          decoration: BoxDecoration(
                                                            color: task['color'].withOpacity(0.1),
                                                            borderRadius: BorderRadius.circular(16),
                                                          ),
                                                          child: Icon(Icons.notifications_active, size: 18, color: task['color']),
                                                        ),
                                                      ],
                                                      if (task['isCompleted']) ...[
                                                        const SizedBox(width: 5),
                                                        Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                                          decoration: BoxDecoration(
                                                            color: AppColor().successColor10,
                                                            borderRadius: BorderRadius.circular(16),
                                                          ),
                                                          child: Row(
                                                            children: [
                                                              Icon(
                                                                Icons.check_circle,
                                                                size: 16,
                                                                color: AppColor().successColor,
                                                              ),
                                                              const SizedBox(width: 4),
                                                              Text(
                                                                'completed'.tr,
                                                                style: TextStyle(
                                                                  fontFamily: AppFontStyle().fontRegular,
                                                                  fontSize: AppFontSize(context).subNormalSize,
                                                                  color: AppColor().successColor,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            //* Action button with time
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  time.format(context),
                                                  style: TextStyle(
                                                    fontFamily: AppFontStyle().fontRegular,
                                                    fontSize: AppFontSize(context).subNormalSize,
                                                    color: AppColor().secondaryText,
                                                  ),
                                                ),
                                                SizedBox(width: 5),
                                                IconButton(
                                                  visualDensity: VisualDensity.compact,
                                                  padding: EdgeInsets.zero,
                                                  onPressed: () {
                                                    actionTodoList(
                                                      context,
                                                      task['id'],
                                                      task['isCompleted'],
                                                      task['category_id'],
                                                      task['title'],
                                                      task['description'],
                                                      task['date'],
                                                      time,
                                                      task['alert'],
                                                      categories,
                                                    );
                                                  },
                                                  icon: Icon(
                                                    Icons.more_vert,
                                                    color: AppColor().secondaryText,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                              SizedBox(height: 100),
                            ],
                          ),
                        ),
                      ),
                    ),
            ],
          );
        }),
      ),
    );
  }
}

// DROPDOWN OPTIONS
CupertinoActionSheetAction dropDownOption({
  required BuildContext context,
  required int id,
  required int todoId,
  required String title,
  required IconData icon,
  required int categoryId,
  required String todoTitle,
  required String description,
  required DateTime date,
  required TimeOfDay time,
  required int alert,
  List<DataTodoCategory>? categories,
}) {
  return CupertinoActionSheetAction(
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: id == 4 ? AppColor().dangerColor : AppColor().primaryColor,
        ),
        SizedBox(width: 10),
        Text(
          title.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).descriptionLargeSize,
            fontFamily: AppFontStyle().fontRegular,
            color: id == 4 ? AppColor().dangerColor : AppColor().primaryColor,
          ),
        ),
      ],
    ),
    onPressed: () {
      // Check and handle delete todolist
      if (id == 1) updateTodoAlert(context, todoId, categoryId, todoTitle, description, date, time, alert);
      if (id == 2) onCompletedTask(context, todoId);
      if (id == 4) deleteTodolist(context, todoId);
      if (id == 3) createTodoTask(context, categories, todoId, categoryId, todoTitle, description, date, time, alert);
    },
  );
}

// ACTION TO-DO LIST ( reminder / delete / edit / completed )
void actionTodoList(
  BuildContext context,
  int todoId,
  bool isCompleted,
  int categoryId,
  String title,
  String description,
  DateTime date,
  TimeOfDay time,
  int alert,
  List<DataTodoCategory>? categories,
) async {
  showCupertinoModalPopup(
    context: context,
    builder: (BuildContext context) {
      return CupertinoActionSheet(
        title: Text(
          'action'.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).normalTextSize,
            fontFamily: AppFontStyle().fontRegular,
            color: AppColor().secondaryText,
          ),
        ),
        actions: [
          dropDownOption(
            context: context,
            title: alert == 1 ? 'no_reminder'.tr : 'reminder'.tr,
            icon: Icons.notifications_active_outlined,
            id: 1,
            todoId: todoId,
            categoryId: categoryId,
            todoTitle: title,
            description: description,
            date: date,
            time: time,
            alert: alert,
          ),
          dropDownOption(
            context: context,
            title: isCompleted ? 'uncompleted' : 'completed',
            icon: Icons.check_circle_outline_outlined,
            id: 2,
            todoId: todoId,
            categoryId: 1,
            todoTitle: '',
            description: '',
            date: DateTime.now(),
            time: TimeOfDay.now(),
            alert: 1,
          ),
          dropDownOption(
            context: context,
            title: 'edit',
            icon: Icons.edit_note_rounded,
            id: 3,
            todoId: todoId,
            categoryId: categoryId,
            todoTitle: title,
            description: description,
            date: date,
            time: time,
            alert: alert,
            categories: categories,
          ),
          dropDownOption(
            context: context,
            title: 'delete',
            icon: Icons.delete_outline_rounded,
            id: 4,
            todoId: todoId,
            categoryId: 1,
            todoTitle: '',
            description: '',
            date: DateTime.now(),
            time: TimeOfDay.now(),
            alert: 1,
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          child: Text(
            'cancel'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).normalTextSize,
              fontFamily: AppFontStyle().fontMedium,
              color: AppColor().dangerColor,
            ),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      );
    },
  );
}

// CREATE OR UPDATE TO-DO TASK
void createTodoTask(
  BuildContext context,
  List<DataTodoCategory>? categories,
  int todoId,
  int categoryId,
  String title,
  String description,
  DateTime date,
  TimeOfDay time,
  int alert,
) async {
  var todoCategoryId = categoryId != 0 ? categoryId.obs : categories!.first.id.obs;
  var selectedDate = Rx<DateTime?>(date);
  var selectedTime = Rx<TimeOfDay?>(time);
  var isAlert = alert != 0 ? true.obs : false.obs;

  // Manage on title and description text field
  final TextEditingController titleController = TextEditingController(text: title != '' ? title : '');
  final TextEditingController descriptionController = TextEditingController(text: description != '' ? description : '');
  RxString newTitle = titleController.text.obs;
  titleController.addListener(() {
    newTitle.value = titleController.text;
  });

  // controler for create todo task management
  final createaTodoList = Get.put(CreateTodolistController());
  final todolistController = Get.put(TodolistController());
  final updateTodoList = Get.put(UpdateTodolistController());

  // Function for create todo task
  Future<void> createTodoTask(context) async {
    if (selectedDate.value == null || selectedTime.value == null) {
      return;
    }

    // Combine selected date and time into a single DateTime object
    final DateTime combinedDateTime = DateTime(
      selectedDate.value!.year,
      selectedDate.value!.month,
      selectedDate.value!.day,
      selectedTime.value!.hour,
      selectedTime.value!.minute,
    );

    final String formattedDate = DateFormat('yyyy-MM-dd HH:mm:ss').format(combinedDateTime); // Format the combined DateTime into the desired string format
    final String date = DateFormat('dd-MM-yyyy').format(combinedDateTime);
    final String time = DateFormat('HH:mm').format(combinedDateTime);
    final int alertValue = isAlert.value ? 1 : 0;

    if (todoId != 0) {
      await updateTodoList.handleUpdateTodoList(todoId, todoCategoryId.value!, titleController.text, descriptionController.text, formattedDate, alertValue, context);
    } else {
      await createaTodoList.handleCreateTodoList(todoCategoryId.value!, titleController.text, descriptionController.text, formattedDate, alertValue, context);
    }

    if (alertValue == 1) {
      await NotiService().scheduleTaskNotification(
        id: 1,
        title: titleController.text,
        body: descriptionController.text != '' ? descriptionController.text : 'You have a task due today!',
        date: date,
        time: time,
        payload: 'todo',
      );
    }

    if (createaTodoList.createTodoList.value.code == 200 || updateTodoList.updateTodoList.value.code == 200) {
      if (todoId != 0) {
        Navigator.pop(context);
        Navigator.pop(context);
      } else {
        Navigator.pop(context);
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().successColor,
          content: Row(
            children: [
              Icon(Icons.check, color: AppColor().lightCard),
              SizedBox(width: 20),
              Expanded(
                child: Text(
                  (createaTodoList.createTodoList.value.code == 200) ? createaTodoList.createTodoList.value.message.toString() : updateTodoList.updateTodoList.value.message.toString(),
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppColor().lightCard,
                  ),
                ),
              ),
            ],
          ),
          duration: Duration(seconds: 3),
        ),
      );
      await Future.delayed(Duration(seconds: 1));
      await todolistController.fetchTodolist(context);
    } else {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().dangerColor,
          content: Row(
            children: [
              Icon(Icons.info, color: AppColor().lightCard),
              SizedBox(width: 20),
              Expanded(
                child: Text(
                  (createaTodoList.createTodoList.value.code != 200) ? createaTodoList.createTodoList.value.message.toString() : updateTodoList.updateTodoList.value.message.toString(),
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppColor().lightCard,
                  ),
                ),
              ),
            ],
          ),
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  // Show Modal Bottom Sheet
  return showModalBottomSheet(
    context: context,
    constraints: BoxConstraints(maxWidth: double.infinity),
    isScrollControlled: true,
    backgroundColor: AppTheme().cardTheme,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: SafeArea(
          child: Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.90,
            padding: EdgeInsets.only(left: 20, right: 20, top: 12),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: Colors.white,
                        border: Border.all(
                          color: AppColor().secondaryText,
                          width: 3.0,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Expanded(
                  child: ListView(
                    children: [
                      SizedBox(height: 30),
                      // Title
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'create_new_task'.tr,
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontMedium,
                              fontSize: AppFontSize(context).titleSize,
                              color: AppTheme().textTheme,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Icon(Icons.close),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      // Title Input
                      TextField(
                        controller: titleController,
                        cursorColor: AppColor().primaryColor,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 20),
                          filled: true,
                          fillColor: Get.isDarkMode ? AppColor().darkBackgroundColor.withOpacity(.3) : AppColor().lightBorder.withOpacity(0.6),
                          hintText: 'title'.tr,
                          hintStyle: TextStyle(
                            fontFamily: AppFontStyle().fontRegular,
                            fontSize: AppFontSize(context).normalTextSize,
                            color: AppColor().secondaryText,
                          ),
                          labelStyle: TextStyle(
                            fontFamily: AppFontStyle().fontRegular,
                            fontSize: AppFontSize(context).normalTextSize,
                            color: AppColor().secondaryText,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        style: TextStyle(
                          fontFamily: AppFontStyle().fontRegular,
                          fontSize: AppFontSize(context).normalTextSize,
                          color: AppTheme().textTheme,
                        ),
                      ),
                      const SizedBox(height: 16),
                      //* Description Input
                      TextField(
                        controller: descriptionController,
                        maxLines: 4,
                        onTapOutside: (event) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        cursorColor: AppColor().primaryColor,
                        keyboardType: TextInputType.multiline,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                          filled: true,
                          fillColor: Get.isDarkMode ? AppColor().darkBackgroundColor.withOpacity(.3) : AppColor().lightBorder.withOpacity(0.6),
                          hintText: 'description'.tr,
                          hintStyle: TextStyle(
                            fontFamily: AppFontStyle().fontRegular,
                            fontSize: AppFontSize(context).normalTextSize,
                            color: AppColor().secondaryText,
                          ),
                          labelStyle: TextStyle(
                            fontFamily: AppFontStyle().fontRegular,
                            fontSize: AppFontSize(context).normalTextSize,
                            color: AppColor().secondaryText,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        style: TextStyle(
                          fontFamily: AppFontStyle().fontRegular,
                          fontSize: AppFontSize(context).normalTextSize,
                          color: AppTheme().textTheme,
                        ),
                      ),
                      const SizedBox(height: 16),
                      //* Date Time Picker
                      Row(
                        children: [
                          // Select date
                          Expanded(
                            child: GestureDetector(
                              onTap: () async {
                                final now = DateTime.now();
                                final firstDate = DateTime(now.year, 1, 1);
                                final lastDate = DateTime(now.year, 12, 31);
                                final pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: selectedDate.value ?? DateTime.now(),
                                  firstDate: firstDate,
                                  lastDate: lastDate,
                                  builder: (context, child) {
                                    return Theme(
                                      data: ThemeData(
                                        colorScheme: ColorScheme.light(
                                          primary: Colors.blue,
                                          onPrimary: AppTheme().textTheme,
                                          surface: AppTheme().cardTheme,
                                          onSurface: AppTheme().textTheme,
                                        ),
                                        dividerColor: AppTheme().borderTheme,
                                        fontFamily: AppFontStyle().fontMedium,
                                        textButtonTheme: TextButtonThemeData(
                                          style: TextButton.styleFrom(
                                            foregroundColor: Colors.blue,
                                          ),
                                        ),
                                      ),
                                      child: child!,
                                    );
                                  },
                                );
                                if (pickedDate != null) {
                                  selectedDate.value = pickedDate;
                                }
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.0),
                                  color: Get.isDarkMode ? AppColor().darkBackgroundColor.withOpacity(.3) : AppColor().lightBorder.withOpacity(0.6),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.calendar_month_outlined, color: AppColor().secondaryText),
                                    SizedBox(width: 8),
                                    // Wrap only the Text widget that depends on selectedDate
                                    Obx(() => Flexible(
                                          child: Text(
                                            selectedDate.value == null ? 'select_date'.tr : DateFormat('dd-MM-yyyy').format(selectedDate.value!),
                                            style: TextStyle(
                                              fontFamily: AppFontStyle().fontRegular,
                                              fontSize: AppFontSize(context).normalTextSize,
                                              color: selectedDate.value == null ? AppColor().secondaryText : AppTheme().textTheme,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        )),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          // Select time
                          Expanded(
                            child: GestureDetector(
                              onTap: () async {
                                final pickedTime = await showTimePicker(
                                  context: context,
                                  initialTime: selectedTime.value ?? TimeOfDay.now(),
                                  builder: (context, child) {
                                    return Theme(
                                      data: ThemeData(
                                        colorScheme: ColorScheme.light(
                                          primary: Colors.blue,
                                          secondary: Colors.blue,
                                          onPrimary: AppTheme().textTheme,
                                          onSecondary: AppTheme().textTheme,
                                          surface: AppTheme().cardTheme,
                                          onSurface: AppTheme().textTheme,
                                        ),
                                        dividerColor: AppTheme().borderTheme,
                                        fontFamily: AppFontStyle().fontMedium,
                                        textButtonTheme: TextButtonThemeData(
                                          style: TextButton.styleFrom(
                                            foregroundColor: Colors.blue,
                                          ),
                                        ),
                                      ),
                                      child: child!,
                                    );
                                  },
                                );
                                if (pickedTime != null) {
                                  selectedTime.value = pickedTime;
                                }
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.0),
                                  color: Get.isDarkMode ? AppColor().darkBackgroundColor.withOpacity(.3) : AppColor().lightBorder.withOpacity(0.6),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.timer_outlined, color: AppColor().secondaryText),
                                    SizedBox(width: 8),
                                    // Wrap only the Text widget that depends on selectedTime
                                    Obx(() => Flexible(
                                          child: Text(
                                            selectedTime.value == null ? 'select_time'.tr : selectedTime.value!.format(context),
                                            style: TextStyle(
                                              fontFamily: AppFontStyle().fontRegular,
                                              fontSize: AppFontSize(context).normalTextSize,
                                              color: selectedTime.value == null ? AppColor().secondaryText : AppTheme().textTheme,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        )),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      //* Color Picker
                      Text(
                        'select_categories_todo'.tr,
                        style: TextStyle(
                          fontFamily: AppFontStyle().fontMedium,
                          fontSize: AppFontSize(context).normalTextSize,
                          color: AppTheme().textTheme,
                        ),
                      ),
                      const SizedBox(height: 20),
                      //* Categories List
                      categories == null
                          ? Wrap(
                              // using for loading data not yet completed
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                ...List.generate(5, (int index) {
                                  return Shimmer.fromColors(
                                    baseColor: AppTheme().skeletonbaseColorTheme,
                                    highlightColor: AppTheme().skeletonhighlightColorTheme,
                                    enabled: true,
                                    child: Container(
                                      width: index % 2 == 0
                                          ? context.isTablet
                                              ? 200
                                              : 120
                                          : context.isTablet
                                              ? 100
                                              : 80,
                                      height: context.isTablet ? 50 : 40,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: AppTheme().disableTheme,
                                      ),
                                    ),
                                  );
                                })
                              ],
                            )
                          : Obx(() {
                              return Wrap(
                                // after loading data completed
                                spacing: 6,
                                runSpacing: -5,
                                children: categories.map((item) {
                                  final isChipSelected = todoCategoryId.value == item.id;
                                  final hexColor = item.color.toString().replaceFirst('#', '');
                                  final colorString = hexColor.padLeft(6, '0');
                                  final colorTask = Color(int.parse('0xFF$colorString'));
                                  return ChoiceChip(
                                    label: Text(
                                      item.name ?? '',
                                      style: TextStyle(
                                        color: isChipSelected ? AppColor().lightCard : colorTask,
                                        fontSize: AppFontSize(context).normalTextSize,
                                        fontFamily: AppFontStyle().fontMedium,
                                      ),
                                    ),
                                    selected: isChipSelected,
                                    onSelected: (bool selected) {
                                      if (selected) {
                                        todoCategoryId.value = item.id!;
                                      } else {
                                        null;
                                      }
                                    },
                                    selectedColor: colorTask,
                                    backgroundColor: colorTask.withOpacity(0.08),
                                    checkmarkColor: isChipSelected ? AppColor().lightCard : colorTask,
                                    side: BorderSide.none,
                                    elevation: 0,
                                    pressElevation: 0,
                                  );
                                }).toList(),
                              );
                            }),
                      const SizedBox(height: 20),
                      // Reminder Checkbox
                      todoId != 0
                          ? SizedBox()
                          : Obx(() => Row(
                                children: [
                                  Checkbox(
                                    tristate: true,
                                    checkColor: AppColor().lightCard,
                                    activeColor: AppColor().primaryColor,
                                    value: isAlert.value,
                                    onChanged: (bool? value) {
                                      if (value == null) {
                                        isAlert.value = false;
                                      } else {
                                        isAlert.value = value;
                                      }
                                    },
                                  ),
                                  Text(
                                    'reminder'.tr,
                                    style: TextStyle(
                                      color: AppTheme().textTheme,
                                      fontSize: AppFontSize(context).normalTextSize,
                                      fontFamily: AppFontStyle().fontMedium,
                                    ),
                                  ),
                                ],
                              )),
                      const SizedBox(height: 30),

                      // Button Save
                      Obx(() {
                        return SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: newTitle.value.isEmpty ? null : () => createTodoTask(context),
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(
                                horizontal: 50,
                                vertical: context.isTablet ? 16 : 14,
                              ),
                              backgroundColor: AppColor().primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'save'.tr,
                              style: TextStyle(
                                fontSize: AppFontSize(context).normalTextSize,
                                color: AppColor().lightCard,
                                fontFamily: AppFontStyle().fontMedium,
                              ),
                            ),
                          ),
                        );
                      }),

                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

// VIEW TO-DO TASK DETAIL
void showTaskDetailDialog(BuildContext context, Map<String, dynamic> task) {
  // Parse API time (HH:mm) to TimeOfDay
  TimeOfDay parseTime(String timeString) {
    final format = DateFormat.Hm();
    final dateTime = format.parse(timeString);
    return TimeOfDay.fromDateTime(dateTime);
  }

  showDialog(
    context: context,
    builder: (BuildContext context) {
      final time = parseTime(task['time']);
      return Dialog(
        backgroundColor: AppTheme().cardTheme,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //* Title with colored indicator
              Text(
                task['title'],
                style: TextStyle(
                  fontFamily: AppFontStyle().fontMedium,
                  fontSize: AppFontSize(context).subTitleSize,
                  color: AppTheme().textTheme,
                ),
              ),
              const SizedBox(height: 16),

              //* Category
              Row(
                children: [
                  Icon(
                    Icons.category,
                    size: 20,
                    color: AppColor().infoColor,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${'categories_todo'.tr}: ${task['category']}',
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontRegular,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppTheme().textTheme.withOpacity(.5),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Time
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 20,
                    color: AppColor().infoColor,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${'time'.tr}: ${time.format(context)}',
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontRegular,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppTheme().textTheme.withOpacity(.5),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Date
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 20,
                    color: AppColor().infoColor,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${'date'.tr}: ${DateFormat('MMM dd, yyyy').format(task['date'])}',
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontRegular,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppTheme().textTheme.withOpacity(.5),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Completion Status
              Row(
                children: [
                  Icon(
                    task['isCompleted'] ? Icons.check_circle : Icons.circle_outlined,
                    size: 20,
                    color: task['isCompleted'] ? Colors.green : AppColor().infoColor,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${'status'.tr}: ${task['isCompleted'] ? 'completed'.tr : 'uncompleted'.tr}',
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontRegular,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppTheme().textTheme.withOpacity(.5),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Completion Status
              Row(
                children: [
                  Icon(
                    task['alert'] == 1 ? Icons.notifications_active : Icons.notifications_off_outlined,
                    size: 20,
                    color: task['alert'] == 1 ? AppColor().infoColor : AppColor().secondaryText,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    task['alert'] == 1 ? 'reminder'.tr : 'no_reminder'.tr,
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontRegular,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppTheme().textTheme.withOpacity(.5),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Description
              Text(
                'description'.tr,
                style: TextStyle(
                  fontFamily: AppFontStyle().fontMedium,
                  fontSize: AppFontSize(context).normalTextSize,
                  color: AppTheme().textTheme,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                task['description'] == '' ? 'add_description'.tr : task['description'],
                style: TextStyle(
                  fontFamily: AppFontStyle().fontRegular,
                  fontSize: AppFontSize(context).normalTextSize,
                  color: AppTheme().textTheme.withOpacity(.5),
                  fontStyle: task['description'] == '' ? FontStyle.italic : FontStyle.normal,
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      );
    },
  );
}

// DELETE TO-DO TASK
void deleteTodolist(
  final BuildContext context,
  final int todoId,
) async {
  // manage controller
  final deleteTodolistController = Get.put(DeleteTodolistController());
  final todolistController = Get.put(TodolistController());

  //function secion
  Future<void> handleDeleteTodoList(context) async {
    await deleteTodolistController.handleDeleteTodoList(todoId, context);
    Navigator.pop(context);
    Navigator.pop(context);
    if (deleteTodolistController.deleteTodoList.value.code == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().successColor,
          content: Row(
            children: [
              Icon(Icons.check, color: AppColor().lightCard),
              SizedBox(width: 20),
              Expanded(
                child: Text(
                  deleteTodolistController.deleteTodoList.value.message.toString(),
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppColor().lightCard,
                  ),
                ),
              ),
            ],
          ),
          duration: Duration(seconds: 3),
        ),
      );
      await Future.delayed(Duration(seconds: 1));
      await todolistController.fetchTodolist(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().dangerColor,
          content: Row(
            children: [
              Icon(Icons.info, color: AppColor().lightCard),
              SizedBox(width: 20),
              Expanded(
                child: Text(
                  deleteTodolistController.deleteTodoList.value.message.toString(),
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppColor().lightCard,
                  ),
                ),
              ),
            ],
          ),
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  // Show the dialog
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24))),
        insetPadding: EdgeInsets.all(0),
        backgroundColor: AppTheme().cardTheme,
        icon: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColor().dangerColor.withOpacity(.1),
                borderRadius: BorderRadius.circular(100),
              ),
              width: 60,
              height: 60,
              child: Icon(
                Icons.delete_outlined,
                size: 24,
                color: AppColor().dangerColor,
              ),
            ),
          ],
        ),
        title: Text(
          'delete'.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).subTitleSize,
            color: AppTheme().textTheme,
            fontFamily: AppFontStyle().fontMedium,
          ),
          textAlign: TextAlign.center,
        ),
        content: SizedBox(
          width: MediaQuery.of(context).size.width * (context.isTablet ? .5 : .7),
          child: Text(
            'delete_todolist_msg'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).normalTextSize,
              color: AppColor().secondaryText,
              fontFamily: AppFontStyle().fontRegular,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        actions: [
          Row(
            children: [
              // button cancel
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme().disableTheme,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    shadowColor: Colors.transparent,
                  ),
                  child: Text(
                    "cancel".tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      color: Get.isDarkMode ? AppColor().lightCard : AppColor().secondaryText,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              // button delete
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    // function handle delete todolist
                    handleDeleteTodoList(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor().dangerColor.withOpacity(0.9),
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    shadowColor: Colors.transparent,
                  ),
                  child: Text(
                    "delete".tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppColor().lightCard,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}

// UPDATE TO-DO TASK STATUS TO COMPLETED
void onCompletedTask(BuildContext context, int todoId) async {
  final updateTodolistController = Get.put(UpdateTodolistController());
  final todolistController = Get.put(TodolistController());

  await updateTodolistController.handleUpdateTodoList(todoId, 0, '', '', '', 2, context);
  // ignore: use_build_context_synchronously
  Navigator.pop(context);
  if (updateTodolistController.updateTodoList.value.code == 200) {
    // ignore: use_build_context_synchronously
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColor().successColor,
        content: Row(
          children: [
            Icon(Icons.check, color: AppColor().lightCard),
            SizedBox(width: 20),
            Expanded(
              child: Text(
                updateTodolistController.updateTodoList.value.message.toString(),
                style: TextStyle(
                  // ignore: use_build_context_synchronously
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontMedium,
                  color: AppColor().lightCard,
                ),
              ),
            ),
          ],
        ),
        duration: Duration(seconds: 3),
      ),
    );
    await Future.delayed(Duration(seconds: 1));
    await todolistController.fetchTodolist(context);
  } else {
    // ignore: use_build_context_synchronously
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColor().dangerColor,
        content: Row(
          children: [
            Icon(Icons.info, color: AppColor().lightCard),
            SizedBox(width: 20),
            Expanded(
              child: Text(
                updateTodolistController.updateTodoList.value.message.toString(),
                style: TextStyle(
                  // ignore: use_build_context_synchronously
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontMedium,
                  color: AppColor().lightCard,
                ),
              ),
            ),
          ],
        ),
        duration: Duration(seconds: 3),
      ),
    );
  }
}

// UPDATE TO-DO ALERT REMINDER
void updateTodoAlert(
  BuildContext context,
  int todoId,
  int categoryId,
  String title,
  String description,
  DateTime date,
  TimeOfDay time,
  int alert,
) async {
  final updateTodolistController = Get.put(UpdateTodolistController());
  final todolistController = Get.put(TodolistController());

  final DateTime combinedDateTime = DateTime(
    date.year,
    date.month,
    date.day,
    time.hour,
    time.minute,
  );

  final String formattedDate = DateFormat('yyyy-MM-dd HH:mm:ss').format(combinedDateTime);
  final String dateConverted = DateFormat('dd-MM-yyyy').format(combinedDateTime);
  final String timeConverted = DateFormat('HH:mm').format(combinedDateTime);
  final int alertConverted = alert == 1 ? 0 : 1;

  await updateTodolistController.handleUpdateTodoList(todoId, categoryId, title, description, formattedDate, alertConverted, context);
  if (alert == 0) {
    await NotiService().scheduleTaskNotification(
      id: 1,
      title: title,
      body: description != '' ? description : 'You have a task due today!',
      date: dateConverted,
      time: timeConverted,
      payload: 'todo',
    );
    await Future.delayed(Duration(seconds: 1));
  }
  // ignore: use_build_context_synchronously
  Navigator.pop(context);
  if (updateTodolistController.updateTodoList.value.code == 200) {
    // ignore: use_build_context_synchronously
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColor().successColor,
        content: Row(
          children: [
            Icon(Icons.check, color: AppColor().lightCard),
            SizedBox(width: 20),
            Expanded(
              child: Text(
                updateTodolistController.updateTodoList.value.message.toString(),
                style: TextStyle(
                  // ignore: use_build_context_synchronously
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontMedium,
                  color: AppColor().lightCard,
                ),
              ),
            )
          ],
        ),
        duration: Duration(seconds: 3),
      ),
    );

    await todolistController.fetchTodolist(context);
  } else {
    // ignore: use_build_context_synchronously
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColor().dangerColor,
        content: Row(
          children: [
            Icon(Icons.info, color: AppColor().lightCard),
            SizedBox(width: 20),
            Expanded(
              child: Text(
                updateTodolistController.updateTodoList.value.message.toString(),
                style: TextStyle(
                  // ignore: use_build_context_synchronously
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontMedium,
                  color: AppColor().lightCard,
                ),
              ),
            ),
          ],
        ),
        duration: Duration(seconds: 3),
      ),
    );
  }
}
