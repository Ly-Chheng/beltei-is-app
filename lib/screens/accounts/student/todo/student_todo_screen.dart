import 'package:beltei_is_app/controllers/accounts/student/todo/todolist_controller.dart';
import 'package:beltei_is_app/models/accounts/student/todo/todolist_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class StudentTodoScreen extends StatefulWidget {
  const StudentTodoScreen({super.key});

  @override
  State<StudentTodoScreen> createState() => _StudentTodoScreenState();
}

class _StudentTodoScreenState extends State<StudentTodoScreen> {
  final todoCon = Get.put(StudentTodoListController());
  bool isLoading = false;
  bool isCompletedTab = false;

  String search = '';

  @override
  void initState() {
    super.initState();
    todoCon.fetchTodoList(0, "", 100, "all");
  }

  final List<Map<String, dynamic>> categories = [
    {"id": "0", "name": "ការសិក្សា", "color": const Color(0xff6366F1), "icon": Icons.menu_book_rounded},
    {"id": "1", "name": "កីឡា", "color": const Color(0xff10B981), "icon": Icons.sports_basketball_rounded},
    {"id": "2", "name": "ការសម្រាក", "color": const Color(0xffF59E0B), "icon": Icons.auto_stories_rounded},
  ];

  final List<Map<String, dynamic>> priority = [
    {'id': "0", 'label': 'មិនបន្ទាន់', 'color': const Color.fromRGBO(52, 199, 89, 0.8)},
    {'id': "1", 'label': "មធ្យម", 'color': const Color.fromRGBO(255, 185, 40, 0.8)},
    {'id': "2", 'label': 'បន្ទាន់', 'color': const Color.fromRGBO(255, 59, 48, 0.8)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'todo'.tr, context: context, actions: [
        IconButton(
          onPressed: () {
            showTaskModal(context);
          },
          icon: const Icon(
            Icons.add_rounded,
            color: Colors.white,
          ),
        ),
      ]),
      body: Column(
        children: [
          // ================= HEADER =================
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ================= SEARCH =================

                Container(
                  decoration: BoxDecoration(
                    color: AppTheme().cardTheme,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextField(
                    onChanged: (val) {
                      setState(() {
                        search = val;
                      });
                    },
                    textAlignVertical: TextAlignVertical.center,
                    style: TextStyle(
                      color: AppTheme().textTheme,
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontRegular,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "${"search".tr}....",
                      hintStyle: TextStyle(
                        color: AppColor().secondaryText,
                        fontSize: AppFontSize(context).normalTextSize,
                        fontFamily: AppFontStyle().fontRegular,
                      ),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.tune_rounded,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ================= STATISTICS =================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: statCard(
                    title: "កិច្ចការត្រូវធ្ចើ",
                    value: "0",
                    color: const Color(0xff6366F1),
                    icon: Icons.access_time,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: statCard(
                    title: "កិច្ចការបានបញ្ចប់",
                    value: "1",
                    color: const Color(0xff10B981),
                    icon: Icons.check_circle,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ================= TABS =================
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                tabButton(
                  title: "កិច្ចការ",
                  active: !isCompletedTab,
                  onTap: () {
                    setState(() {
                      isCompletedTab = false;
                    });
                  },
                ),
                const SizedBox(width: 10),
                tabButton(
                  title: "បានបញ្ចប់",
                  active: isCompletedTab,
                  onTap: () {
                    setState(() {
                      isCompletedTab = true;
                    });
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ================= TASK LIST =================

          Expanded(
            child: Obx(() {
              final todoData = todoCon.todolist.value.data;
              final statusCode = todoCon.todolist.value.code;
              final isLoading = todoCon.todolistIsLoading.value;

              if (isLoading && todoData == null) return loadingWidget(context);
              if (statusCode != 200 || todoData == null || todoData.isEmpty) return emptyState();
              return ListView.builder(
                padding: const EdgeInsets.only(
                  left: 20,
                  right: 20,
                  bottom: 100,
                ),
                itemCount: todoData.length,
                itemBuilder: (context, index) {
                  final item = todoData[index];

                  return item.tasks == null
                      ? const SizedBox()
                      : Column(
                          /// this the break point with the date :ex  --------------- 2000-01-01 ----------------
                          children: [
                            const SizedBox(height: 10),
                            Stack(
                              clipBehavior: Clip.none,
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  width: double.infinity,
                                  height: 1,
                                  color: AppTheme().disableTheme,
                                ),
                                Positioned(
                                  top: -15,
                                  left: 0,
                                  right: 0,
                                  child: Center(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                      color: AppTheme().backgroundTheme,
                                      child: Text(item.date ?? '',
                                          style: TextStyle(
                                            color: AppColor().secondaryText,
                                            fontSize: AppFontSize(context).subNormalSize,
                                            fontFamily: AppFontStyle().fontRegular,
                                          )),
                                    ),
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(height: 10),
                            Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: item.tasks!.length,
                                itemBuilder: (context, taskIndex) {
                                  final taskItem = item.tasks![taskIndex];
                                  final isDeleteTodo = todoCon.delectedTodoId.value == int.parse(taskItem.id ?? '0');

                                  return taskCard(item: taskItem, isDeleteTodo: isDeleteTodo);
                                },
                              ),
                            ),
                          ],
                        );
                },
              );
            }),
          )
        ],
      ),
    );
  }

  // ================= TASK CARD =================

  Widget taskCard({required Tasks item, required bool isDeleteTodo}) {
    final color = categories.firstWhere((e) => e['id'] == item.label)['color'];
    final icon = categories.firstWhere((e) => e['id'] == item.label)['icon'];
    final categoryName = categories.firstWhere((e) => e['id'] == item.label)['name'];
    final prioritys = priority.firstWhere((e) => e['id'] == item.priority)['label'];

    return Opacity(
      opacity: isDeleteTodo ? 0.2 : 1.0,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: EdgeInsets.only(left: 18, right: 5, top: 18, bottom: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.task ?? '',
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize + 1,
                      fontFamily: AppFontStyle().fontMedium,
                      color: AppTheme().textTheme,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    item.description ?? '',
                    style: TextStyle(
                      fontSize: AppFontSize(context).subNormalSize,
                      fontFamily: AppFontStyle().fontRegular,
                      color: AppColor().secondaryText,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      chip(categoryName, color),
                      const SizedBox(width: 10),
                      chip(prioritys, Colors.orange),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.calendar_today_rounded, size: 16, color: AppColor().secondaryText),
                      const SizedBox(width: 6),
                      Text(
                        DateFormat(
                          'EEE, MMM dd, yyyy',
                        ).format(item.date != null ? DateTime.parse(item.date!) : DateTime.now()),
                        style: TextStyle(
                          color: AppColor().secondaryText,
                          fontSize: AppFontSize(context).subNormalSize,
                          fontFamily: AppFontStyle().fontRegular,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => _showActionTodo(context: context, todoId: int.parse(item.id ?? '0')),
              icon: Icon(Icons.more_vert_rounded, color: AppColor().secondaryText),
            ),
          ],
        ),
      ),
    );
  }

  // ================= TAB BUTTON =================

  Widget tabButton({
    required String title,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: active ? const Color(0xff6366F1) : Colors.transparent, width: 2)),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: active ? const Color(0xff6366F1) : Colors.black,
            fontSize: AppFontSize(context).normalTextSize,
            fontFamily: AppFontStyle().fontMedium,
          ),
        ),
      ),
    );
  }

