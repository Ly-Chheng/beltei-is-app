import 'dart:io';
import 'package:beltei_is_app/controllers/accounts/parent/feedback/parent_feedback_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ParentFeedbackScreen extends StatefulWidget {
  const ParentFeedbackScreen({super.key});

  @override
  State<ParentFeedbackScreen> createState() => _ParentFeedbackScreenState();
}

class _ParentFeedbackScreenState extends State<ParentFeedbackScreen> {
  final feedbackCon = Get.put(ParentFeedbackController());

  final ImagePicker _picker = ImagePicker();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  Rx<File?> selectedAttachment = Rx<File?>(null);
  RxString selectedProgram = ''.obs;

  @override
  void initState() {
    super.initState();
    feedbackCon.fetchFeedbackProgram();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  // Pick Attachment
  Future<void> _pickAttachment() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (pickedFile != null) {
        selectedAttachment.value = File(pickedFile.path);
      }
    } catch (e) {
      Get.snackbar('Error', 'Error picking file: $e', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  void _submitFeedback() {
    if (selectedProgram.value.isEmpty) {
      messageAlert('select_a_program'.tr, context);
      return;
    }
    if (_titleController.text.isEmpty) {
      messageAlert('title_feedback'.tr, context);
      return;
    }
    if (_messageController.text.isEmpty) {
      messageAlert('write_your_feedback'.tr, context);
      return;
    }

    feedbackCon.submitFeedback(
      selectedAttachment.value,
      _titleController.text,
      _messageController.text,
      selectedProgram.value,
      context,
    );
  }

  // Message Alert
  void messageAlert(String message, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(message.tr,
            style: TextStyle(
              fontFamily: AppFontStyle().fontMedium,
              color: AppColor().lightCard,
              fontSize: AppFontSize(context).normalTextSize,
              letterSpacing: 0,
            )),
        backgroundColor: AppColor().dangerColor,
        duration: const Duration(seconds: 2)));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: customAppBar(title: 'feeback'.tr, context: context), // AppBar

        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppTheme().cardTheme,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Program Selection
                    _buildLabel('select_a_program'.tr),
                    _buildDropdownField(),
                    const SizedBox(height: 20),

                    // Title Field
                    _buildLabel('title'.tr),
                    _buildTextField(
                      controller: _titleController,
                      hint: 'title_feedback'.tr,
                      icon: Icons.edit_note_rounded,
                    ),
                    const SizedBox(height: 20),

                    // Description Field
                    _buildLabel('description'.tr),
                    _buildTextField(
                      controller: _messageController,
                      hint: 'write_your_feedback'.tr,
                      maxLines: 4,
                    ),
                    const SizedBox(height: 20),

                    // Attachment Section
                    _buildLabel("${'attachment'.tr} ${'(optional)'.tr}"),
                    _buildAttachmentButton(),

                    Obx(() {
                      if (selectedAttachment.value != null) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: _buildFileItem(
                            selectedAttachment.value!.path.split('/').last,
                            '${(selectedAttachment.value!.lengthSync() / 1024 / 1024).toStringAsFixed(2)}MB',
                            previewFile: selectedAttachment.value,
                            onRemove: () => selectedAttachment.value = null,
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    }),

                    const SizedBox(height: 32),

                    // 5. Submit Button
                    Obx(() => SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: feedbackCon.submitLoding.value ? null : _submitFeedback,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColor().primaryColor,
                              disabledBackgroundColor: AppColor().primaryColor.withOpacity(0.5),
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            ),
                            child: feedbackCon.submitLoding.value
                                ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                                : Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'submit_feedback'.tr,
                                        style: TextStyle(
                                          fontSize: AppFontSize(context).normalTextSize,
                                          fontFamily: AppFontStyle().fontBold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.white),
                                    ],
                                  ),
                          ),
                        )),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- UI Component Builders ---

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(text,
          style: TextStyle(
            fontFamily: AppFontStyle().fontBold,
            fontSize: AppFontSize(context).normalTextSize,
            color: AppTheme().textTheme,
            letterSpacing: 0,
          )),
    );
  }

  Widget _buildDropdownField() {
    return Obx(() => Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: _inputBoxDecoration(),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              icon: Icon(Icons.keyboard_arrow_down_rounded, color: AppColor().primaryColor),
              hint: Row(children: [
                Icon(Icons.school_rounded, color: AppColor().primaryColor, size: 22),
                const SizedBox(width: 12),
                Text('select_a_program'.tr,
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontRegular,
                      color: AppTheme().textTheme.withOpacity(0.5),
                      letterSpacing: 0,
                      fontSize: AppFontSize(context).normalTextSize,
                    )),
              ]),
              value: selectedProgram.value.isEmpty ? null : selectedProgram.value,
              items: feedbackCon.feedbackProgram.value.data?.map((program) {
                    return DropdownMenuItem<String>(
                        value: program.programId ?? '',
                        child: Row(children: [
                          Icon(Icons.school_rounded, color: AppColor().primaryColor, size: 22),
                          const SizedBox(width: 12),
                          Text(program.programName ?? '',
                              style: TextStyle(
                                fontFamily: AppFontStyle().fontRegular,
                                color: AppTheme().textTheme,
                                letterSpacing: 0,
                                fontSize: AppFontSize(context).normalTextSize,
                              )),
                        ]));
                  }).toList() ??
                  [],
              onChanged: (val) {
                if (val != null) selectedProgram.value = val;
              },
            ),
          ),
        ));
  }

  Widget _buildTextField({required TextEditingController controller, required String hint, IconData? icon, int maxLines = 1}) {
    return Container(
        decoration: _inputBoxDecoration(),
        child: TextField(
            controller: controller,
            maxLines: maxLines,
            cursorColor: AppColor().primaryColor,
            style: TextStyle(
              fontFamily: AppFontStyle().fontRegular,
              fontSize: AppFontSize(context).normalTextSize,
              letterSpacing: 0,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                fontFamily: AppFontStyle().fontRegular,
                color: AppTheme().textTheme.withOpacity(0.5),
                fontSize: AppFontSize(context).normalTextSize,
              ),
              prefixIcon: icon != null ? Icon(icon, color: AppColor().primaryColor) : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            )));
  }

  Widget _buildAttachmentButton() {
    return InkWell(
        onTap: _pickAttachment,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: _inputBoxDecoration(),
          child: Row(children: [
            Icon(Icons.attach_file_rounded, color: AppColor().primaryColor),
            const SizedBox(width: 12),
            Expanded(
                child: Text('attachment'.tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontMedium,
                      color: AppTheme().textTheme.withOpacity(0.6),
                      letterSpacing: 0,
                    ))),
            Icon(Icons.cloud_upload_outlined, color: AppColor().primaryColor.withOpacity(0.8)),
          ]),
        ));
  }

  Widget _buildFileItem(String name, String size, {File? previewFile, required VoidCallback onRemove}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColor().primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColor().primaryColor.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              image: previewFile != null ? DecorationImage(image: FileImage(previewFile), fit: BoxFit.cover) : null,
            ),
            child: previewFile == null ? Icon(Icons.image_rounded, color: AppColor().primaryColor, size: 24) : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontBold,
                      fontSize: AppFontSize(context).normalTextSize,
                      letterSpacing: 0,
                      color: AppTheme().textTheme,
                    )),
                Text(size,
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontRegular,
                      fontSize: AppFontSize(context).subNormalSize,
                      color: AppTheme().textTheme.withOpacity(0.5),
                    )),
              ],
            ),
          ),
          IconButton(onPressed: onRemove, icon: const Icon(Icons.cancel_rounded, color: Colors.redAccent, size: 22)),
        ],
      ),
    );
  }

  BoxDecoration _inputBoxDecoration() {
    return BoxDecoration(
      color: AppTheme().disableTheme.withOpacity(.6),
      borderRadius: BorderRadius.circular(16),
    );
  }
}
