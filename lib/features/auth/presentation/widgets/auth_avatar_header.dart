import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Centered circular red avatar badge displayed at the top of auth screens.
class AuthAvatarHeader extends StatelessWidget {
  const AuthAvatarHeader({super.key, this.useTallBody = false});

  final bool useTallBody;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: AppDimensions.authAvatarSize,
        height: AppDimensions.authAvatarSize,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.primary,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppAssets.avatarHead, width: 16.w, height: 16.w),
            SizedBox(height: 3.h),
            SvgPicture.asset(
              useTallBody
                  ? AppAssets.avatarBodyTall
                  : AppAssets.avatarBodyCompact,
              width: useTallBody ? 26.w : 24.w,
            ),
          ],
        ),
      ),
    );
  }
}
