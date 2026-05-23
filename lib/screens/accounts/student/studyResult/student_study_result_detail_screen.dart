import 'package:beltei_is_app/widgets/pdf_view_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentStudyResultDetailScreen extends StatefulWidget {
  const StudentStudyResultDetailScreen({super.key});

  @override
  State<StudentStudyResultDetailScreen> createState() => _StudentStudyResultDetailScreenState();
}

class _StudentStudyResultDetailScreenState extends State<StudentStudyResultDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return PdfViewWidget(
      pdfUrl: "https://ontheline.trincoll.edu/images/bookdown/sample-local-pdf.pdf",
      title: 'study_result'.tr,
    );
  }
}
