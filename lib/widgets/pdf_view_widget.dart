import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_show_snackbar.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';

class PdfViewWidget extends StatefulWidget {
  final String pdfUrl;
  final String title;
  const PdfViewWidget({super.key, required this.pdfUrl, required this.title});

  @override
  State<PdfViewWidget> createState() => _PdfViewWidgetState();
}

class _PdfViewWidgetState extends State<PdfViewWidget> {
  PDFViewController? _pdfViewController;
  String? filePath;
  double progress = 0.0;
  bool isHorizontal = false;
  int currentPage = 1;
  int totalPages = 0;
  bool isSearchExpanded = false;
  Key pdfViewKey = UniqueKey();
  final TextEditingController _pageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    downloadPdfWithProgress();
  }

  Future<void> downloadPdfWithProgress() async {
    final dir = await getTemporaryDirectory();

    final fileName = path.basename(Uri.parse(widget.pdfUrl).path);
    final file = File("${dir.path}/$fileName");

    // Check if file exists (cached)
    if (await file.exists()) {
      setState(() {
        filePath = file.path;
        progress = 1.0;
      });
      return;
    }

    final request = http.Request('GET', Uri.parse(widget.pdfUrl));
    final response = await http.Client().send(request);

    final totalBytes = response.contentLength ?? 0;
    List<int> bytes = [];

    response.stream.listen(
      (List<int> newBytes) {
        bytes.addAll(newBytes);
        setState(() {
          progress = bytes.length / totalBytes;
        });
      },
      onDone: () async {
        await file.writeAsBytes(bytes);
        setState(() {
          filePath = file.path;
        });
      },
      onError: (e) {
        debugPrint(" Download error: $e");
      },
      cancelOnError: true,
    );
  }

  void jumpToPage(String value) {
    final page = int.tryParse(value);
    if (page != null && page > 0 && page <= totalPages && _pdfViewController != null) {
      _pdfViewController!.setPage(page - 1);
      setState(() {
        currentPage = page;
      });
      _pageController.clear();
      FocusScope.of(context).unfocus();
    } else {
      showSnackBar(
        context: context,
        title: 'no_data'.tr,
        icon: Icons.search_off_outlined,
        backgroundColor: AppColor().dangerColor,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(widget.title,
            style: TextStyle(
              color: AppColor().lightCard,
              fontSize: AppFontSize(context).subTitleSize,
              fontFamily: AppFontStyle().fontMedium,
            )),
        iconTheme: IconThemeData(color: AppColor().lightCard),
        backgroundColor: AppColor().primaryColor,
        centerTitle: false,
      ),
      body: SafeArea(
        child: filePath == null
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text("Downloading PDF..."),
                      const SizedBox(height: 16),
                      LinearProgressIndicator(value: progress),
                      const SizedBox(height: 8),
                      Text("${(progress * 100).toStringAsFixed(0)}%"),
                    ],
                  ),
                ),
              )
            : Column(
                children: [
                  Expanded(
                    child: PDFView(
                      key: pdfViewKey,
                      filePath: filePath!,
                      enableSwipe: true,
                      swipeHorizontal: isHorizontal,
                      autoSpacing: true,
                      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                      onViewCreated: (controller) {
                        _pdfViewController = controller;
                      },
                      onRender: (pages) {
                        setState(() {
                          totalPages = pages!;
                        });
                      },
                      onPageChanged: (index, _) {
                        setState(() {
                          currentPage = (index ?? 0) + 1;
                        });
                      },
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme().cardTheme,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (isSearchExpanded) ...[
                          Expanded(
                            child: TextField(
                              autofocus: true,
                              controller: _pageController,
                              keyboardType: TextInputType.number,
                              textInputAction: TextInputAction.done,
                              onSubmitted: (value) => jumpToPage(value),
                              onChanged: (value) {
                                setState(() {
                                  _pageController.text = value;
                                });
                              },
                              cursorColor: AppColor().primaryColor,
                              decoration: InputDecoration(
                                hintText: 'search_page'.tr,
                                hintStyle: TextStyle(
                                  fontFamily: AppFontStyle().fontRegular,
                                  fontSize: AppFontSize(context).normalTextSize,
                                  color: AppColor().secondaryText,
                                ),
                                prefixIcon: Icon(Icons.search, size: 24, color: AppColor().primaryColor),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                filled: true,
                                fillColor: AppTheme().disableTheme,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              style: TextStyle(
                                fontFamily: AppFontStyle().fontRegular,
                                fontSize: AppFontSize(context).normalTextSize,
                                color: AppTheme().textTheme,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          TextButton(
                            style: TextButton.styleFrom(
                              backgroundColor: AppColor().primaryColor,
                              foregroundColor: AppColor().lightCard,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            onPressed: () {
                              if (_pageController.text.isEmpty) return;
                              jumpToPage(_pageController.text);
                              setState(() {
                                isSearchExpanded = false;
                              });
                            },
                            child: Text(
                              'search'.tr,
                              style: TextStyle(
                                color: AppColor().lightCard,
                                fontSize: AppFontSize(context).normalTextSize,
                                fontFamily: AppFontStyle().fontMedium,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              setState(() {
                                isSearchExpanded = false;
                              });
                            },
                          ),
                        ] else ...[
                          IconButton(
                            icon: const Icon(Icons.arrow_back_ios_new_rounded),
                            onPressed: currentPage > 1 && _pdfViewController != null
                                ? () {
                                    _pdfViewController!.setPage(currentPage - 2);
                                    setState(() {
                                      currentPage -= 1;
                                    });
                                  }
                                : null,
                          ),
                          Text(
                            '$currentPage / $totalPages',
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontMedium,
                              fontSize: AppFontSize(context).subTitleSize,
                              color: AppTheme().textTheme,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.arrow_forward_ios_rounded),
                            tooltip: 'Next Page',
                            onPressed: currentPage < totalPages && _pdfViewController != null
                                ? () {
                                    _pdfViewController!.setPage(currentPage);
                                    setState(() {
                                      currentPage += 1;
                                    });
                                  }
                                : null,
                          ),
                          //
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  !isHorizontal ? Icons.swap_vert_rounded : Icons.swap_horiz_rounded,
                                ),
                                onPressed: () {
                                  setState(() {
                                    isHorizontal = !isHorizontal;
                                    pdfViewKey = UniqueKey();
                                  });
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.search),
                                onPressed: () {
                                  setState(() {
                                    isSearchExpanded = true;
                                  });
                                },
                              ),
                            ],
                          )
                        ],
                      ],
                    ),
                  )
                ],
              ),
      ),
    );
  }
}
