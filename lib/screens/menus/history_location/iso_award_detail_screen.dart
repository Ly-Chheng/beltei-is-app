import 'package:beltei_is_app/models/menus/history_location/iso_award_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_image_album.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/youtube_player_widget.dart';
import 'package:flutter/material.dart';

class IsoAwardDetailScreen extends StatefulWidget {
  final String title;
  final DataIsoAward data;
  const IsoAwardDetailScreen({super.key, required this.title, required this.data});

  @override
  State<IsoAwardDetailScreen> createState() => _IsoAwardDetailScreenState();
}

class _IsoAwardDetailScreenState extends State<IsoAwardDetailScreen> {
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
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.data.title ?? '',
              style: TextStyle(
                fontSize: AppFontSize(context).descriptionLargeSize,
                fontFamily: AppFontStyle().fontMedium,
                color: AppTheme().textTheme,
              ),
            ),
            SizedBox(height: 12),
            Divider(color: AppColor().secondaryText.withOpacity(0.3)),
            SizedBox(height: 12),

            // PRIMARY VIDEO
            widget.data.primaryVideo != null && widget.data.primaryVideo!.isNotEmpty ? ClipRRect(borderRadius: BorderRadius.circular(8), child: YoutubePlayerWidget(videoUrl: widget.data.primaryVideo ?? '')) : SizedBox.shrink(),
            SizedBox(height: widget.data.primaryVideo != null && widget.data.primaryVideo!.isNotEmpty ? 12 : 0),

            //* Notification description
            widget.data.desc != null
                ? Text(
                    widget.data.desc ?? '',
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontRegular,
                      color: AppTheme().textTheme,
                      height: 1.7,
                    ),
                  )
                : SizedBox.shrink(),

            //* Notification albums
            widget.data.desc != null ? SizedBox(height: 12) : SizedBox.shrink(),
            Column(
              children: [
                ...widget.data.albums!.map((item) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 12),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CustomImageAlbumView(
                              albumImages: widget.data.albums,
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
                SizedBox(height: widget.data.subVideo == null ? 102 : 0),
              ],
            ),

            // SUB VIDEO
            SizedBox(height: widget.data.subVideo != null ? 12 : 0),
            widget.data.subVideo != null ? ClipRRect(borderRadius: BorderRadius.circular(8), child: YoutubePlayerWidget(videoUrl: widget.data.subVideo ?? '')) : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
