import 'dart:io';

import 'package:beltei_is_app/controllers/auth/get_profile_controller.dart';
import 'package:beltei_is_app/controllers/more/update_profile_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

// Rating class
class UpdateProfileTextController extends GetxController {
  final TextEditingController _firstname = TextEditingController();
  final TextEditingController _lastname = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _phoneNumber = TextEditingController();
  final RxInt gender = 0.obs;
  final RxString profileImage = ''.obs;
  final RxString dateOfBirth = ''.obs;
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final ImagePicker _picker = ImagePicker();
  Rx<File?> selectedImageFile = Rx<File?>(null); // Store File object
  XFile imageName = XFile('');
  final int _maxLength = 10;
  final int _maxLengthFirstName = 25;
  final int _maxLengthLastName = 25;

  // Validation
  RxBool isFirstNameOver = false.obs;
  RxBool isLastNameOver = false.obs;
  RxBool isEmailSyntaxInvalid = false.obs;
  RxBool isPhoneNumberEmpty = false.obs;

  // initail value
  late String _initialFirstName;
  late String _initialLastName;
  late String _initialEmail;
  late String _initialPhone;
  late int _initialGender;
  late String _initialDob;
  late String _initialProfileImage;

  final _getProfileController = Get.put(GetProfileController());
  final _updateProfileController = Get.put(UpdateProfileController());
  final _updateProfileTextController = Get.put(UpdateProfileTextController());

  final List<Map<String, dynamic>> genderOptions = [
    {'id': 0, 'gender_name': "male", 'icon': Icons.male},
    {'id': 1, 'gender_name': "female", 'icon': Icons.female},
  ];

