import 'package:beltei_is_app/utils/app_color.dart';
import 'package:flutter/material.dart';

Widget dashBorder({required double height}) {
  return SizedBox(
    width: double.infinity,
    height: height,
    child: Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(20, (int index) {
          return Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 5),
              height: 1,
              decoration: BoxDecoration(
                border: Border.all(
                  width: 0.5,
                  color: AppColor().secondaryText.withOpacity(.5),
                ),
              ),
            ),
          );
        }),
      ),
    ),
  );
}
