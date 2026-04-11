import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomTextInput extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool? isRequired;
  final TextInputType? keyboardType;
  final bool? autocorrect;
  final bool? obscureText;
  final IconData? prefixIcon;
  final Color? prefixIconColor;
  final IconData? suffixIcon;
  final Color? suffixIconColor;
  final VoidCallback? suffixOnPressed;
  final double? borderRadius;
  final double? borderWidth;
  final Color? borderColor;
  final bool? filled;
  final Color? filledColor;
  final EdgeInsetsGeometry? contentPadding;
  final ValueChanged<String>? onChanged;

  const CustomTextInput({
    super.key,
    required this.controller,
    required this.label,
    this.onChanged,
    this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.autocorrect = false,
    this.contentPadding,
    this.isRequired = false,
    this.suffixIcon,
    this.suffixOnPressed,
    this.borderRadius,
    this.borderWidth,
    this.borderColor,
    this.obscureText,
    this.prefixIconColor,
    this.suffixIconColor,
    this.filled,
    this.filledColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
        controller: controller,
        keyboardType: keyboardType,
        cursorColor: AppTheme().textTheme,
        onChanged: onChanged,
        autocorrect: autocorrect,
        obscureText: obscureText ?? false,
        decoration: InputDecoration(
          filled: filled ?? false,
          fillColor: filledColor ?? AppTheme().cardTheme,
          contentPadding: contentPadding ?? EdgeInsets.symmetric(horizontal: 24.0, vertical: context.isTablet ? 16.0 : 14.0),
          prefixIcon: prefixIcon == null
              ? null
              : Padding(
                  padding: const EdgeInsets.only(left: 20.0, right: 10.0),
                  child: Icon(prefixIcon, size: 24, color: prefixIconColor ?? AppColor().primaryColor),
                ),
          suffixIcon: suffixIcon == null
              ? null
              : GestureDetector(
                  onTap: suffixOnPressed,
                  child: Icon(suffixIcon, size: 24, color: suffixIconColor ?? AppColor().secondaryText),
                ),

          // Label in text field
          label: RichText(
            text: TextSpan(
              text: label.tr,
              style: TextStyle(
                fontSize: AppFontSize(context).normalTextSize,
                fontFamily: AppFontStyle().fontRegular,
                color: AppColor().secondaryText,
              ),
              children: !isRequired! ? null : [TextSpan(text: ' *', style: TextStyle(color: Colors.red))],
            ),
          ),
          enabledBorder: _buildBorder(context, borderRadius, borderWidth, borderColor),
          focusedBorder: _buildBorder(context, borderRadius, borderWidth, borderColor),
        ),
        style: TextStyle(
          fontSize: AppFontSize(context).normalTextSize,
          fontFamily: AppFontStyle().fontRegular,
          color: AppTheme().textTheme,
        ));
  }
}

OutlineInputBorder _buildBorder(BuildContext context, double? borderRadius, double? borderWidth, Color? borderColor) {
  return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? 16.0),
      borderSide: BorderSide(
        color: borderColor ?? AppColor().secondaryText.withOpacity(0.5),
        width: borderWidth ?? 1.0,
      ));
}
