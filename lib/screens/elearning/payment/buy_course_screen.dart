import 'package:beltei_is_app/controllers/payments/price_term_controller.dart';
import 'package:beltei_is_app/models/elearning/subject/subject_model.dart';
import 'package:beltei_is_app/screens/elearning/payment/buy_course_detail_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/dashborder_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

class BuyCourseScreen extends StatefulWidget {
  final List<Subjects> subjects;
  final String courseTitle;
  final int gradeLevelId;
  const BuyCourseScreen({super.key, required this.subjects, required this.courseTitle, required this.gradeLevelId});

  @override
  State<BuyCourseScreen> createState() => _BuyCourseScreenState();
}

class _BuyCourseScreenState extends State<BuyCourseScreen> {
  final priceTermCon = Get.put(PriceTermController());

  RxInt totalDays = 0.obs;
  RxInt selectDuration = 1.obs;
  RxString selectDurationTitle = ''.obs;
  RxString expriedDate = ''.obs;
  RxString price = ''.obs;
  RxInt termId = 0.obs;

  @override
  void initState() {
    super.initState();

    priceTermCon.fetchPriceTerm(widget.gradeLevelId).then((_) {
      final priceTerms = priceTermCon.priceTermList.value.data ?? [];
      if (priceTerms.isEmpty) return;
      final defaultTerm = priceTerms.last;
      termId.value = defaultTerm.termId ?? 0;
      price.value = defaultTerm.finalPrice ?? '';
      selectDuration.value = defaultTerm.termId ?? 1;
      selectDurationTitle.value = defaultTerm.term.toString();
      calculationDate(defaultTerm.duration ?? 0);
    });
    super.initState();
  }

