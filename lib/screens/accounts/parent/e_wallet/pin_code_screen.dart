import 'package:beltei_is_app/controllers/accounts/parent/wallet/wallet_pin_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PinCodeModal {
  static void show(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, anim1, anim2) {
        return const FullScreenPinContent();
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return SlideTransition(
          position: Tween(begin: const Offset(0, 1), end: const Offset(0, 0)).animate(CurvedAnimation(
            parent: anim1,
            curve: Curves.easeOutCubic,
          )),
          child: child,
        );
      },
    );
  }
}

class FullScreenPinContent extends StatefulWidget {
  const FullScreenPinContent({super.key});

  @override
  State<FullScreenPinContent> createState() => _FullScreenPinContentState();
}

class _FullScreenPinContentState extends State<FullScreenPinContent> {
  final walletPinCon = Get.put(WalletPinController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Obx(() {
      return Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Color.fromARGB(255, 4, 26, 46),
              Color.fromARGB(255, 2, 32, 58),
              Color.fromARGB(255, 1, 44, 80),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  margin: const EdgeInsets.only(top: 16, right: 16),
                  child: InkWell(
                    onTap: () {
                      walletPinCon.resetAll();
                      Get.back();
                    },
                    borderRadius: BorderRadius.circular(30),
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'cancel'.tr,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: AppFontSize(context).normalTextSize,
                          fontFamily: AppFontStyle().fontRegular,
                          letterSpacing: 0,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Icon(Icons.shield_rounded, size: 90, color: Colors.cyanAccent),
              const SizedBox(height: 24),
              Text(
                "please_enter_your_pin".tr,
                style: TextStyle(
                  color: AppColor().lightCard,
                  fontSize: AppFontSize(context).titleSize,
                  fontFamily: AppFontStyle().fontMedium,
                  letterSpacing: 0,
                ),
              ),
              const SizedBox(height: 8),
              AnimatedOpacity(
                duration: const Duration(milliseconds: 400),
                opacity: walletPinCon.isIncorrect.value ? 1.0 : 0.0,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  height: walletPinCon.isIncorrect.value ? 40 : 0,
                  curve: Curves.easeInOut,
                  child: AnimatedSlide(
                    duration: const Duration(milliseconds: 400),
                    offset: walletPinCon.isIncorrect.value ? const Offset(0, 0) : const Offset(0, -0.2),
                    curve: Curves.easeOutBack,
                    child: Center(
                      child: Text(
                        "incorrect_pin".tr,
                        style: TextStyle(
                          color: Colors.redAccent,
                          fontSize: AppFontSize(context).normalTextSize,
                          fontFamily: AppFontStyle().fontRegular,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const Spacer(),

              // Animated PIN Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(walletPinCon.pinLength.value, (index) {
                  bool filled = index < walletPinCon.pinCode.value.length;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: walletPinCon.isIncorrect.value ? Colors.redAccent : (filled ? Colors.cyanAccent : Colors.transparent),
                      border: Border.all(
                        color: walletPinCon.isIncorrect.value ? Colors.redAccent : (filled ? Colors.cyanAccent : Colors.white30),
                        width: 2,
                      ),
                      boxShadow: filled
                          ? [
                              BoxShadow(
                                color: Colors.cyanAccent.withOpacity(0.4),
                                blurRadius: 12,
                                spreadRadius: 2,
                              )
                            ]
                          : [],
                    ),
                  );
                }),
              ),
              const Spacer(),

              // Modern Keypad
              _buildKeypad(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      );
    }));
  }

  Widget _buildKeypad() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          for (var row in [
            ['1', '2', '3'],
            ['4', '5', '6'],
            ['7', '8', '9']
          ])
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: row.map((val) => _keyButton(val)).toList(),
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(width: 80),
              _keyButton('0'),
              _actionButton(Icons.backspace_outlined),
            ],
          ),
        ],
      ),
    );
  }

  Widget _keyButton(String val) {
    bool isActive = walletPinCon.activeKey.value == val;

    return Container(
      margin: const EdgeInsets.all(10),
      child: GestureDetector(
        onTapDown: (_) => walletPinCon.activeKey.value = val,
        onTapUp: (_) => walletPinCon.activeKey.value = "",
        onTapCancel: () => walletPinCon.activeKey.value = "",
        onTap: () => walletPinCon.onKeyTap(val),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 60),
          height: 85,
          width: 85,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? Colors.white.withOpacity(0.2) : Colors.white.withOpacity(0.08),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: Colors.cyanAccent.withOpacity(0.2),
                      blurRadius: 15,
                      spreadRadius: 2,
                    )
                  ]
                : [],
          ),
          child: Center(
            child: Text(
              val,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _actionButton(IconData icon) {
    return Container(
      margin: const EdgeInsets.all(10),
      child: InkWell(
        onTap: walletPinCon.onBackspace,
        borderRadius: BorderRadius.circular(40),
        child: SizedBox(
          height: 80,
          width: 80,
          child: Icon(icon, color: Colors.white70, size: 28),
        ),
      ),
    );
  }
}
