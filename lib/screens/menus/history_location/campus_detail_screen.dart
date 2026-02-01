import 'package:beltei_is_app/controllers/menus/history_location/history_location_controller.dart';
import 'package:beltei_is_app/screens/menus/history_location/campuses_screen.dart';
import 'package:beltei_is_app/screens/menus/history_location/iso_award_detail_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:beltei_is_app/widgets/youtube_player_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class CampusDetailScreen extends StatefulWidget {
  final int campusId;
  final int categoryId;
  final String title;
  final String videoUrl;
  const CampusDetailScreen({super.key, required this.campusId, required this.categoryId, required this.title, required this.videoUrl});

  @override
  State<CampusDetailScreen> createState() => _CampusDetailScreenState();
}

class _CampusDetailScreenState extends State<CampusDetailScreen> {
  final campusesController = Get.put(HistoryLocationController());

  @override
  void initState() {
    campusesController.fetchCampusesDetail(widget.campusId);
    campusesController.fetchIsoAward(widget.categoryId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // APP BAR
      appBar: customAppBar(
        title: widget.title,
        context: context,
      ),

      // BODY SECTION
      body: widget.campusId == 0
          ? Obx(() {
              final data = campusesController.isoAward.value.data;
              final statusCode = campusesController.isoAward.value.code;
              if (data == null || campusesController.isoAwardIsLoading.value == true) {
                return campusesLoadingWidget(context, 8, 70, 90);
              }
              if (statusCode == 404) return Expanded(child: noDataWidget(context));

              // return if success
              return SafeArea(
                child: ListView(
                  padding: EdgeInsets.all(10),
                  children: [
                    widget.videoUrl.isNotEmpty
                        ? ClipRRect(borderRadius: BorderRadius.circular(8), child: YoutubePlayerWidget(videoUrl: widget.videoUrl))
                        : SizedBox(
                            height: 0,
                          ),
                    SizedBox(height: 10),
                    ...data.map((item) {
                      return GestureDetector(
                        onTap: () => Get.to(() => IsoAwardDetailScreen(
                              title: widget.title,
                              data: item,
                            )),
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          margin: EdgeInsets.only(bottom: 5),
                          decoration: BoxDecoration(
                            color: AppTheme().cardTheme,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                                offset: Offset(2, 2),
                                blurRadius: 5,
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              // image thumbnail
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(
                                    color: AppColor().secondaryText.withOpacity(.2),
                                    width: 1,
                                  ),
                                ),
                                child: customImageView(
                                  imageUrl: item.image ?? '',
                                  width: context.isPhone ? 70 : 90,
                                  height: context.isPhone ? 90 : 110,
                                  fit: BoxFit.fill,
                                  borderRadius: 5,
                                ),
                              ),

                              SizedBox(width: 12),
                              // Campus name
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.title ?? '',
                                      style: TextStyle(
                                        fontFamily: AppFontStyle().fontMedium,
                                        fontSize: AppFontSize(context).normalTextSize,
                                        color: AppTheme().textTheme,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    // loading more]
                    // if (isLoadingMore) campusesLoadingWidget(context, 2),
                    SizedBox(height: 100),
                  ],
                ),
              );
            })
          : Obx(() {
              final data = campusesController.campusesDetail.value.data;
              final statusCodeData = campusesController.campusesDetail.value.code;

              if (data == null) return loadinCampusDetail(context);
              if (campusesController.campusesDetailIsLoading.value == true) return loadinCampusDetail(context);
              if (statusCodeData == 404) return Expanded(child: noDataWidget(context));

              // return if success
              return ListView(
                padding: EdgeInsets.all(10),
                children: [
                  // Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: customImageView(
                      imageUrl: data.first.cover ?? '',
                      width: double.infinity,
                      // height: 240,
                      fit: BoxFit.fill,
                    ),
                  ),
                  SizedBox(height: 20),

                  // Description
                  Text(
                    data.first.description ?? '',
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontRegular,
                      color: AppTheme().textTheme,
                    ),
                  ),
                  SizedBox(height: 10),

                  // Google Map
                  SizedBox(
                    height: 300,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: GoogleMap(
                        mapType: MapType.normal, // 👈 default street map
                        initialCameraPosition: CameraPosition(
                          target: LatLng(
                            data.first.latitude ?? 11.5449,
                            data.first.longitude ?? 104.8922,
                          ),
                          zoom: 16,
                        ),
                        markers: {
                          Marker(
                            markerId: MarkerId('campus'),
                            position: LatLng(
                              data.first.latitude ?? 11.5449,
                              data.first.longitude ?? 104.8922,
                            ),
                            infoWindow: InfoWindow(
                              title: data.first.title ?? 'Campus',
                            ),
                          ),
                        },
                        zoomControlsEnabled: true,
                        zoomGesturesEnabled: true,
                        scrollGesturesEnabled: true,
                        myLocationButtonEnabled: false,
                        myLocationEnabled: true,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  GestureDetector(
                    onTap: () => launchUrl(Uri.parse(data.first.directions ?? '')),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                      decoration: BoxDecoration(
                        color: AppColor().primaryColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'get_directions'.tr,
                        style: TextStyle(
                          fontSize: AppFontSize(context).descriptionLargeSize,
                          fontFamily: AppFontStyle().fontRegular,
                          color: AppColor().lightCard,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              );
            }),
    );
  }
}

Widget loadinCampusDetail(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.all(12.0),
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          shimmerLoadingWidget(width: double.infinity, height: 240, color: AppTheme().disableTheme),
          SizedBox(height: 12),
          ...List.generate(16, (int index) {
            return Container(
              margin: EdgeInsets.only(bottom: 8),
              child: shimmerLoadingWidget(
                width: ![15, 16].contains((index + 1) % 16) ? double.infinity : 240,
                height: 14,
                color: AppTheme().disableTheme,
              ),
            );
          }),
          shimmerLoadingWidget(width: double.infinity, height: 240, color: AppTheme().disableTheme),
        ],
      ),
    ),
  );
}