  // Function to handle the date calculation
  Future<void> calculationDate(int monthsToAdd) async {
    DateTime now = DateTime.now();
    DateTime result = DateTime(now.year, now.month + monthsToAdd, now.day);
    int days = result.difference(now).inDays;

    final storage = GetStorage();
    String lang = storage.read('langCode') ?? 'km';
    String country = storage.read('countryCode') ?? 'KH';
    if (lang == 'cn') lang = 'zh';

    String localeString = "${lang}_$country";

    try {
      await initializeDateFormatting(localeString, null);
      setState(() {
        totalDays.value = days;
        expriedDate.value = DateFormat('MMMM dd, yyyy', localeString).format(result);
      });
    } catch (e) {
      setState(() {
        expriedDate.value = DateFormat('MMMM dd, yyyy', 'en_US').format(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: true,
        // APP BAR SECTION
        appBar: customAppBar(title: 'course_detail'.tr, context: context),

        // BODY SECTION
        body: Obx(() {
          final data = priceTermCon.priceTermList.value.data;
          final statusCode = priceTermCon.priceTermList.value.code;

          return ListView(
            padding: EdgeInsets.all(8),
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: AppTheme().cardTheme, boxShadow: [
                  BoxShadow(
                    color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                    offset: Offset(2, 2),
                    blurRadius: 5,
                  ),
                ]),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        customImageView(
                          imageUrl: widget.subjects.first.image ?? '',
                          width: 130,
                          height: 80,
                          radius: 5,
                          fit: BoxFit.fill,
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 5),

                              // course title
                              Text(widget.courseTitle,
                                  style: TextStyle(
                                    fontSize: AppFontSize(context).descriptionLargeSize,
                                    fontFamily: AppFontStyle().fontMedium,
                                    color: AppTheme().textTheme,
                                  )),
                              SizedBox(height: 4),

                              // duration
                              RichText(
                                text: TextSpan(children: [
                                  TextSpan(
                                      text: "${'duration'.tr} ៖   ",
                                      style: TextStyle(
                                        fontSize: AppFontSize(context).normalTextSize,
                                        fontFamily: AppFontStyle().fontRegular,
                                        color: AppTheme().textTheme,
                                      )),
                                  TextSpan(
                                      text: selectDurationTitle.value,
                                      // text: totalDays == 0 ? "" : "$selectDurationTitle ($totalDays ${'day'.tr})",
                                      style: TextStyle(
                                        fontSize: AppFontSize(context).normalTextSize,
                                        fontFamily: AppFontStyle().fontMedium,
                                        color: AppColor().infoColor,
                                      )),
                                ]),
                              ),
                              SizedBox(height: 4),

                              // expired date
                              RichText(
                                text: TextSpan(children: [
                                  TextSpan(
                                      text: "${'expired_date'.tr} ៖   ",
                                      style: TextStyle(
                                        fontSize: AppFontSize(context).normalTextSize,
                                        fontFamily: AppFontStyle().fontRegular,
                                        color: AppTheme().textTheme,
                                      )),
                                  TextSpan(
                                      text: expriedDate.value,
                                      style: TextStyle(
                                        fontSize: AppFontSize(context).normalTextSize,
                                        fontFamily: AppFontStyle().fontMedium,
                                        color: AppColor().infoColor,
                                      )),
                                ]),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),

                    SizedBox(height: 15),
                    dashBorder(height: 2),
                    SizedBox(height: 15),

                    // Subject Included
                    Text('subject_included'.tr,
                        style: TextStyle(
                          fontSize: AppFontSize(context).normalTextSize,
                          fontFamily: AppFontStyle().fontRegular,
                          color: AppTheme().textTheme,
                        )),
                    SizedBox(height: 10),

                    // Subject Included
                    Wrap(
                      spacing: 5,
                      runSpacing: 5,
                      children: [
                        ...widget.subjects.map((subject) {
                          return Container(
                              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: AppTheme().activeTheme,
                                border: Border.all(color: AppColor().infoColor.withOpacity(0.2), width: 1),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.menu_book_rounded, color: AppColor().infoColor, size: 21),
                                  SizedBox(width: 5),
                                  Text(subject.title ?? '',
                                      style: TextStyle(
                                        fontSize: AppFontSize(context).normalTextSize,
                                        fontFamily: AppFontStyle().fontRegular,
                                        color: AppTheme().textTheme,
                                      )),
                                ],
                              ));
                        })
                      ],
                    )
                  ],
                ),
              ),

              //---------------------------- Duration Section ----------------------------
              // Title Section
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                child: Text('choose_duration'.tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).descriptionLargeSize,
                      fontFamily: AppFontStyle().fontMedium,
                      color: AppTheme().textTheme,
                    )),
              ),

              // Duration List Section
              if (data == null)
                statusCode == 404 ? noDataWidget(context) : shimmerBuyCourseScreen(context)
              else
                ...data.map((item) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: AppTheme().cardTheme,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        calculationDate(item.duration ?? 0);
                        selectDuration.value = item.termId ?? 1;
                        selectDurationTitle.value = item.term.toString();
                        price.value = item.finalPrice ?? '';
                        termId.value = item.termId ?? 0;
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: selectDuration.value == item.termId ? AppColor().infoColor.withOpacity(.08) : AppTheme().cardTheme.withOpacity(.9),
                          border: Border.all(color: selectDuration.value == item.termId ? AppColor().infoColor.withOpacity(0.9) : AppTheme().borderTheme, width: 1),
                          boxShadow: [
                            BoxShadow(
                              color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                              offset: Offset(2, 2),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.term.toString(),
                                  style: TextStyle(
                                    fontSize: AppFontSize(context).normalTextSize,
                                    fontFamily: AppFontStyle().fontMedium,
                                    color: AppTheme().textTheme,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  "\$ ${item.finalPrice}",
                                  style: TextStyle(
                                    fontSize: AppFontSize(context).normalTextSize,
                                    fontFamily: AppFontStyle().fontMedium,
                                    color: AppColor().infoColor,
                                  ),
                                ),
                              ],
                            ),
                            selectDuration.value == item.termId ? Icon(Icons.check_box_rounded, color: AppColor().infoColor, size: 24) : SizedBox(),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              SizedBox(height: 100),
            ],
          );
        }),

        // BOTTOM NAVIGATION BAR SECTION
        bottomNavigationBar: Obx(() {
          final data = priceTermCon.priceTermList.value.data;
          final isDisabled = data == null || data.isEmpty || priceTermCon.isLoading.value;
          return Container(
            color: !isDisabled ? Color(0xFF0250CF) : AppTheme().disableDarkerTheme,
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: SafeArea(
              child: GestureDetector(
                onTap: data == null
                    ? null
                    : () => Get.to(BuyCourseDetailScreen(
                          courseTitle: widget.courseTitle,
                          duration: selectDurationTitle.value,
                          expriedDate: expriedDate.value,
                          price: price.value,
                          termId: termId.value,
                          gradeLevelId: widget.gradeLevelId,
                        )),
                child: Container(
                  height: context.isTablet ? 60 : 55,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: isDisabled ? AppTheme().disableTheme : AppColor().primaryColor,
                    border: Border(
                      top: BorderSide(
                        color: AppTheme().borderTheme,
                        width: 1,
                      ),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: SafeArea(
                    child: Text(
                      'next'.tr,
                      style: TextStyle(
                        fontSize: AppFontSize(context).descriptionLargeSize,
                        fontFamily: AppFontStyle().fontMedium,
                        color: AppColor().lightCard,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }));
  }
}
