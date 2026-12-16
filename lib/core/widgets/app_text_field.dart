import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Shared labeled text form field styled consistently with the app theme.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    this.labelText,
    this.labelStyle,
    this.hintText,
    this.hintStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.isCompact = false,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.borderRadius,
    this.contentPadding,
    this.autovalidateMode,
    this.minLines,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String? labelText;
  final TextStyle? labelStyle;
  final String? hintText;
  final TextStyle? hintStyle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final bool isCompact;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final double? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final AutovalidateMode? autovalidateMode;
  final int? minLines;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? AppDimensions.radiusLg;
    final defaultPadding = isCompact
        ? EdgeInsets.all(AppDimensions.inputCompactPadding)
        : EdgeInsets.symmetric(
            horizontal: AppDimensions.inputPaddingHorizontal,
            vertical: AppDimensions.inputPaddingVertical,
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null) ...[
          Text(labelText!, style: labelStyle ?? AppTextStyles.labelMedium),
          SizedBox(height: AppDimensions.spacingXs),
        ],
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          minLines: minLines,
          maxLines: maxLines,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          validator: validator,
          autovalidateMode: autovalidateMode,
          style: AppTextStyles.bodyMedium,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: hintStyle ?? AppTextStyles.caption,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            filled: true,
            fillColor: AppColors.surface,
            contentPadding: contentPadding ?? defaultPadding,
            border: _border(radius, AppColors.border),
            enabledBorder: _border(radius, AppColors.border),
            focusedBorder: _border(radius, AppColors.primary, width: 1.5),
            errorBorder: _border(radius, AppColors.error),
            focusedErrorBorder: _border(radius, AppColors.error, width: 1.5),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder _border(double radius, Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