  // ================= STAT CARD =================

  Widget statCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          // const SizedBox(height: 5),
          Text(
            title,
            style: TextStyle(
              color: Colors.white70,
              fontSize: AppFontSize(context).subNormalSize,
              fontFamily: AppFontStyle().fontRegular,
            ),
          ),
        ],
      ),
    );
  }

  // ================= CHIP =================

  Widget chip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: AppFontSize(context).subNormalSize,
          fontFamily: AppFontStyle().fontMedium,
        ),
      ),
    );
  }

  // ================= EMPTY STATE =================

  Widget emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.task_alt_rounded,
            size: 90,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 20),
          Text(
            "No Tasks Found",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Create new tasks to stay productive.",
            style: TextStyle(
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  // ================= MODAL =================

  void showTaskModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 25,
            bottom: MediaQuery.of(context).viewInsets.bottom + 30,
          ),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                "Create New Task",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),
              TextField(
                decoration: InputDecoration(
                  hintText: "Task Title",
                  filled: true,
                  fillColor: const Color(0xffF5F7FB),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      16,
                    ),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: "Description",
                  filled: true,
                  fillColor: const Color(0xffF5F7FB),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      16,
                    ),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff6366F1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        18,
                      ),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Save Task",
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// =====================
  /// SHOW TODOS ACTIONS
  /// =====================
  void _showActionTodo({
    required BuildContext context,
    required int todoId,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      constraints: BoxConstraints(maxWidth: double.infinity),
      builder: (context) {
        return Container(
          padding: EdgeInsets.only(top: 10, left: 20, right: 20),
          decoration: BoxDecoration(
            color: AppTheme().cardTheme,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(5)),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Action Items
                _actionItem(
                  context: context,
                  icons: Icons.mode_edit_outline_outlined,
                  text: 'update'.tr,
                  onPressed: () {},
                ),
                const Divider(height: 1, thickness: 0.2),
                _actionItem(
                    context: context,
                    icons: CupertinoIcons.delete,
                    text: 'delete'.tr,
                    onPressed: () {
                      _confirmDelete(context, () {
                        todoCon.handleDeleteTodo(todoId);
                      });
                    }),
              ],
            ),
          ),
        );
      },
    );
  }

  /// === 4.2 BUILD ACTION ITEM ===
  Widget _actionItem({
    required BuildContext context,
    required String text,
    required VoidCallback onPressed,
    IconData? icons,
    Color? color,
    bool? isDestructive,
  }) {
    final Color contentColor = isDestructive == true ? Colors.red : (color ?? AppTheme().textTheme);

    return InkWell(
      onTap: () {
        Navigator.pop(context);
        onPressed();
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            if (icons != null) ...[
              Icon(icons, color: contentColor, size: 20),
              const SizedBox(width: 10),
            ],
            Text(
              text,
              style: TextStyle(
                fontSize: AppFontSize(context).normalTextSize,
                fontFamily: AppFontStyle().fontMedium,
                color: contentColor,
              ),
            ),
            Spacer(),
            Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey, size: 18),
          ],
        ),
      ),
    );
  }

  /// === 4.3 CONFIRM DELETE ===
  void _confirmDelete(
    BuildContext context,
    VoidCallback onDelete,
  ) {
    Get.dialog(
      barrierDismissible: true,
      Center(
        child: Container(
          width: MediaQuery.of(context).size.width * (context.isTablet ? 0.5 : 0.8),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: AppTheme().cardTheme,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.info_outline, color: AppColor().dangerColor, size: 52),

              TextButton(
                onPressed: null,
                child: Text(
                  'delete_discussion_msg'.tr,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    color: AppColor().secondaryText,
                    fontFamily: AppFontStyle().fontRegular,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              /// Cancel button (shown immediately or after delay – see below)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.back(),
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: AppColor().secondaryText.withOpacity(0.1),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          'no'.tr,
                          style: TextStyle(
                            color: AppColor().secondaryText,
                            fontFamily: AppFontStyle().fontMedium,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        Get.back();
                        onDelete();
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: AppColor().dangerColor.withOpacity(0.1),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          'yes'.tr,
                          style: TextStyle(
                            color: AppColor().dangerColor,
                            fontFamily: AppFontStyle().fontMedium,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
