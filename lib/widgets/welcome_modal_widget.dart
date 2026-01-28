import 'package:beltei_is_app/models/home/ads_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class WelcomeModal extends StatefulWidget {
  final Data bannerData;
  final VoidCallback onClose;
  final VoidCallback onDontShowAgain;
  const WelcomeModal({super.key, required this.bannerData, required this.onClose, required this.onDontShowAgain});

  @override
  State<WelcomeModal> createState() => _WelcomeModalState();
}

class _WelcomeModalState extends State<WelcomeModal> {
  bool dontShowAgain = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Dialog(
      backgroundColor: Colors.transparent,
      shadowColor: Colors.black12,
      insetPadding: EdgeInsets.symmetric(
        horizontal: screenWidth * (context.isPhone ? 0.1 : (context.isLandscape ? 0.30 : 0.25)),
        // vertical: 24,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.95,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // SizedBox(height: 50),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Column(
                children: [
                  // Image
                  widget.bannerData.image != null
                      ? customImageView(
                          imageUrl: widget.bannerData.image ?? '',
                          width: double.infinity,
                          fit: BoxFit.fill,
                          errorHeight: 300,
                          radius: 0,
                          borderRadius: 0,
                        )
                      : Shimmer.fromColors(
                          baseColor: AppColor().darkSkeletonBaseColor,
                          highlightColor: AppColor().darkSkeletonHighlightColor,
                          enabled: true,
                          child: Container(
                            width: double.infinity,
                            height: 300,
                            color: AppColor().lightDisableColor,
                          ),
                        ),

                  // Image.network(
                  //   widget.bannerData.image ?? '',
                  //   fit: BoxFit.fill,
                  //   width: double.infinity,
                  //   errorBuilder: (context, error, stackTrace) => Shimmer.fromColors(
                  //     baseColor: AppColor().darkSkeletonBaseColor,
                  //     highlightColor: AppColor().darkSkeletonHighlightColor,
                  //     enabled: true,
                  //     child: Container(
                  //       width: double.infinity,
                  //       height: 300,
                  //       color: AppColor().lightDisableColor,
                  //     ),
                  //   ),
                  // ),

                  /// Don't show again
                  GestureDetector(
                    onTap: widget.onDontShowAgain,
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      width: double.infinity,
                      color: AppColor().darkBackgroundColor,
                      child: Text(
                        "dont_show_again".tr,
                        style: TextStyle(
                          color: AppColor().lightCard.withOpacity(.6),
                          fontSize: AppFontSize(context).normalTextSize,
                          fontFamily: AppFontStyle().fontRegular,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),

            /// Footer
            GestureDetector(
              onTap: widget.onClose,
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColor().darkCard.withOpacity(.5),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Icon(Icons.close, color: AppColor().lightCard),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
