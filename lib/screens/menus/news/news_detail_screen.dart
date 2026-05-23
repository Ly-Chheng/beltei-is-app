import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/controllers/menus/news/news_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_image_album.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/pdf_view_widget.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:beltei_is_app/widgets/youtube_player_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class NewDetailScreen extends StatefulWidget {
  final int newsId;
  final String? pdfFile;
  final String language;
  final bool isSearch;
  const NewDetailScreen({
    super.key,
    this.pdfFile,
    this.isSearch = false,
    required this.newsId,
    required this.language,
  });

  @override
  State<NewDetailScreen> createState() => _NewDetailScreenState();
}

class _NewDetailScreenState extends State<NewDetailScreen> {
  final newController = Get.put(NewsController());
  final globalCon = Get.put(GlobalController());
  final String file = 'https://videos.beltei.org/booklet/bis_booklet.pdf';
  RxInt page = 0.obs;
  RxBool isReady = false.obs;

  @override
  void initState() {
    super.initState();
    final newsLang = widget.language.isNotEmpty ? widget.language : Get.locale?.languageCode ?? 'kh';
    Get.find<NewsController>().fetchNewsDetail(widget.newsId, newsLang);
  }

  @override
  Widget build(BuildContext context) {
    final hasPdf = widget.pdfFile != null && widget.pdfFile!.isNotEmpty;
    final language = widget.isSearch ? newController.selectCateSearchLanguage.value : newController.selectCateLanguage.value;
    return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        // APP BAR
        // appBar: widget.newsId == 0 || hasPdf
        //     ? null
        //     : customAppBar(
        //         title: 'news_detail'.tr,
        //         context: context,
        //       ),
        appBar: PreferredSize(
            preferredSize: Size.fromHeight(globalCon.isFullscreen.value ? 0 : kToolbarHeight),
            child: Obx(() {
              if (globalCon.isFullscreen.value) {
                return const SizedBox.shrink();
              }
              if (widget.newsId == 0 || hasPdf) {
                return const SizedBox.shrink();
              }

              return customAppBar(
                title: 'news_detail'.tr,
                context: context,
              );
            })),
        body: widget.newsId == 0
            ? PdfViewWidget(
                pdfUrl: file,
                title: 'news_detail'.tr,
              )
            : hasPdf
                ? PdfViewWidget(
                    pdfUrl: widget.pdfFile!,
                    title: 'news_detail'.tr,
                  )
                : Obx(
                    () {
                      final data = newController.newsDetail.value.data;
                      if (data == null || newController.newsDetailIsLoading.value) {
                        return Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: shimmerLoadingNotificationDetail(context),
                        );
                      }
                      // if (globalCon.isFullscreen.value) {
                      //   return Container(
                      //       padding: EdgeInsets.only(
                      //         top: MediaQuery.of(context).viewPadding.top,
                      //       ),
                      //       width: MediaQuery.of(context).size.width,
                      //       height: MediaQuery.of(context).size.height,
                      //       color: Colors.black,
                      //       child: YoutubePlayerWidget(
                      //         videoUrl: data.first.video ?? '',
                      //       ));
                      // }
                      return SingleChildScrollView(
                        padding: EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              data.first.title ?? '',
                              style: TextStyle(
                                fontSize: AppFontSize(context).descriptionLargeSize,
                                fontFamily: language == 'kh' ? AppFonts().fontKhMedium : AppFonts().fontEngMedium,
                                color: AppTheme().textTheme,
                              ),
                            ),
                            SizedBox(height: 16),
                            // News Release date
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  data.first.createdAt ?? '',
                                  style: TextStyle(
                                    fontSize: AppFontSize(context).normalTextSize,
                                    fontFamily: language == 'kh' ? AppFonts().fontKhRegular : AppFonts().fontEngRegular,
                                    color: AppColor().secondaryText,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () async {
                                    final box = context.findRenderObject() as RenderBox?;

                                    final urlToShare = data.first.share ?? '';
                                    if (urlToShare.isNotEmpty && box != null) {
                                      await Share.share(
                                        urlToShare,
                                        sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size,
                                      );
                                    } else {
                                      Get.snackbar(
                                        '',
                                        '',
                                        duration: Duration(seconds: 3),
                                        animationDuration: Duration(milliseconds: 300),
                                        forwardAnimationCurve: Curves.fastLinearToSlowEaseIn,
                                        reverseAnimationCurve: Curves.fastLinearToSlowEaseIn,
                                        titleText: Text(
                                          'fail'.tr,
                                          style: TextStyle(
                                            fontSize: AppFontSize(context).descriptionLargeSize,
                                            fontFamily: AppFontStyle().fontMedium,
                                            color: AppColor().lightCard,
                                          ),
                                        ),
                                        messageText: Text(
                                          'somethingWrong'.tr,
                                          style: TextStyle(
                                            fontSize: AppFontSize(context).normalTextSize,
                                            fontFamily: AppFontStyle().fontRegular,
                                            color: AppColor().lightCard,
                                          ),
                                        ),
                                        backgroundColor: AppColor().dangerColor.withOpacity(0.8),
                                        colorText: Colors.white,
                                      );
                                    }
                                  },
                                  child: Row(
                                    children: [
                                      Icon(Icons.open_in_new, color: AppColor().primaryColor, size: 20),
                                      SizedBox(width: 5),
                                      Text(
                                        'share'.tr,
                                        style: TextStyle(
                                          fontSize: AppFontSize(context).normalTextSize,
                                          fontFamily: AppFontStyle().fontRegular,
                                          color: AppColor().primaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),

                            SizedBox(height: 12),
                            Divider(color: AppColor().secondaryText.withOpacity(0.3)),
                            SizedBox(height: 12),

                            // * Youtube Player
                            // if (data.first.video != null && data.first.video!.isNotEmpty) ClipRRect(borderRadius: BorderRadius.circular(8), child: YoutubePlayerWidget(videoUrl: data.first.video ?? '')),

                            data.first.video != null && data.first.video!.isNotEmpty && globalCon.isFullscreen.value == false ? ClipRRect(borderRadius: BorderRadius.circular(8), child: YoutubePlayerWidget(videoUrl: data.first.video ?? '')) : SizedBox(),
                            // data.first.video != null && data.first.video!.isNotEmpty && globalCon.isFullscreen.value == false ? ClipRRect(borderRadius: BorderRadius.circular(8), child: YoutubePlayerWidget(videoUrl: data.first.video ?? '')) : SizedBox(),
                            // * Youtube Player
                            // * Youtube Player Section

                            SizedBox(height: 12),

                            // * News description
                            if (data.first.description != null)
                              Text(
                                data.first.description ?? '',
                                style: TextStyle(
                                  fontSize: AppFontSize(context).normalTextSize,
                                  fontFamily: language == 'kh' ? AppFonts().fontKhRegular : AppFonts().fontEngRegular,
                                  color: AppTheme().textTheme,
                                  height: 1.7,
                                ),
                              ),
                            SizedBox(height: 24),

                            //*  albums
                            Column(
                              children: [
                                if (data.first.albums != null)
                                  ...data.first.albums!.map((item) {
                                    return Container(
                                      margin: EdgeInsets.only(bottom: 12),
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => CustomImageAlbumView(
                                                albumImages: data.first.albums,
                                              ),
                                            ),
                                          );
                                        },
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(12),
                                          child: customImageView(
                                            imageUrl: item.name ?? '',
                                            errorHeight: 200,
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                SizedBox(height: 102),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ));
  }
}
