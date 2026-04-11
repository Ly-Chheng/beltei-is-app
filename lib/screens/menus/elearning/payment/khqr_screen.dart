import 'package:beltei_is_app/controllers/payments/payment_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class KhqrScreen extends StatefulWidget {
  final String khqrUrl;
  final String title;
  final String transactionId;
  final String amountPaid;
  final String paymentMethod;
  const KhqrScreen({
    super.key,
    required this.title,
    required this.khqrUrl,
    required this.transactionId,
    required this.amountPaid,
    required this.paymentMethod,
  });

  @override
  State<KhqrScreen> createState() => _WebviewWidgetState();
}

class _WebviewWidgetState extends State<KhqrScreen> {
  final paymentCon = Get.find<PaymentController>();
  RxBool isLoading = true.obs;
  RxString message = ''.obs;
  bool hasStartedPolling = false;
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..enableZoom(false)
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.khqrUrl), headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Accept-Language': Get.locale == const Locale('km', 'KM') ? 'km' : 'en',
      })
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) {
            isLoading(false);
            // Start polling
            if (!hasStartedPolling) {
              hasStartedPolling = true;

              paymentCon.transactionIds.value = '';

              WidgetsBinding.instance.addPostFrameCallback((_) {
                paymentCon.startPolling(
                  int.parse(widget.transactionId),
                  context,
                  widget.paymentMethod,
                  widget.amountPaid,
                );
              });
            }
          },
          onHttpError: (error) => debugPrint("-------------------------------- WebView error: ${error.response}"),
          onWebResourceError: (error) {
            debugPrint("-------------------------------- WebView --------  error: ${error.description}");
            isLoading.value = true;
            message.value = error.description;
          },
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // Prevent default back behavior
      onPopInvoked: (didPop) async {
        if (didPop) return;

        final result = await handlePreventBack(context);

        if (result == true) {
          // YES → Cancel payment
          // stop polling and go back
          paymentCon.onClose(); // your function

          if (await controller.canGoBack()) {
            controller.goBack();
          } else {
            Navigator.of(context).pop();
          }
        } else {
          // NO → Do nothing
          return;
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text(widget.title,
              style: TextStyle(
                color: AppColor().lightCard,
                fontSize: AppFontSize(context).subTitleSize,
                fontFamily: AppFontStyle().fontMedium,
              )),
          backgroundColor: AppColor().primaryColor,
          iconTheme: IconThemeData(color: AppColor().lightCard),
          centerTitle: false,
        ),
        body: Obx(() {
          return Stack(
            children: [
              WebViewWidget(controller: controller),
              if (isLoading.value)
                Container(
                    color: AppTheme().backgroundTheme,
                    child: LoadingMessageWidget(
                      isLoading: isLoading.value,
                    )),
            ],
          );
        }),
      ),
    );
  }
}

// DIALOG FOR DELETE ACCOUNT
Future<bool?> handlePreventBack(BuildContext context) async {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24))),
        insetPadding: EdgeInsets.all(0),
        backgroundColor: AppTheme().cardTheme,
        icon: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColor().secondaryText.withOpacity(.2),
                borderRadius: BorderRadius.circular(100),
              ),
              width: 60,
              height: 60,
              child: Icon(
                Icons.payment,
                size: 24,
              ),
            ),
          ],
        ),
        title: Text(
          'cancel_payment'.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).subTitleSize,
            color: AppTheme().textTheme,
            fontFamily: AppFontStyle().fontMedium,
          ),
          textAlign: TextAlign.center,
        ),
        content: SizedBox(
          width: MediaQuery.of(context).size.width * (context.isTablet ? .5 : .7),
          child: Text(
            'confirm_cancel_payment'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).normalTextSize,
              color: AppColor().secondaryText,
              fontFamily: AppFontStyle().fontRegular,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    //todo
                    Navigator.pop(context, false);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme().disableTheme,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    shadowColor: Colors.transparent,
                  ),
                  child: Text(
                    "no".tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      color: Get.isDarkMode ? AppColor().lightCard : AppColor().secondaryText,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    Navigator.pop(context, true);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor().dangerColor.withOpacity(0.9),
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    shadowColor: Colors.transparent,
                  ),
                  child: Text(
                    "yes".tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppColor().lightCard,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // SizedBox(height: 3),
        ],
      );
    },
  );
}
