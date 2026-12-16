import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_dimensions.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Shared full-width action button supporting primary and secondary styling.
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.height,
    this.backgroundColor,
    this.foregroundColor,
    this.textStyle,
    this.borderRadius,
    this.isLoading = false,
  });

  final String text;
  final VoidCallback? onPressed;
  final double? height;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final TextStyle? textStyle;
  final double? borderRadius;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final resolvedRadius = borderRadius ?? AppDimensions.radiusXl;
    final resolvedForeground = foregroundColor ?? AppColors.onPrimary;

    return SizedBox(
      width: double.infinity,
      height: height ?? AppDimensions.buttonHeight,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.primary,
          foregroundColor: resolvedForeground,
          textStyle: textStyle ?? AppTextStyles.button,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(resolvedRadius),
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: 20.w,
                height: 20.w,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: resolvedForeground,
                ),
              )
            : Text(text),
      ),
    );
  }
}
