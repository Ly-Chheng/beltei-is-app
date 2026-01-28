import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

Container customNavigationBar({
  final List<BottomNavigationBarItem>? items,
  required final int currentIndex,
  final Color? selectedItemColor,
  required BuildContext context,
  final Color? unselectedItemColor,
  final void Function(int)? onTap,
  final String? profileUser,
}) {
  final isTablet = context.isTablet;
  final isSmallWidth = MediaQuery.of(context).size.width <= 360;
  return Container(
    padding: EdgeInsets.only(left: 15.0, right: 15.0, top: 10, bottom: 10),
    decoration: BoxDecoration(
      color: Theme.of(context).shadowColor,
      border: Border(
        top: BorderSide(
          color: Theme.of(context).highlightColor.withOpacity(.5),
          width: 1.0,
        ),
      ),
    ),
    child: SafeArea(
      child: GNav(
        mainAxisAlignment: isTablet ? MainAxisAlignment.spaceEvenly : MainAxisAlignment.spaceBetween,
        gap: isSmallWidth ? 8 : 12,
        iconSize: isSmallWidth ? 20 : 24,
        padding: EdgeInsets.symmetric(horizontal: isSmallWidth ? 12 : 20, vertical: isSmallWidth ? 5 : 10),
        duration: Duration(milliseconds: 400),
        tabBackgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
        backgroundColor: Theme.of(context).shadowColor,
        textStyle: TextStyle(
          fontFamily: AppFontStyle().fontRegular,
          fontSize: AppFontSize(context).normalTextSize,
          color: AppColor().primaryColor,
        ),
        tabs: [
          GButton(
            leading: SizedBox(
              width: isSmallWidth ? 20 : 26,
              height: isSmallWidth ? 20 : 26,
              child: currentIndex == 0 ? Image.asset("assets/images/bottomTab/home.png") : Image.asset("assets/images/bottomTab/home-outline.png"),
            ),
            icon: Icons.home,
            text: 'home'.tr,
          ),
          GButton(
            leading: SizedBox(
              width: isSmallWidth ? 20 : 26,
              height: isSmallWidth ? 20 : 26,
              child: currentIndex == 1 ? Image.asset("assets/images/bottomTab/book.png") : Image.asset("assets/images/bottomTab/book-outline.png"),
            ),
            icon: Icons.home,
            text: 'my_learning'.tr,
          ),
          GButton(
            leading: SizedBox(
              width: isSmallWidth ? 20 : 26,
              height: isSmallWidth ? 20 : 26,
              child: profileUser == null
                  ? CircularProgressIndicator(
                      strokeCap: StrokeCap.round,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColor().primaryColor),
                      strokeWidth: 4,
                      strokeAlign: -1,
                    )
                  : profileUser.isNotEmpty && profileUser != ''
                      ? Container(
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: AppColor().primaryColor.withOpacity(0.2),
                            border: Border.all(color: AppTheme().borderTheme, width: 1, strokeAlign: BorderSide.strokeAlignOutside),
                          ),
                          child: Image.network(
                            profileUser,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Image.asset(
                              'assets/images/others/user_profile.jpg',
                              fit: BoxFit.cover,
                            ),
                          ))
                      : currentIndex == 2
                          ? Image.asset("assets/images/bottomTab/more.png")
                          : Image.asset("assets/images/bottomTab/more-outline.png"),
            ),
            icon: Icons.home,
            text: 'more'.tr,
          ),
        ],
        selectedIndex: currentIndex,
        onTabChange: onTap,
      ),
    ),
  );
}
