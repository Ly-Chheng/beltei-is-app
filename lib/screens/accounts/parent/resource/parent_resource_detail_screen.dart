import 'package:audioplayers/audioplayers.dart';
import 'package:beltei_is_app/models/accounts/parent/resource/parent_resourse_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/audio_widget.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/fullscreen_image_widget.dart';
import 'package:beltei_is_app/widgets/youtube_player_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ParentResourceDetailScreen extends StatefulWidget {
  final Data item;
  const ParentResourceDetailScreen({super.key, required this.item});

  @override
  State<ParentResourceDetailScreen> createState() => _ParentResourceDetailScreenState();
}

class _ParentResourceDetailScreenState extends State<ParentResourceDetailScreen> {
  late AudioPlayer player;

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();
    Get.put(AudioPlayerController());
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: widget.item.title ?? 'Untitled', context: context),
      body: ListView(
        children: [
          // Thumbnail
          customImageView(imageUrl: widget.item.thumbnail ?? '', fit: BoxFit.cover, width: double.infinity),
          // Content
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _checkType(widget.item.type), // video, audio, image, pdf
                const SizedBox(height: 22),

                Text(widget.item.title ?? '', // title of resource
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontMedium,
                      color: AppTheme().textTheme,
                      letterSpacing: 0,
                    )),
                const SizedBox(height: 12),
                Text(widget.item.description ?? 'No description available.', // description of resource
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontRegular,
                      color: AppTheme().textTheme.withOpacity(.8),
                      letterSpacing: 0,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _checkType(String? type) {
    switch (type?.toLowerCase()) {
      case 'mp3': // audio
        return PlayerWidget(player: player, audioUrls: [widget.item.url ?? '']);
      case 'youtube': // video
        return AspectRatio(
            aspectRatio: 16 / 9,
            child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: YoutubePlayerWidget(
                  videoUrl: widget.item.url ?? '',
                )));
      case 'pdf': // pdf file
        return Container(
            padding: const EdgeInsets.all(16.0),
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppTheme().borderTheme,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppTheme().borderTheme, width: 1),
            ),
            child: Row(children: [
              Icon(Icons.description_rounded, size: 40, color: AppColor().secondaryColor),
              const SizedBox(width: 12),
              Text('view_pdf'.tr, // view pdf
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppTheme().textTheme,
                    letterSpacing: 0,
                  )),
              Spacer(),
              Icon(Icons.open_in_new_rounded, size: 20, color: AppColor().secondaryText),
            ]));
      case 'image':
        return GestureDetector(
            onTap: () => showFullScreenImage(widget.item.url ?? '', ''),
            child: customImageView(
              imageUrl: widget.item.url ?? "",
              width: double.infinity,
            ));
      default:
        return Image.network(widget.item.url ?? "", fit: BoxFit.cover);
    }
  }
}
