import 'package:beltei_is_app/controllers/accounts/student/course/student_course_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/widgets/custom_refresh_data_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:intl/intl.dart';

class StudentCourseScreen extends StatefulWidget {
  const StudentCourseScreen({super.key});

  @override
  State<StudentCourseScreen> createState() => _StudentCourseScreenState();
}

class _StudentCourseScreenState extends State<StudentCourseScreen> {
  final stuCourseCon = Get.put(StudentCourseController());

  @override
  void initState() {
    super.initState();
    stuCourseCon.fetchStudentCourse(stuCourseCon.selectedTab.value);
  }

  // here is list of the tab bar | My Course | Favorite
  final List tabar = [
    {"id": 1, "title": "my_course".tr, "icon": Icons.school_rounded, "typeId": 0},
    {"id": 2, "title": "favorite".tr, "icon": Icons.bookmark_rounded, "typeId": 2},
  ];

  // here is the function for refresh data.
  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 1));
    await stuCourseCon.fetchStudentCourse(stuCourseCon.selectedTab.value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // here is the app bar of the screen
      appBar: customAppBar(title: 'resource'.tr, context: context),

      // this section we call body of the screen.
      body: Column(
        children: [
          // taped course
          Container(
            color: AppTheme().cardTheme,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                // this is the map of the tab bar. My Course | Favorite
                for (int i = 0; i < tabar.length; i++) ...[
                  Expanded(
                    child: _buildTabButton(
                      typeId: tabar[i]['typeId'],
                      label: tabar[i]['title'],
                      icon: tabar[i]['icon'],
                    ),
                  ),
                  if (i != tabar.length - 1) const SizedBox(width: 10),
                ]
              ],
            ),
          ),

          // this are the content under tab bar . it base on index of tab bar.
          Obx(() => stuCourseCon.selectedTab.value == 0 ? _buildCourseCard() : _buildBookmarksView()),
        ],
      ),
    );
  }

  // ===============
  // TAB BAR BUTTONS
  // ===============
  Widget _buildTabButton({required int typeId, required IconData icon, required String label}) {
    return Obx(() {
      bool isSelected = stuCourseCon.selectedTab.value == typeId;
      return GestureDetector(
        onTap: () {
          stuCourseCon.selectedTab.value = typeId;
          stuCourseCon.fetchStudentCourse(typeId);
        },
        child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            height: 46,
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF1A5F91) : const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 18, color: isSelected ? Colors.white : AppColor().secondaryText),
                const SizedBox(width: 8),
                Text(label,
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontMedium,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: isSelected ? Colors.white : AppColor().secondaryText,
                    )),
              ],
            )),
      );
    });
  }

  // ========================
  // Student course card
  // ========================
  Widget _buildCourseCard() {
    return Expanded(
      child: Obx(() {
        final course = stuCourseCon.studentCourse.value.data;
        final statusCode = stuCourseCon.studentCourse.value.code;
        final isLoading = stuCourseCon.isLoading.value;

        final khLocaleLang = Get.locale == const Locale('km', 'KM');
        final enLocaleLang = Get.locale == const Locale('en', 'US');
        final isEngLang = enLocaleLang ? 'en_US' : 'zh_CN';
        final locale = khLocaleLang ? 'km_KH' : isEngLang;

        if (isLoading && course == null) return loadingWidget(context);
        if (statusCode != 200 || course == null || course.isEmpty) return CustomRefreshDataWidget(onRefresh: _refresh, child: noDataWidget(context));

        // return data
        return CustomRefreshDataWidget(
          onRefresh: _refresh,
          child: ListView.separated(
            padding: EdgeInsets.all(16),
            itemCount: course.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final courseItem = course[index];
              return Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: AppTheme().cardTheme,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 15,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Course Thumbnail
                      customImageView(imageUrl: courseItem.images ?? '', fit: BoxFit.cover, width: double.infinity),
                      // details layout
                      Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // course info
                              Row(
                                children: [
                                  Text(courseItem.title ?? '', // course name
                                      style: TextStyle(
                                        fontFamily: AppFontStyle().fontBold,
                                        fontSize: AppFontSize(context).descriptionLargeSize,
                                        color: AppTheme().textTheme,
                                        letterSpacing: 0,
                                      )),
                                  const Spacer(),
                                  Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFDCFCE7),
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child: Text("active_course".tr, // status course
                                          style: TextStyle(
                                            fontFamily: AppFontStyle().fontMedium,
                                            fontSize: AppFontSize(context).subNormalSize,
                                            letterSpacing: 0,
                                            color: Color(0xFF15803D),
                                          ))),
                                ],
                              ),

                              const SizedBox(height: 12),
                              // duration of the course
                              Row(
                                children: [
                                  Column(
                                    children: [
                                      Icon(Icons.circle, size: 8, color: AppColor().primaryColor),
                                      Container(width: 1.5, height: 16, color: Colors.grey.shade300),
                                      Icon(Icons.circle, size: 8, color: Colors.orange.shade400),
                                    ],
                                  ),
                                  const SizedBox(width: 12),
                                  // Dates Column
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // this is the start date of the course
                                        RichText(
                                          text: TextSpan(
                                              style: TextStyle(
                                                fontFamily: AppFontStyle().fontRegular,
                                                fontSize: AppFontSize(context).subNormalSize + 1,
                                                color: AppColor().secondaryText,
                                                letterSpacing: 0,
                                              ),
                                              children: [
                                                TextSpan(text: "${"from_date".tr} : "),
                                                TextSpan(
                                                    text: DateFormat('EEEE d MMMM, y', locale).format(DateTime.parse(courseItem.subscribed ?? '')),
                                                    style: TextStyle(
                                                      fontFamily: AppFontStyle().fontMedium,
                                                      color: AppTheme().textTheme,
                                                    )),
                                              ]),
                                        ),
                                        const SizedBox(height: 4),

                                        // this is the end date of the course
                                        RichText(
                                          text: TextSpan(
                                              style: TextStyle(
                                                fontFamily: AppFontStyle().fontRegular,
                                                fontSize: AppFontSize(context).subNormalSize + 1,
                                                color: AppColor().secondaryText,
                                                letterSpacing: 0,
                                              ),
                                              children: [
                                                TextSpan(text: "${"to_date".tr} : "),
                                                TextSpan(
                                                    text: DateFormat('EEEE d MMMM, y', locale).format(DateTime.parse(courseItem.expired ?? '')),
                                                    style: TextStyle(
                                                      fontFamily: AppFontStyle().fontMedium,
                                                      color: AppTheme().textTheme,
                                                    )),
                                              ]),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            ],
                          )),
                    ],
                  ));
            },
          ),
        );
      }),
    );
  }

  // ========================
  // BOOKMARKS VIEW
  // ========================
  Widget _buildBookmarksView() {
    return Expanded(
      child: Obx(() {
        final bookmarks = stuCourseCon.studentBookmark.value.data;
        final statusCode = stuCourseCon.studentBookmark.value.code;
        final isLoading = stuCourseCon.isLoading.value;

        if (isLoading && bookmarks == null) return loadingWidget(context);
        if (statusCode != 200 || bookmarks == null || bookmarks.isEmpty) {
          return CustomRefreshDataWidget(onRefresh: _refresh, child: noDataWidget(context));
        }

        return CustomRefreshDataWidget(
          onRefresh: _refresh,
          child: ListView.separated(
            padding: EdgeInsets.all(16),
            key: const PageStorageKey('bookmarks_tab'),
            itemCount: bookmarks.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final bookmarkItem = bookmarks[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.menu_book_rounded, size: 24, color: Color(0xFF1A5F91)),
                      const SizedBox(width: 8),
                      Text(bookmarkItem.courseTitle ?? '', // Grade Level Title
                          style: TextStyle(
                            fontFamily: AppFontStyle().fontBold,
                            fontSize: AppFontSize(context).normalTextSize,
                            color: AppTheme().textTheme,
                            letterSpacing: 0,
                          )),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Bookmark Items
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: bookmarkItem.subjects?.length ?? 0,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.50,
                    ),
                    itemBuilder: (context, index) {
                      final subject = bookmarkItem.subjects?[index];
                      if (subject == null) return noDataTextWidget(context);
                      return Obx(() {
                        final isDeletingThisItem = stuCourseCon.deletingSubjectId.value == subject.subjectId.toString();

                        return Container(
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              color: AppTheme().cardTheme,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.02),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                )
                              ],
                            ),
                            child: Stack(
                              children: [
                                AnimatedOpacity(
                                  opacity: isDeletingThisItem ? 0.2 : 1.0,
                                  duration: const Duration(milliseconds: 150),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      // this is the thumbnail of the course
                                      Expanded(
                                        child: Stack(
                                          fit: StackFit.expand,
                                          children: [
                                            customImageView(
                                              imageUrl: subject.images ?? '',
                                              fit: BoxFit.fill,
                                              radius: 0,
                                            ),
                                          ],
                                        ),
                                      ),
                                      // this the course name
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                        color: AppTheme().cardTheme,
                                        child: Text(subject.title ?? '',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontFamily: AppFontStyle().fontMedium,
                                              fontSize: AppFontSize(context).normalTextSize - 1,
                                              color: AppTheme().textTheme,
                                            )),
                                      )
                                    ],
                                  ),
                                ),
                                if (isDeletingThisItem)
                                  Positioned.fill(
                                    child: Center(
                                      child: SizedBox(
                                        width: 22,
                                        height: 22,
                                        child: CircularProgressIndicator(strokeWidth: 3.0, color: AppColor().primaryColor),
                                      ),
                                    ),
                                  ),
                                // action remove
                                Positioned(
                                  top: 6,
                                  right: 6,
                                  child: GestureDetector(
                                    onTap: () {
                                      if (isDeletingThisItem) return;
                                      stuCourseCon.handleSaveBookMark(subject.subjectId.toString(), context);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: const BoxDecoration(color: Color(0xFFFEE2E2), shape: BoxShape.circle),
                                      child: const Icon(Icons.close_rounded, size: 14, color: Color(0xFFEF4444)),
                                    ),
                                  ),
                                )
                              ],
                            ));
                      });
                    },
                  )
                ],
              );
            },
          ),
        );
      }),
    );
  }
}
