import 'package:beltei_is_app/widgets/pdf_view_widget.dart';
import 'package:beltei_is_app/widgets/webview_widget.dart';
import 'package:flutter/material.dart';

class SchoolProgramDetailScreen extends StatefulWidget {
  final String title;
  final String webUrl;
  final String type;
  const SchoolProgramDetailScreen({super.key, required this.title, required this.webUrl, required this.type});

  @override
  State<SchoolProgramDetailScreen> createState() => _SchoolProgramDetailScreenState();
}

class _SchoolProgramDetailScreenState extends State<SchoolProgramDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      //* Body Section
      body: widget.type == 'pdf'
          ? PdfViewWidget(
              pdfUrl: widget.webUrl,
              title: widget.title,
            )
          : WebviewWidget(
              webUrl: widget.webUrl,
              title: widget.title,
            ),
    );
  }
}
