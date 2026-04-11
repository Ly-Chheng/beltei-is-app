import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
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
  const HowToUseDetailScreen({
    super.key,
    required this.videoUrl,
    required this.description,
    required this.thumbnail,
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
      appBar: customAppBar(title: 'how_to_use'.tr, context: context),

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
                            controls: !flickManager.flickControlManager!.isFullscreen ? SafeArea(child: CustomControlsHowToUse(flickManager: flickManager)) : CustomFullscreenVideo(flickManager: flickManager),
                            videoFit: BoxFit.contain,
                            playerLoadingFallback: Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 6,
                                backgroundColor: AppColor().secondaryText.withOpacity(0.2),
                                strokeCap: StrokeCap.round,
                                color: AppColor().primaryColor,
                              ),
                            ),
                          ),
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
        GestureDetector(
          onVerticalDragUpdate: (details) {
            // Swipe down to exit fullscreen
            if (details.primaryDelta != null && details.primaryDelta! > 15) {
              flickManager.flickControlManager?.exitFullscreen();
            }
          },
          child: FlickPortraitControls(
            iconSize: 28,
            fontSize: AppFontSize(context).normalTextSize,
            progressBarSettings: FlickProgressBarSettings(
              height: 6.0,
              playedColor: AppColor().dangerColor,
              handleRadius: 6,
              curveRadius: 6,
            ),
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
      child: FlickVideoWithControls(
        controls: CustomControlsHowToUse(flickManager: flickManager),
        videoFit: BoxFit.contain,
      ),
    );
  }
}
