import 'package:flutter/material.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter_svg/svg.dart';

AnimatedBottomNavigationBar customNavigationBar({
  required final int currentIndex,
  required BuildContext context,
  required final Function(int) onTap,
}) {
  return AnimatedBottomNavigationBar.builder(
    itemCount: 3,
    tabBuilder: (int index, bool isActive) {
      if (index == 1) {
        return Center(
          child: CenterNotchSvg(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          ),
        );
      }
      return Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildCustomIcon(index == 0 ? 0 : 2, isActive, context),
          // const SizedBox(height: 4),
          // Text(
          //   index == 0 ? "home".tr : "more".tr,
          //   style: TextStyle(
          //     color: Colors.grey,
          //     fontSize: AppFontSize(context).smallSize,
          //     fontFamily: AppFontStyle().fontRegular,
          //   ),
          // ),
        ],
      );
    },
    activeIndex: currentIndex,
    onTap: onTap,

    /// IMPORTANT
    gapLocation: GapLocation.none,
    notchSmoothness: NotchSmoothness.softEdge,
    notchMargin: 0,
    scaleFactor: 0.0, // no icon scaling
    leftCornerRadius: 20,
    rightCornerRadius: 20,
    backgroundColor: Theme.of(context).shadowColor,
    splashColor: Colors.transparent,
    splashRadius: 0,
    elevation: 0,
  );
}

Widget _buildCustomIcon(int index, bool isActive, BuildContext context) {
  String iconPath = "";
  if (index == 0) iconPath = isActive ? "assets/images/bottomTab/home.png" : "assets/images/bottomTab/home-outline.png";
  if (index == 2) iconPath = isActive ? "assets/images/bottomTab/more.png" : "assets/images/bottomTab/more-outline.png";

  return Image.asset(iconPath, fit: BoxFit.contain, width: 26, height: 26);
}

class CenterNotchSvg extends StatelessWidget {
  final Color backgroundColor;

  const CenterNotchSvg({super.key, required this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    final hexColor = '#${backgroundColor.value.toRadixString(16).substring(2)}';
    return SizedBox(
      width: 120,
      height: 55,
      child: SvgPicture.string(
        '''
          <svg width="110" height="55" viewBox="0 0 100 56" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path
              d="M20 0h60v18c0 16.569-13.431 30-30 30-16.569 0-30-13.431-30-30V0z"
              fill="$hexColor"
            />
            <path
              fill-rule="evenodd"
              clip-rule="evenodd"
              d="M100 0H80v20h.036C80.66 9.26 89.26.66 100 .036V0zM0 0h20v20h-.036C19.34 9.26 10.74.66 0 .036V0z"
              fill="$hexColor"
            />
          </svg>
        ''',
      ),
    );
  }
}
