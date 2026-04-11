import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class LoadingMessageWidget extends StatelessWidget {
  final bool isLoading;
  final String? message;

  const LoadingMessageWidget({
    super.key,
    required this.isLoading,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Container(
        alignment: Alignment.center,
        child: Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: AppTheme().cardTheme,
          ),
          width: 80,
          height: 80,
          child: CircularProgressIndicator(
            strokeWidth: 5,
            backgroundColor: AppColor().secondaryText.withOpacity(0.2),
            strokeCap: StrokeCap.round,
            color: AppColor().primaryColor,
          ),
        ),
      );
    } else if (message != null && message!.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.info, size: 24, color: Colors.red),
            const SizedBox(height: 5),
            Text(
              message!,
              style: TextStyle(
                fontSize: AppFontSize(context).normalTextSize,
                color: AppTheme().textTheme,
                fontFamily: AppFontStyle().fontRegular,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      );
    } else {
      return const SizedBox();
    }
  }
}

// Loading widget for general use
Widget loadingWidget(BuildContext context) {
  return Center(
    child: Stack(
      // mainAxisSize: MainAxisSize.min,
      alignment: AlignmentGeometry.topCenter,
      children: [
        Lottie.asset(
          'assets/images/others/book_loading.json',
          repeat: true,
          reverse: false,
          animate: true,
          fit: BoxFit.fill,
          width: 180,
          height: 180,
        ),
        Positioned(
          bottom: 20,
          child: Text('loading'.tr,
              style: TextStyle(
                fontSize: AppFontSize(context).normalTextSize,
                color: AppColor().secondaryText,
                fontFamily: AppFontStyle().fontRegular,
              )),
        )
      ],
    ),
  );
}
// Widget loadingWidget(BuildContext context) {
//   return Center(
//     child: CircularProgressIndicator(
//       strokeWidth: 6,
//       backgroundColor: AppColor().secondaryText.withOpacity(0.2),
//       strokeCap: StrokeCap.round,
//       color: AppColor().primaryColor,
//     ),
//   );
// }

void showLoadingDialog() {
  Get.dialog(
    barrierDismissible: false,
    Center(
      child: Container(
        padding: EdgeInsets.all(25),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppTheme().cardTheme,
        ),
        width: 80,
        height: 80,
        child: CircularProgressIndicator(
          strokeWidth: 5,
          strokeCap: StrokeCap.round,
          color: AppColor().primaryColor,
        ),
      ),
    ),
  );
}
