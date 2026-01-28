import 'package:beltei_is_app/utils/app_color.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

ClipRRect customImageView({
  required String imageUrl,
  double? width,
  double? height,
  BoxFit? fit,
  bool isProfile = false,
  double? errorHeight,
  double? borderRadius,
  double? radius,
}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(radius ?? 2),
    child: CachedNetworkImage(
      imageUrl: imageUrl,
      width: width ?? double.infinity,
      height: height,
      fit: fit ?? BoxFit.cover,
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: AppTheme().skeletonbaseColorTheme,
        highlightColor: AppTheme().skeletonhighlightColorTheme,
        enabled: true,
        child: Container(
          width: double.infinity,
          height: height ?? errorHeight ?? 0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius ?? 16),
            color: AppTheme().disableTheme,
          ),
        ),
      ),
      errorWidget: (context, error, stackTrace) {
        return isProfile == true
            ? Image.asset(
                'assets/images/others/user_profile.jpg',
                width: width,
                height: height,
                fit: BoxFit.cover,
              )
            : Container(
                height: height ?? errorHeight ?? 0,
                color: AppTheme().disableTheme,
                child: const Icon(
                  Icons.broken_image,
                  color: Colors.grey,
                ));
      },
    ),
  );
}
