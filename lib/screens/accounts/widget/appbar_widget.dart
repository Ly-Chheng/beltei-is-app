import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget buildUserProfile(BuildContext context, String username, String userId, String imageUrl) {
  return Row(
    children: [
      Container(
        margin: EdgeInsets.only(left: 10),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: AppColor().lightCard, strokeAlign: BorderSide.strokeAlignOutside),
        ),
        child: imageUrl.isEmpty
            ? Container(
                width: 55,
                height: 55,
                color: AppColor().lightCard.withOpacity(.2),
                child: Icon(Icons.person, color: AppColor().lightCard, size: 26),
              )
            : customImageView(
                imageUrl: imageUrl,
                width: 55,
                height: 55,
              ),
      ),
      const SizedBox(width: 15),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              username,
              style: TextStyle(
                fontSize: AppFontSize(context).descriptionLargeSize,
                fontFamily: AppFontStyle().fontBold,
                color: AppColor().lightCard,
                letterSpacing: 0,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 5),
            Text(
              'ID : $userId',
              style: TextStyle(
                fontSize: AppFontSize(context).subNormalSize,
                fontFamily: AppFontStyle().fontRegular,
                color: AppColor().lightActive.withOpacity(.7),
                letterSpacing: 0,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    ],
  );
}

CupertinoButton buildIconsSettings(BuildContext context, VoidCallback onPressed) {
  return CupertinoButton(
    padding: EdgeInsets.zero,
    onPressed: onPressed,
    child: Container(
      width: 45,
      height: 45,
      margin: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColor().lightCard.withOpacity(.2),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Icon(Icons.settings, color: AppColor().lightCard, size: 26),
    ),
  );
}