  @override
  void initState() {
    super.initState();
    _updateProfileTextController._phoneNumber.addListener(() => setState(() {}));
    _updateProfileTextController._firstname.addListener(() => setState(() {}));
    _updateProfileTextController._lastname.addListener(() => setState(() {}));
    _updateProfileTextController._email.addListener(() => setState(() {}));
    _getProfileController.getUserProfile();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      validateEmailAndPhone();
    });

    final userProfile = _getProfileController.getProfile.value.data;

    // Check if user login via user create
    if (userProfile != null) {
      _updateProfileTextController._firstname.text = userProfile.firstName.toString();
      _updateProfileTextController._lastname.text = userProfile.lastName == null ? '' : userProfile.lastName.toString();
      _updateProfileTextController._email.text = userProfile.email == null || userProfile.email!.isEmpty ? '' : userProfile.email.toString();
      _updateProfileTextController._phoneNumber.text = userProfile.phoneNumber == null || userProfile.phoneNumber!.isEmpty ? '' : userProfile.phoneNumber.toString();
      _updateProfileTextController.gender.value = userProfile.gender!;
      _updateProfileTextController.dateOfBirth.value = userProfile.dob.toString();
      _updateProfileTextController.profileImage.value = userProfile.profile ?? '';
    }

    /// INITIAL VALUE
    if (userProfile != null) {
      _initialFirstName = userProfile.firstName ?? '';
      _initialLastName = userProfile.lastName ?? '';
      _initialEmail = userProfile.email ?? '';
      _initialPhone = userProfile.phoneNumber ?? '';
      _initialGender = userProfile.gender ?? 0;
      _initialDob = userProfile.dob ?? '';
      _initialProfileImage = userProfile.profile ?? '';

      _updateProfileTextController._firstname.text = _initialFirstName;
      _updateProfileTextController._lastname.text = _initialLastName;
      _updateProfileTextController._email.text = _initialEmail;
      _updateProfileTextController._phoneNumber.text = _initialPhone;
      _updateProfileTextController.gender.value = _initialGender;
      _updateProfileTextController.dateOfBirth.value = _initialDob;
      _updateProfileTextController.profileImage.value = _initialProfileImage;
    }
  }

  bool get isFormChange =>
      _updateProfileTextController._firstname.text != _initialFirstName ||
      _updateProfileTextController._lastname.text != _initialLastName ||
      _updateProfileTextController._email.text != _initialEmail ||
      _updateProfileTextController._phoneNumber.text != _initialPhone ||
      _updateProfileTextController.gender.value != _initialGender ||
      _updateProfileTextController.dateOfBirth.value != _initialDob ||
      _updateProfileTextController.profileImage.value != _initialProfileImage;
  bool get isValid => !isEmailSyntaxInvalid.value && !isPhoneNumberEmpty.value && !isFirstNameOver.value && !isLastNameOver.value;

  void _showLoading() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  void _hideLoading() {
    Navigator.of(context, rootNavigator: true).pop();
  }

  /// -----------------------
  /// PICK AND COMPRESS IMAGE
  /// -----------------------
  // Add a loading variable
  var isImageLoading = false.obs;

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        // Lower initial quality to save memory during processing
        imageQuality: 50,
      );

      if (pickedFile != null) {
        isImageLoading.value = true; // Start Loading

        // 1. Crop the image to Square
        final croppedFile = await _cropImage(pickedFile.path);

        if (croppedFile != null) {
          // 2. Compress the cropped image
          File imageFile = File(croppedFile.path);
          final compressedImage = await _compressImage(imageFile);

          selectedImageFile.value = compressedImage;
          _updateProfileTextController.profileImage.value = compressedImage.path;
        }
      }
    } catch (e) {
      // _showErrorSnackBar();
    } finally {
      isImageLoading.value = false; // Stop Loading
    }
  }

  // --- NEW: CROPPING FUNCTION ---
  Future<CroppedFile?> _cropImage(String path) async {
    return await ImageCropper().cropImage(
      sourcePath: path,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1), // Force Square
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: AppColor().darkBorder,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.square,
          lockAspectRatio: true, // User cannot change aspect ratio
        ),
        IOSUiSettings(
          title: 'Crop Image',
          aspectRatioLockEnabled: true,
        ),
      ],
    );
  }

  // --- UPDATED: BETTER COMPRESSION ---
  Future<File> _compressImage(File file) async {
    final filePath = file.absolute.path;
    final outPath = "${filePath.substring(0, filePath.lastIndexOf('.'))}_min.jpg";

    final compressedXFile = await FlutterImageCompress.compressAndGetFile(
      filePath,
      outPath,
      quality: 40, // Reduced quality for smaller size (30-50 is usually safe)
      minWidth: 500,
      minHeight: 500,
      format: CompressFormat.jpeg,
    );

    return File(compressedXFile!.path);
  }

  // Future<void> _pickImage(ImageSource source) async {
  //   try {
  //     final XFile? pickedFile = await _picker.pickImage(
  //       source: source,
  //       maxWidth: 800,
  //       maxHeight: 800,
  //       imageQuality: 85,
  //     );

  //     if (pickedFile != null) {
  //       File imageFile = File(pickedFile.path);
  //       final compressedImage = await _compressImage(imageFile);
  //       selectedImageFile.value = compressedImage;
  //       _updateProfileTextController.profileImage.value = selectedImageFile.value.toString();
  //     }
  //   } catch (e) {
  //     // ignore: use_build_context_synchronously
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         backgroundColor: AppColor().darkBorder,
  //         content: Row(
  //           children: [
  //             Icon(Icons.info, color: AppColor().lightCard),
  //             SizedBox(width: 20),
  //             Expanded(
  //               child: Text(
  //                 'somethingWrong'.tr,
  //                 style: TextStyle(
  //                   // ignore: use_build_context_synchronously
  //                   fontSize: AppFontSize(context).normalTextSize,
  //                   fontFamily: AppFontStyle().fontMedium,
  //                   color: AppColor().lightCard,
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //         duration: Duration(seconds: 3),
  //       ),
  //     );
  //   }
  // }

  /// -----------------------------
  /// COMPRESS IMAGE PICKER OPTIONS
  /// -----------------------------
  // Future<File> _compressImage(File file) async {
  //   final filePath = file.absolute.path;

  //   int lastIndex = filePath.lastIndexOf(RegExp(r'\.jpe?g$', caseSensitive: false));
  //   if (lastIndex == -1) {
  //     lastIndex = filePath.lastIndexOf('.');
  //   }

  //   final outPath = "${filePath.substring(0, lastIndex)}_compressed.jpg";

  //   final compressedImage = await FlutterImageCompress.compressAndGetFile(
  //     filePath,
  //     outPath,
  //     quality: 70,
  //     minWidth: 600,
  //     minHeight: 600,
  //   );
  //   return File(compressedImage!.path);
  // }

  /// --------------------------
  /// SHOW IMAGE PICKER OPTIONS
  /// --------------------------
  void _showImagePickerOptions() {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) {
        return CupertinoActionSheet(
          title: Text(
            'action'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).normalTextSize,
              fontFamily: AppFontStyle().fontRegular,
              color: AppColor().secondaryText,
            ),
          ),
          actions: [
            // TAKE PHOTO OPTION
            CupertinoActionSheetAction(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.camera_alt, color: AppColor().primaryColor),
                  SizedBox(width: 8),
                  Text(
                    'take_photo'.tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).descriptionLargeSize,
                      fontFamily: AppFontStyle().fontRegular,
                      color: AppColor().primaryColor,
                    ),
                  ),
                ],
              ),
              onPressed: () {
                _pickImage(ImageSource.camera);
                Navigator.of(context).pop();
              },
            ),

            // CHOOSE FROM GALLERY OPTION
            CupertinoActionSheetAction(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.photo_library, color: AppColor().primaryColor),
                  SizedBox(width: 8),
                  Text(
                    'choose_from_gallery'.tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).descriptionLargeSize,
                      fontFamily: AppFontStyle().fontRegular,
                      color: AppColor().primaryColor,
                    ),
                  ),
                ],
              ),
              onPressed: () {
                _pickImage(ImageSource.gallery);
                Navigator.of(context).pop();
              },
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            child: Text(
              'cancel'.tr,
              style: TextStyle(
                fontSize: AppFontSize(context).normalTextSize,
                fontFamily: AppFontStyle().fontMedium,
                color: AppColor().dangerColor,
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        );
      },
    );
  }

  /// --------------------------
  /// HANDLE UPDATE PROFILE USER
  /// --------------------------
  Future<void> updateProfile(BuildContext context) async {
    String formattedDate = '';

    // Check if dateOfBirth.value is not null or empty
    if (_updateProfileTextController.dateOfBirth.value != "null" && _updateProfileTextController.dateOfBirth.value.trim().isNotEmpty) {
      try {
        DateTime dob = DateFormat('dd-MMM-yyyy').parse(_updateProfileTextController.dateOfBirth.value);
        formattedDate = DateFormat('dd-MM-yyyy').format(dob);
      } catch (e) {
        debugPrint('Invalid date format: ${_updateProfileTextController.dateOfBirth.value}');
      }
    }

    await _updateProfileController.updateProfileUser(
      _updateProfileTextController._firstname.text,
      _updateProfileTextController._lastname.text,
      _updateProfileTextController._phoneNumber.text,
      _updateProfileTextController._email.text,
      formattedDate,
      _updateProfileTextController.gender.value,
      selectedImageFile.value,
      context,
    );

    if (_updateProfileController.updateProfile.value.code == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().successColor,
          content: Row(
            children: [
              Icon(Icons.person, color: AppColor().lightCard),
              SizedBox(width: 20),
              Text(
                _updateProfileController.updateProfile.value.message.toString(),
                style: TextStyle(
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontMedium,
                  color: AppColor().lightCard,
                ),
              ),
            ],
          ),
          duration: Duration(seconds: 3),
        ),
      );
      _getProfileController.getUserProfile();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().dangerColor,
          content: Row(
            children: [
              Icon(Icons.person, color: AppColor().lightCard),
              SizedBox(width: 20),
              Text(
                _updateProfileController.updateProfile.value.message.toString(),
                style: TextStyle(
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontMedium,
                  color: AppColor().lightCard,
                ),
              ),
            ],
          ),
          duration: Duration(seconds: 3),
        ),
      );
    }
    FocusManager.instance.primaryFocus?.unfocus();
  }

  /// -----------------
  /// HANDLE FIRST NAME
  /// -----------------
  void handleFirstName(String value) {
    final firstName = value;
    if (firstName.isEmpty) {
      isFirstNameOver.value = true;
    } else if (firstName.length > _maxLengthFirstName) {
      isFirstNameOver.value = true;
    } else {
      isFirstNameOver.value = false;
    }
    // _updateProfileTextController._firstname.text = firstName;
  }

  /// -----------------
  /// HANDLE LAST NAME
  /// -----------------
  void handleLastName(String value) {
    final lastName = value;
    if (lastName.length > _maxLengthLastName) {
      isLastNameOver.value = true;
    } else {
      isLastNameOver.value = false;
    }
  }

  /// ---------------------------
  /// HANDLE EMAIL & PHONE NUMBER
  /// ---------------------------
  void validateEmailAndPhone() {
    final email = _updateProfileTextController._email.text.trim();
    final phone = _updateProfileTextController._phoneNumber.text.trim();

    // Both empty → both required
    if (email.isEmpty && phone.isEmpty) {
      isEmailSyntaxInvalid.value = true;
      isPhoneNumberEmpty.value = true;
      return;
    }

    // Email filled → phone no longer required
    if (email.isNotEmpty) {
      isPhoneNumberEmpty.value = false;
      isEmailSyntaxInvalid.value = !isValidEmail(email);
      return;
    }

    // Phone filled → email no longer required
    if (phone.isNotEmpty) {
      isEmailSyntaxInvalid.value = false;
      isPhoneNumberEmpty.value = !isPhoneNumber(phone);
      return;
    }
  }

  void handleEmail(String value) {
    validateEmailAndPhone();
  }

  void handlePhoneNumber(String value) {
    validateEmailAndPhone();
  }

  bool isValidEmail(String input) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(input);
  }

  bool isPhoneNumber(String input) {
    final trimmed = input.trim();
    final formatOnlyRegex = RegExp(r'^0\d{0,9}$'); // Allow typing from 0 to 10 digits
    final repeatedDigitsRegex = RegExp(r'^(\d)\1{1,9}$');
    return formatOnlyRegex.hasMatch(trimmed) && !repeatedDigitsRegex.hasMatch(trimmed);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Obx(() {
          final userProfile = _getProfileController.getProfile.value.data;
          return Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,

            //* App Bar Section
            appBar: AppBar(
              title: Text(
                'edit_profile'.tr,
                style: TextStyle(
                  fontFamily: AppFontStyle().fontMedium,
                  fontSize: AppFontSize(context).titleSize,
                  color: AppColor().lightCard,
                ),
              ),
              backgroundColor: AppColor().primaryColor,
              scrolledUnderElevation: 0,
              elevation: 0,
              automaticallyImplyLeading: true,
              centerTitle: false,
              iconTheme: IconThemeData(color: AppColor().lightCard),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: TextButton(
                    onPressed: isFormChange && isValid
                        ? () async {
                            await updateProfile(context);
                          }
                        : null,
                    child: Text(
                      'save'.tr,
                      style: TextStyle(
                        fontFamily: AppFontStyle().fontMedium,
                        fontSize: AppFontSize(context).subTitleSize,
                        color: isFormChange && isValid ? AppColor().lightCard : AppColor().lightCard.withOpacity(0.5),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            //* Body Section
            body: userProfile == null
                ? _getProfileController.getProfile.value.code == 404
                    ? noDataWidget(context)
                    : Center(
                        child: CupertinoActivityIndicator(
                          color: AppColor().primaryColor,
                          radius: 14,
                        ),
                      )
                : Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //* Profile Picture (Optional)
                          const SizedBox(height: 40),
                          Center(
                            child: Stack(
                              children: [
                                Container(
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    color: AppTheme().disableTheme,
                                    borderRadius: BorderRadius.circular(100),
                                    border: Border.all(
                                      width: 4,
                                      color: AppColor().lightActive.withOpacity(0.1),
                                      strokeAlign: BorderSide.strokeAlignOutside,
                                    ),
                                  ),
                                  child: Obx(() {
                                    // Check the loading state first
                                    if (isImageLoading.value) {
                                      return Container(
                                        width: 120,
                                        height: 120,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(16),
                                          color: AppTheme().disableTheme.withOpacity(0.5),
                                        ),
                                        child: const Center(
                                          child: CircularProgressIndicator(strokeWidth: 4),
                                        ),
                                      );
                                    }

                                    // If not loading, show the selected image or the network image
                                    final imageFile = selectedImageFile.value;
                                    if (imageFile != null) {
                                      return Image.file(
                                        imageFile,
                                        fit: BoxFit.cover,
                                        width: 120,
                                        height: 120,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Shimmer.fromColors(
                                            baseColor: AppTheme().skeletonbaseColorTheme,
                                            highlightColor: AppTheme().skeletonhighlightColorTheme,
                                            enabled: true,
                                            child: Container(
                                              width: 100,
                                              height: 100,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(16),
                                                color: AppTheme().disableTheme,
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    }

                                    return customImageView(
                                      imageUrl: userProfile.profile ?? '',
                                      width: 120,
                                      height: 120,
                                      isProfile: true,
                                    );
                                  }),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: GestureDetector(
                                    onTap: _showImagePickerOptions,
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: AppColor().primaryColor,
                                        shape: BoxShape.circle,
                                        border: Border.all(color: AppTheme().cardTheme, width: 2),
                                      ),
                                      child: Icon(
                                        Icons.camera_alt,
                                        size: 16,
                                        color: AppColor().lightCard,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 40),

                          //* student code
                          Text(
                            'student_code'.tr,
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontRegular,
                              fontSize: AppFontSize(context).normalTextSize,
                              color: AppColor().secondaryText,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            // controller: _username,
                            // onChanged: (value) => _username.text = value,
                            cursorColor: AppColor().primaryColor,
                            decoration: InputDecoration(
                              enabled: false,
                              contentPadding: const EdgeInsets.all(16),
                              filled: true,
                              fillColor: Get.isDarkMode ? AppColor().darkCard.withOpacity(.5) : AppColor().lightBorder.withOpacity(0.6),
                              hintText: userProfile.studentCode ?? '',
                              hintStyle: TextStyle(
                                fontFamily: AppFontStyle().fontRegular,
                                fontSize: AppFontSize(context).normalTextSize,
                                color: AppColor().secondaryText,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(left: 20.0, right: 15.0),
                                child: Icon(
                                  Icons.contact_emergency,
                                  size: 24,
                                  color: Get.isDarkMode ? AppColor().lightCard : AppColor().primaryColor,
                                ),
                              ),
                            ),
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontRegular,
                              fontSize: AppFontSize(context).normalTextSize,
                              color: AppTheme().textTheme,
                            ),
                          ),
                          const SizedBox(height: 16),

                          //* First name
                          Text(
                            'first_name'.tr,
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontRegular,
                              fontSize: AppFontSize(context).normalTextSize,
                              color: AppColor().secondaryText,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _updateProfileTextController._firstname,
                            onChanged: (value) => handleFirstName(value),
                            cursorColor: AppColor().primaryColor,
                            maxLength: _maxLengthFirstName,
                            autocorrect: false,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(_maxLengthFirstName, maxLengthEnforcement: MaxLengthEnforcement.enforced),
                              FilteringTextInputFormatter.allow(RegExp(r'[\p{Script=Khmer}\p{Script=Han}a-zA-Z0-9 ]', unicode: true)),
                            ],
                            decoration: InputDecoration(
                              counterText: '',
                              contentPadding: const EdgeInsets.all(16),
                              filled: true,
                              fillColor: Get.isDarkMode ? AppColor().darkCard.withOpacity(.5) : AppColor().lightBorder.withOpacity(0.6),
                              hintText: 'first_name'.tr,
                              hintStyle: TextStyle(
                                fontFamily: AppFontStyle().fontRegular,
                                fontSize: AppFontSize(context).normalTextSize,
                                color: AppColor().secondaryText,
                              ),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(left: 20.0, right: 15.0),
                                child: Icon(
                                  Icons.person_2_rounded,
                                  size: 24,
                                  color: Get.isDarkMode ? AppColor().lightCard : AppColor().primaryColor,
                                ),
                              ),
                              suffix: Text(
                                '${_updateProfileTextController._firstname.text.length} / $_maxLengthFirstName', // 2. Custom suffix counter
                                style: TextStyle(fontSize: 12, color: Colors.grey),
                              ),
                              border: textFieldBorder(context, isFirstNameOver.value),
                              focusedBorder: textFieldBorder(context, isFirstNameOver.value),
                              enabledBorder: textFieldBorder(context, isFirstNameOver.value),
                            ),
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontRegular,
                              fontSize: AppFontSize(context).normalTextSize,
                              color: AppTheme().textTheme,
                            ),
                          ),
                          const SizedBox(height: 16),

                          //* Last name
                          Text(
                            'last_name'.tr,
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontRegular,
                              fontSize: AppFontSize(context).normalTextSize,
                              color: AppColor().secondaryText,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _updateProfileTextController._lastname,
                            onChanged: (value) => handleLastName(value),
                            cursorColor: AppColor().primaryColor,
                            autocorrect: false,
                            maxLength: _maxLengthLastName,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(_maxLengthLastName, maxLengthEnforcement: MaxLengthEnforcement.enforced),
                              FilteringTextInputFormatter.allow(RegExp(r'[\p{Script=Khmer}\p{Script=Han}a-zA-Z0-9 ]', unicode: true)),
                            ],
                            decoration: InputDecoration(
                              counterText: '',
                              contentPadding: const EdgeInsets.all(16),
                              filled: true,
                              fillColor: Get.isDarkMode ? AppColor().darkCard.withOpacity(.5) : AppColor().lightBorder.withOpacity(0.6),
                              hintText: 'last_name'.tr,
                              hintStyle: TextStyle(
                                fontFamily: AppFontStyle().fontRegular,
                                fontSize: AppFontSize(context).normalTextSize,
                                color: AppColor().secondaryText,
                              ),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(left: 20.0, right: 15.0),
                                child: Icon(Icons.person_2_rounded, size: 24, color: Get.isDarkMode ? AppColor().lightCard : AppColor().primaryColor),
                              ),
                              suffix: Text(
                                '${_updateProfileTextController._lastname.text.length} / $_maxLengthLastName', // 2. Custom suffix counter
                                style: TextStyle(fontSize: 12, color: Colors.grey),
                              ),
                              border: textFieldBorder(context, isLastNameOver.value),
                              focusedBorder: textFieldBorder(context, isLastNameOver.value),
                              enabledBorder: textFieldBorder(context, isLastNameOver.value),
                            ),
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontRegular,
                              fontSize: AppFontSize(context).normalTextSize,
                              color: AppTheme().textTheme,
                            ),
                          ),
                          const SizedBox(height: 16),

                          //* Email
                          Text(
                            'email'.tr,
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontRegular,
                              fontSize: AppFontSize(context).normalTextSize,
                              color: AppColor().secondaryText,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _updateProfileTextController._email,
                            cursorColor: AppColor().primaryColor,
                            enabled: userProfile.providerType == 'google.com' ? false : true,
                            autocorrect: false,
                            onChanged: (value) => handleEmail(value),
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.all(16),
                              filled: true,
                              fillColor: Get.isDarkMode ? AppColor().darkCard.withOpacity(.5) : AppColor().lightBorder.withOpacity(0.6),
                              hintText: 'email'.tr,
                              hintStyle: TextStyle(
                                fontFamily: AppFontStyle().fontRegular,
                                fontSize: AppFontSize(context).normalTextSize,
                                color: AppColor().secondaryText,
                              ),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(left: 20.0, right: 15.0),
                                child: Icon(
                                  Icons.mail,
                                  size: 24,
                                  color: Get.isDarkMode ? AppColor().lightCard : AppColor().primaryColor,
                                ),
                              ),
                              border: textFieldBorder(context, isEmailSyntaxInvalid.value),
                              focusedBorder: textFieldBorder(context, isEmailSyntaxInvalid.value),
                              enabledBorder: textFieldBorder(context, isEmailSyntaxInvalid.value),
                            ),
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontRegular,
                              fontSize: AppFontSize(context).normalTextSize,
                              color: userProfile.providerType == 'google.com' ? AppColor().secondaryText : AppTheme().textTheme,
                            ),
                          ),
                          const SizedBox(height: 16),

                          //* Phone Number
                          Text(
                            'phone_number'.tr,
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontRegular,
                              fontSize: AppFontSize(context).normalTextSize,
                              color: AppColor().secondaryText,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _updateProfileTextController._phoneNumber,
                            onChanged: (value) {
                              if (value.startsWith("0") && value.length == 1) {
                                isPhoneNumberEmpty.value = false;
                              } else if (isPhoneNumber(value)) {
                                if (value.length >= 2 && value[1] == '0') {
                                  isPhoneNumberEmpty.value = true;
                                } else {
                                  isPhoneNumberEmpty.value = false;
                                }
                              } else if (value.isEmpty && _updateProfileTextController._email.text.isNotEmpty) {
                                isPhoneNumberEmpty.value = false;
                              } else {
                                isPhoneNumberEmpty.value = true;
                              }
                            },
                            cursorColor: AppColor().primaryColor,
                            maxLength: _maxLength,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                            ],
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              counterText: '',
                              suffix: Text(
                                '${_updateProfileTextController._phoneNumber.text.length} / $_maxLength', // 2. Custom suffix counter
                                style: TextStyle(fontSize: 12, color: Colors.grey),
                              ),
                              contentPadding: const EdgeInsets.all(16),
                              filled: true,
                              fillColor: Get.isDarkMode ? AppColor().darkCard.withOpacity(.5) : AppColor().lightBorder.withOpacity(0.6),
                              hintText: _updateProfileTextController._phoneNumber.text != '' ? _updateProfileTextController._phoneNumber.text : 'phone_number'.tr,
                              hintStyle: TextStyle(
                                fontFamily: AppFontStyle().fontRegular,
                                fontSize: AppFontSize(context).normalTextSize,
                                color: AppColor().secondaryText,
                              ),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(left: 20.0, right: 15.0),
                                child: Icon(
                                  Icons.phone_iphone_rounded,
                                  size: 24,
                                  color: Get.isDarkMode ? AppColor().lightCard : AppColor().primaryColor,
                                ),
                              ),
                              border: textFieldBorder(context, isPhoneNumberEmpty.value),
                              focusedBorder: textFieldBorder(context, isPhoneNumberEmpty.value),
                              enabledBorder: textFieldBorder(context, isPhoneNumberEmpty.value),
                            ),
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontRegular,
                              fontSize: AppFontSize(context).normalTextSize,
                              color: AppTheme().textTheme,
                            ),
                          ),
                          const SizedBox(height: 16),

                          //* Date of Birth
                          Text(
                            'date_of_birth'.tr,
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontRegular,
                              fontSize: AppFontSize(context).normalTextSize,
                              color: AppColor().secondaryText,
                            ),
                          ),
                          const SizedBox(height: 8),

                          GestureDetector(
                            onTap: () async {
                              final pickedDate = await showDatePicker(
                                context: context,
                                initialDate: (_updateProfileTextController.dateOfBirth.value.isNotEmpty && _updateProfileTextController.dateOfBirth.value != 'null') ? DateFormat('dd-MMM-yyyy').parse(_updateProfileTextController.dateOfBirth.value) : DateTime.now(),
                                firstDate: DateTime(1900),
                                lastDate: DateTime.now(),
                                builder: (context, child) {
                                  return Theme(
                                    data: ThemeData(
                                      colorScheme: ColorScheme.light(
                                        primary: Colors.blue,
                                        onPrimary: AppTheme().textTheme,
                                        surface: AppTheme().cardTheme,
                                        onSurface: AppTheme().textTheme,
                                      ),
                                      dividerColor: AppTheme().borderTheme,
                                      fontFamily: AppFontStyle().fontMedium,
                                      textButtonTheme: TextButtonThemeData(
                                        style: TextButton.styleFrom(
                                          foregroundColor: Colors.blue,
                                        ),
                                      ),
                                    ),
                                    child: child!,
                                  );
                                },
                              );
                              if (pickedDate != null) _updateProfileTextController.dateOfBirth.value = DateFormat('dd-MMM-yyyy').format(pickedDate);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Get.isDarkMode ? AppColor().darkCard.withOpacity(.5) : AppColor().lightBorder.withOpacity(0.6),
                              ),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 3.0, right: 15.0),
                                    child: Icon(
                                      Icons.date_range,
                                      size: 24,
                                      color: Get.isDarkMode ? AppColor().lightCard : AppColor().primaryColor,
                                    ),
                                  ),
                                  Obx(
                                    () => Text(
                                      _updateProfileTextController.dateOfBirth.value != 'null' ? _updateProfileTextController.dateOfBirth.value : 'date_of_birth'.tr,
                                      style: TextStyle(
                                        fontFamily: AppFontStyle().fontRegular,
                                        fontSize: AppFontSize(context).normalTextSize,
                                        color: _updateProfileTextController.dateOfBirth.value != 'null' ? AppTheme().textTheme : AppColor().secondaryText,
                                      ),
                                    ),
                                  ),
                                  if (_updateProfileTextController.dateOfBirth.value.isNotEmpty || _updateProfileTextController.dateOfBirth.value != '')
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () => _updateProfileTextController.dateOfBirth.value = '',
                                        child: Text(
                                          'clear'.tr,
                                          style: TextStyle(
                                            color: AppColor().dangerColor,
                                            fontSize: AppFontSize(context).normalTextSize,
                                            fontFamily: AppFontStyle().fontRegular,
                                          ),
                                          textAlign: TextAlign.end,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          //* Gender
                          Text(
                            'gender'.tr,
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontRegular,
                              fontSize: AppFontSize(context).normalTextSize,
                              color: AppColor().secondaryText,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Obx(() => Row(
                                children: genderOptions.map((item) {
                                  final genderName = item['gender_name'] as String;
                                  final genderId = item['id'] as int;
                                  final isChipSelected = _updateProfileTextController.gender.value == genderId;

                                  return Padding(
                                    padding: const EdgeInsets.only(right: 10.0),
                                    child: ChoiceChip(
                                      avatar: Icon(
                                        item['icon'],
                                        color: isChipSelected ? AppColor().lightCard : AppTheme().textTheme,
                                      ),
                                      label: Text(
                                        genderName.tr,
                                        style: TextStyle(
                                          color: isChipSelected ? AppColor().lightCard : AppTheme().textTheme,
                                          fontSize: AppFontSize(context).normalTextSize,
                                          fontFamily: AppFontStyle().fontMedium,
                                        ),
                                      ),
                                      selected: isChipSelected,
                                      onSelected: (bool selected) {
                                        _updateProfileTextController.gender.value = selected ? genderId : 0;
                                      },
                                      showCheckmark: false,
                                      selectedColor: AppColor().primaryColor,
                                      backgroundColor: Get.isDarkMode ? AppColor().darkCard.withOpacity(.5) : const Color(0xFFEEF1F6),
                                      side: BorderSide.none,
                                      elevation: 0,
                                      shadowColor: Colors.red,
                                      surfaceTintColor: Colors.red,
                                      pressElevation: 0,
                                    ),
                                  );
                                }).toList(),
                              )),

                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
          );
        }));
  }

  // OUTLINE BORDER
  OutlineInputBorder textFieldBorder(BuildContext context, bool isRequired) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: isRequired ? BorderSide(color: AppColor().dangerColor, width: 1) : BorderSide.none,
    );
  }
}
