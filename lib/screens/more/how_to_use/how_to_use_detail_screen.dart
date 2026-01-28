import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_image_album.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class HowToUseDetailScreen extends StatefulWidget {
  final String videoUrl;
  final String description;
  final String thumbnail;
  final dynamic imageAlbums;
  const HowToUseDetailScreen({
    super.key,
    required this.videoUrl,
    required this.description,
    required this.thumbnail,
    this.imageAlbums,
  });

  @override
  State<HowToUseDetailScreen> createState() => _HowToUseDetailScreenState();
}

class _HowToUseDetailScreenState extends State<HowToUseDetailScreen> {
  late FlickManager flickManager;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);

    flickManager = FlickManager(
      videoPlayerController: VideoPlayerController.networkUrl(
        Uri.parse(widget.videoUrl),
      ),
    );
  }

  @override
  void dispose() {
    flickManager.dispose();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //* APP BAR Section
      appBar: AppBar(
        //* title
        title: Text(
          'how_to_use'.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).titleSize,
            fontFamily: AppFontStyle().fontMedium,
            color: AppColor().lightCard,
          ),
        ),
        //* Icon Add to Favorite
        centerTitle: false,
        automaticallyImplyLeading: true,
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
        scrolledUnderElevation: 0,
        backgroundColor: AppColor().primaryColor,
      ),

      //* Body Section
      body: ListView(
        children: [
          widget.videoUrl.isNotEmpty
              ? LayoutBuilder(
                  builder: (context, constraints) {
                    return ClipRRect(
                      child: AspectRatio(
                        aspectRatio: context.isTablet ? 16 / 7 : 16 / 9,
                        child: FlickVideoPlayer(
                          preferredDeviceOrientationFullscreen: [
                            DeviceOrientation.portraitUp,
                            DeviceOrientation.portraitDown,
                            DeviceOrientation.landscapeLeft,
                            DeviceOrientation.landscapeRight,
                          ],
                          preferredDeviceOrientation: [DeviceOrientation.portraitUp],
                          flickManager: flickManager,
                          flickVideoWithControls: FlickVideoWithControls(
                            controls: CustomControlsHowToUse(flickManager: flickManager),
                            videoFit: BoxFit.contain,
                          ),
                          flickVideoWithControlsFullscreen: CustomFullscreenVideo(flickManager: flickManager),
                          wakelockEnabled: false,
                          wakelockEnabledFullscreen: false,
                        ),
                      ),
                    );
                  },
                )
              : ClipRRect(
                  child: AspectRatio(
                    aspectRatio: context.isTablet ? 16 / 7 : 16 / 9,
                    child: customImageView(imageUrl: widget.thumbnail),
                  ),
                ),
          const SizedBox(height: 16.0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'instruction'.tr,
              style: TextStyle(
                fontSize: AppFontSize(context).descriptionLargeSize,
                fontFamily: AppFontStyle().fontMedium,
                color: AppTheme().textTheme,
              ),
            ),
          ),
          const SizedBox(height: 16.0),
          widget.description.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    widget.description,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontRegular,
                      color: AppTheme().textTheme,
                    ),
                  ),
                )
              : SizedBox.shrink(),
          widget.imageAlbums != 0
              ? ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.imageAlbums.length,
                  itemBuilder: (context, idx) {
                    var data = widget.imageAlbums[idx];
                    return Padding(
                      padding: const EdgeInsets.only(
                        top: 18,
                        left: 15,
                        right: 15,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CustomImageAlbumView(
                                albumImages: widget.imageAlbums,
                              ),
                            ),
                          );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: customImageView(imageUrl: data.name),
                        ),
                      ),
                    );
                  },
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}

// CUSTOM CONTROLLERS VIDEO
class CustomControlsHowToUse extends StatelessWidget {
  final FlickManager flickManager;

  const CustomControlsHowToUse({super.key, required this.flickManager});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        // Default controls (optional)
        FlickPortraitControls(
          iconSize: 28,
          fontSize: AppFontSize(context).normalTextSize,
          progressBarSettings: FlickProgressBarSettings(
            height: 6.0,
            playedColor: AppColor().dangerColor,
            handleRadius: 6,
            curveRadius: 6,
          ),
        ),
      ],
    );
  }
}

// CUSTOM FULLSCREEN VIDEO
class CustomFullscreenVideo extends StatelessWidget {
  final FlickManager flickManager;

  const CustomFullscreenVideo({required this.flickManager, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragUpdate: (details) {
        // Swipe down to exit fullscreen
        if (details.primaryDelta != null && details.primaryDelta! > 15) {
          flickManager.flickControlManager?.exitFullscreen();
        }
      },
      child: SafeArea(
        child: FlickVideoWithControls(
          controls: CustomControlsHowToUse(flickManager: flickManager),
          videoFit: BoxFit.contain,
        ),
      ),
    );
  }
}
