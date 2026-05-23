import 'package:beltei_is_app/controllers/accounts/parent/wallet/wallet_pin_controller.dart';
import 'package:beltei_is_app/controllers/auth/change_password_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

enum PinFlowState { create, confirm }

class CreateWalletPinScreen extends StatefulWidget {
  const CreateWalletPinScreen({super.key});

  @override
  State<CreateWalletPinScreen> createState() => _CreateWalletPinScreenState();
}

class _CreateWalletPinScreenState extends State<CreateWalletPinScreen> {
  final changePasswordCon = Get.put(ChangePasswordController());
  final walletCon = Get.put(WalletPinController());
  final FocusNode _pinFocusNode = FocusNode();
  final TextEditingController _pinController = TextEditingController();

  String _tempPin = '';
  PinFlowState _currentState = PinFlowState.create;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pinFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _pinFocusNode.dispose();
    _pinController.dispose();
    super.dispose();
  }

  void _handlePinChanged(String value) {
    setState(() {
      if (_currentState == PinFlowState.create) {
        _tempPin = value;
        if (_tempPin.length == 4) {
          _currentState = PinFlowState.confirm;
          _pinController.clear();
        }
      } else {
        if (value.length == 4) {
          if (_tempPin == value) {
            showLoadingDialog();
            changePasswordCon.parentChangePin(walletCon.tempPinCode.value, _tempPin, value, context).then((_) {
              if (changePasswordCon.parentChangePassword.value.code == 200) {
                ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
                        SizedBox(width: 10),
                        Text('ជោគជ័យ',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: AppFontSize(context).normalTextSize - 1,
                              fontFamily: AppFontStyle().fontMedium,
                            )),
                      ],
                    ),
                    backgroundColor: Colors.green.shade600,
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 2),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                );
                Get.back();
              }
              Future.delayed(const Duration(milliseconds: 2000)).then((_) {
                Get.back();
              });
            });
          } else {
            ScaffoldMessenger.of(context).clearSnackBars();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    Icon(Icons.error_outline_rounded, color: Colors.white, size: 20),
                    SizedBox(width: 10),
                    Text('លេខសម្ងាត់មិនត្រឹមត្រូវ! សូមព្យាយាមម្តងទៀត!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: AppFontSize(context).normalTextSize - 1,
                          fontFamily: AppFontStyle().fontMedium,
                        )),
                  ],
                ),
                backgroundColor: Colors.red.shade600,
                behavior: SnackBarBehavior.floating,
                duration: const Duration(seconds: 3),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            );

            _resetPinFlow();
          }
        }
      }
    });
  }

  void _resetPinFlow() {
    _tempPin = '';
    _pinController.clear();
    _currentState = PinFlowState.create;
    _pinFocusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    String titleText = _currentState == PinFlowState.create ? 'បង្កើតលេខកូដថ្មី' : 'បញ្ជាក់លេខកូដថ្មី';
    String pinToRender = _pinController.text;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 22),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'change_password'.tr,
          style: TextStyle(
            color: Colors.white,
            fontSize: AppFontSize(context).subTitleSize,
            fontFamily: AppFontStyle().fontMedium,
            letterSpacing: 0,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0F325C), Color(0xFF0A1D34)],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Opacity(
                opacity: 0.0,
                child: TextFormField(
                  controller: _pinController,
                  focusNode: _pinFocusNode,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(4),
                  ],
                  onChanged: _handlePinChanged,
                ),
              ),
            ),
            GestureDetector(
              onTap: () => _pinFocusNode.requestFocus(),
              behavior: HitTestBehavior.opaque,
              child: SafeArea(
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    Container(
                      height: 100,
                      width: 100,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF1B395E),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.lock_rounded, color: Color(0xFFBFD2E3), size: 36),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              4,
                              (index) => const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 1.5),
                                child: Icon(Icons.star_rate_rounded, size: 10, color: Color(0xFF90ABBD)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 35),
                    Text(
                      titleText,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: AppFontSize(context).subTitleSize,
                        fontFamily: AppFontStyle().fontMedium,
                        letterSpacing: 0,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        _currentState == PinFlowState.create ? 'បញ្ចូល ៤ ខ្ទង់ដើម្បីបង្កើតលេខកូដ PIN' : 'បញ្ចូលលេខសម្ងាត់ថ្មីរបស់អ្នកឡើងវិញ ដើម្បីផ្ទៀងផ្ទាត់',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: AppFontSize(context).normalTextSize,
                          fontFamily: AppFontStyle().fontRegular,
                          letterSpacing: 0,
                          height: 1.4,
                        ),
                      ),
                    ),
                    const SizedBox(height: 35),
                    PinInputField(pin: pinToRender, isConfirmState: _currentState == PinFlowState.confirm),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PinInputField extends StatelessWidget {
  final String pin;
  final bool isConfirmState;

  const PinInputField({super.key, required this.pin, this.isConfirmState = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 50),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          4,
          (index) => Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColor().lightCard,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x20000000),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                )
              ],
            ),
            child: (index < pin.length)
                ? Container(
                    width: 14,
                    height: 14,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF0F325C)),
                  )
                : const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}
