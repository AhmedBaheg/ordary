import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Tinted prefix badge with a container-drawn phone icon for the login field.
class AuthPhoneDeviceBadge extends StatelessWidget {
  const AuthPhoneDeviceBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.all(1.w),
      width: AppDimensions.phoneBadgeWidth,
      height: AppDimensions.inputHeight,
      decoration: BoxDecoration(
        color: AppColors.containerBG,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      ),
      alignment: Alignment.center,
      child: Container(
        width: AppDimensions.phoneGlyphWidth,
        height: AppDimensions.phoneGlyphHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3.r),
          border: Border.all(color: AppColors.primary, width: 1.5),
        ),
        alignment: Alignment.bottomCenter,
        padding: EdgeInsets.only(bottom: 3.h),
        child: Container(
          width: AppDimensions.phoneGlyphDotSize,
          height: AppDimensions.phoneGlyphDotSize,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}
