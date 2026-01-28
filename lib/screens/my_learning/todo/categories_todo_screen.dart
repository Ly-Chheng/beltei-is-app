import 'package:beltei_is_app/controllers/my_learning/todo/categories/create_todo_category_controller.dart';
import 'package:beltei_is_app/controllers/my_learning/todo/categories/delete_todo_category_controller.dart';
import 'package:beltei_is_app/controllers/my_learning/todo/categories/todo_category_controller.dart';
import 'package:beltei_is_app/controllers/my_learning/todo/categories/update_todo_category_controller.dart';
import 'package:beltei_is_app/controllers/my_learning/todo/task/todolist_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class CategoriesTodoScreen extends StatefulWidget {
  const CategoriesTodoScreen({super.key});

  @override
  State<CategoriesTodoScreen> createState() => _CategoriesTodoScreenState();
}

class _CategoriesTodoScreenState extends State<CategoriesTodoScreen> {
  final _categoriesTodoController = Get.put(TodoCategoryController());

  @override
  void initState() {
    _categoriesTodoController.fetchTodoCategory(context);
    super.initState();
  }

  @override
  void dispose() {
    _categoriesTodoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      //* App Bar Section

      appBar: customAppBar(title: 'categories_todo'.tr, context: context),

      //* Body
      body: Obx(() {
        final data = _categoriesTodoController.todoCategory.value.data;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Grid of Categories
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${"categories_todo".tr} (${data?.length ?? 0})',
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontMedium,
                      fontSize: AppFontSize(context).descriptionLargeSize,
                      color: AppTheme().textTheme,
                    ),
                  ),

                  // Icons create button
                  GestureDetector(
                    onTap: () => createCategoriesTodo(context, false, 0, '', Color(0xFF3B82F6), _categoriesTodoController),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppTheme().borderTheme,
                          width: 1,
                        ),
                        color: AppColor().primaryColor,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add, color: AppColor().lightCard, size: 24),
                          SizedBox(width: 5),
                          Text('create'.tr,
                              style: TextStyle(
                                fontSize: AppFontSize(context).normalTextSize,
                                fontFamily: AppFontStyle().fontMedium,
                                color: AppColor().lightCard,
                              )),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              data == null
                  ? _categoriesTodoController.todoCategory.value.code == 404
                      ? noDataWidget(context)
                      : Expanded(
                          child: GridView.builder(
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: context.isTablet ? 3 : 1.6,
                              ),
                              itemCount: 6,
                              itemBuilder: (context, index) => Shimmer.fromColors(
                                    baseColor: AppTheme().skeletonbaseColorTheme,
                                    highlightColor: AppTheme().skeletonhighlightColorTheme,
                                    child: Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: AppTheme().disableTheme,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                        children: [
                                          //* Category Name
                                          Padding(
                                            padding: const EdgeInsets.only(right: 10.0),
                                            child: Text(
                                              '',
                                              style: TextStyle(fontFamily: AppFontStyle().fontMedium, fontSize: AppFontSize(context).subTitleSize, color: AppTheme().textTheme, height: 1.2),
                                              maxLines: context.isTablet ? 1 : 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          //* Task Count
                                          RichText(
                                            text: TextSpan(
                                              style: TextStyle(
                                                fontSize: AppFontSize(context).descriptionLargeSize,
                                                fontFamily: AppFontStyle().fontMedium,
                                                // color: category['progressColor'],
                                              ),
                                              children: [
                                                TextSpan(
                                                  style: TextStyle(
                                                    // color: category['progressColor'],
                                                    fontSize: AppFontSize(context).subNormalSize,
                                                    fontFamily: AppFontStyle().fontRegular,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(height: 3),
                                          // Progress Bar
                                        ],
                                      ),
                                    ),
                                  )),
                        )
                  : Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 16),
                          Expanded(
                            child: GridView.builder(
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: context.isTablet ? 3 : 1.6,
                              ),
                              itemCount: data.length,
                              itemBuilder: (context, index) {
                                final category = data[index];
                                final hexColor = category.color.toString().replaceFirst('#', '');
                                final colorString = hexColor.padLeft(6, '0'); // e.g., '000000'
                                final colorTask = Color(int.parse('0xFF$colorString'));

                                return Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Stack(
                                    children: [
                                      Card(
                                        margin: EdgeInsets.zero,
                                        color: colorTask.withOpacity(.1),
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(16),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                                            children: [
                                              //* Category Name
                                              Padding(
                                                padding: const EdgeInsets.only(right: 10.0),
                                                child: Text(
                                                  category.name ?? '',
                                                  style: TextStyle(
                                                    fontFamily: AppFontStyle().fontMedium,
                                                    fontSize: AppFontSize(context).subTitleSize,
                                                    color: AppTheme().textTheme,
                                                    height: 1.2,
                                                  ),
                                                  maxLines: context.isTablet ? 1 : 2,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),

                                              //* Task Count
                                              RichText(
                                                text: TextSpan(
                                                  text: category.total.toString(),
                                                  style: TextStyle(
                                                    fontSize: AppFontSize(context).descriptionLargeSize,
                                                    fontFamily: AppFontStyle().fontMedium,
                                                    color: colorTask,
                                                  ),
                                                  children: [
                                                    TextSpan(
                                                      text: ' ${"task".tr}',
                                                      style: TextStyle(
                                                        color: colorTask,
                                                        fontSize: AppFontSize(context).subNormalSize,
                                                        fontFamily: AppFontStyle().fontRegular,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(height: 3),
                                              // Progress Bar
                                              LinearProgressIndicator(
                                                value: category.progress?.toDouble() ?? 0,
                                                backgroundColor: colorTask.withOpacity(0.1),
                                                valueColor: AlwaysStoppedAnimation<Color>(colorTask),
                                                minHeight: 6,
                                                borderRadius: BorderRadius.circular(3),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      //* Edit
                                      Positioned(
                                        right: 0,
                                        top: 0,
                                        child: IconButton(
                                          onPressed: () {
                                            createCategoriesTodo(
                                              context,
                                              true,
                                              category.id!,
                                              category.name!,
                                              colorTask,
                                              _categoriesTodoController,
                                            );
                                          },
                                          icon: Icon(
                                            Icons.edit,
                                            color: colorTask,
                                            size: 18,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
            ],
          ),
        );
      }),
    );
  }
}

// FUNCTION FOR CREATE TODO_CATEGORY
Future<void> createCategoriesTodo(
  BuildContext context,
  bool edit,
  int categoryId,
  String name,
  Color color,
  TodoCategoryController categoriesTodoController,
) async {
  // declare for manage color picker
  final Rx<Color> colorPick = Color(0xFF3B82F6).obs;
  final TextEditingController categoryNameController = TextEditingController(text: name);

  final createTodoCategoryController = Get.put(CreateTodoCategoryController());
  final deleteTodoCategoryController = Get.put(DeleteTodoCategoryController());
  final updateTodoCategoryController = Get.put(UpdateTodoCategoryController());
  final todolistController = Get.put(TodolistController());

  // function for create todo category
  Future<void> createTodoCategory(context) async {
    final hexColor = '#${colorPick.value.value.toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';
    await createTodoCategoryController.createTodoCategory(categoryNameController.text, hexColor, context);
    Navigator.pop(context);
    if (createTodoCategoryController.createtodoCategory.value.code == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().successColor,
          content: Row(
            children: [
              Icon(Icons.check, color: AppColor().lightCard),
              SizedBox(width: 20),
              Expanded(
                child: Text(
                  createTodoCategoryController.createtodoCategory.value.message.toString(),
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
      await categoriesTodoController.fetchTodoCategory(context);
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
                  createTodoCategoryController.createtodoCategory.value.message.toString(),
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

  // function for delete todo category
  Future<void> deleteTodoCategory(context) async {
    // print(categoryId);
    Navigator.pop(context);
    await deleteTodoCategoryController.handleDeleteTodoCategory(categoryId, context);
    if (deleteTodoCategoryController.deletetodoCategory.value.code == 200) {
      await Future.delayed(Duration(seconds: 1));
      await categoriesTodoController.fetchTodoCategory(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().successColor,
          content: Row(
            children: [
              Icon(Icons.check, color: AppColor().lightCard),
              SizedBox(width: 20),
              Expanded(
                child: Text(
                  deleteTodoCategoryController.deletetodoCategory.value.message.toString(),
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
                  deleteTodoCategoryController.deletetodoCategory.value.message.toString(),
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

  // Function for update todo category
  Future<void> updateTodoCategory(context) async {
    final hexColor = '#${colorPick.value.value.toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';
    await updateTodoCategoryController.handleUpdateTodoCategory(categoryId, categoryNameController.text, hexColor, context);
    Navigator.pop(context);
    if (updateTodoCategoryController.updateTodoCategory.value.code == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().successColor,
          content: Row(
            children: [
              Icon(Icons.check, color: AppColor().lightCard),
              SizedBox(width: 20),
              Expanded(
                child: Text(
                  updateTodoCategoryController.updateTodoCategory.value.message.toString(),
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
      await categoriesTodoController.fetchTodoCategory(context);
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
                  updateTodoCategoryController.updateTodoCategory.value.message.toString(),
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
      colorPick.value = color;
      return SafeArea(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).viewInsets.bottom, top: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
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
              SizedBox(height: 30),
              //* Title
              Text(
                'create_categories_todo'.tr,
                style: TextStyle(
                  fontFamily: AppFontStyle().fontMedium,
                  fontSize: AppFontSize(context).titleSize,
                  color: AppTheme().textTheme,
                ),
              ),
              const SizedBox(height: 16),

              //* Category Name Input
              TextField(
                controller: categoryNameController,
                cursorColor: AppColor().primaryColor,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Get.isDarkMode ? AppColor().darkBackgroundColor.withOpacity(.3) : AppColor().lightBorder.withOpacity(0.6),
                  hintText: 'categories_todo_name'.tr,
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
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                    child: Icon(
                      Icons.category_outlined,
                      size: 24,
                      color: AppColor().secondaryText,
                    ),
                  ),
                ),
                style: TextStyle(
                  fontFamily: AppFontStyle().fontRegular,
                  fontSize: AppFontSize(context).normalTextSize,
                  color: AppTheme().textTheme,
                ),
              ),
              const SizedBox(height: 20),

              //* Color Picker
              Text(
                'select_color'.tr,
                style: TextStyle(
                  fontFamily: AppFontStyle().fontMedium,
                  fontSize: AppFontSize(context).normalTextSize,
                  color: AppTheme().textTheme,
                ),
              ),
              const SizedBox(height: 20),
              //* Color List
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  height: 65,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Color(0xFF3B82F6), // 1. Medium Blue
                      Color(0xFFFB923C), // 2. Medium Orange
                      Color(0xFFF472B6), // 3. Medium Pink
                      Color(0xFF2DD4BF), // 4. Medium Teal
                      Color(0xFF22C55E), // 5. Medium Green
                      Color(0xFFA855F7), // 6. Medium Purple
                      Color(0xFFEAB308), // 7. Medium Yellow
                      Color(0xFFA78BFA), // 8. Medium Lavender
                      Color(0xFFF87171), // 9. Medium Coral
                      Color(0xFFEC4899), // 10. Medium Magenta
                    ].map((color) {
                      return GestureDetector(
                        onTap: () {
                          colorPick.value = color;
                        },
                        child: Obx(() {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.fastEaseInToSlowEaseOut,
                            width: colorPick.value == color ? 65 : 60,
                            height: colorPick.value == color ? 65 : 60,
                            margin: const EdgeInsets.only(right: 10),
                            decoration: BoxDecoration(
                              color: color,
                              borderRadius: BorderRadius.circular(50),
                              border: color == Colors.white ? Border.all(color: Colors.black, width: 2) : null,
                            ),
                            child: colorPick.value == color ? Icon(Icons.check_rounded, color: AppColor().lightCard) : null,
                          );
                        }),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              //* Button Save
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Placeholder for save logic
                    // Navigator.pop(context);
                    edit ? updateTodoCategory(context) : createTodoCategory(context);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                    backgroundColor: AppColor().primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  child: Text(
                    edit ? 'update'.tr : 'save'.tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppColor().lightCard,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              edit
                  ? SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          showDialog<void>(
                            context: context,
                            barrierDismissible: false,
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
                                    'delete_todo_category_msg'.tr,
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
                                      Expanded(
                                        child: ElevatedButton(
                                          onPressed: () => deleteTodoCategory(context),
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
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                          backgroundColor: AppTheme().cardTheme,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                            side: BorderSide(
                              width: 1,
                              color: AppColor().dangerColor,
                            ),
                          ),
                        ),
                        child: Text(
                          'delete'.tr,
                          style: TextStyle(
                            fontSize: AppFontSize(context).normalTextSize,
                            color: AppColor().dangerColor,
                            fontFamily: AppFontStyle().fontMedium,
                          ),
                        ),
                      ),
                    )
                  : SizedBox(),
              const SizedBox(height: 16),
            ],
          ),
        ),
      );
    },
  );
}
