import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebviewWidget extends StatefulWidget {
  final String webUrl;
  final String title;
  const WebviewWidget({super.key, required this.webUrl, required this.title});

  @override
  State<WebviewWidget> createState() => _WebviewWidgetState();
}

class _WebviewWidgetState extends State<WebviewWidget> {
  RxBool isLoading = true.obs;
  RxString message = ''.obs;
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..enableZoom(false)
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(AppTheme().backgroundTheme)
      ..loadRequest(Uri.parse(widget.webUrl), headers: {
        'Accept-Language': '${Get.locale?.languageCode == 'km' ? 'kh' : Get.locale?.languageCode}',
      })
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) => isLoading(false),
          onHttpError: (error) => debugPrint("WebView error: ${error.response}"),
          onWebResourceError: (error) {
            debugPrint("WebView error: ${error.description}");
            isLoading.value = true;
            message.value = error.description;
          },
          onHttpAuthRequest: (request) {},
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (didPop) return;

        final bool canGoBack = await controller.canGoBack();
        if (canGoBack) {
          await controller.goBack();
        } else {
          // Use the context safely
          if (context.mounted) {
            Navigator.of(context).pop();
          }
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
          centerTitle: true,
        ),
        body: Obx(() {
          return Stack(
            children: [
              WebViewWidget(controller: controller),
              if (isLoading.value) Container(color: AppTheme().backgroundTheme, child: loadingWidget(context)),
            ],
          );
        }),
      ),
    );
  }
}
