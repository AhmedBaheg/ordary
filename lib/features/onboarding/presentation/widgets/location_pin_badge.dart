import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Circular halo pin illustration displayed on [LocationPermissionView].
class LocationPinBadge extends StatelessWidget {
  const LocationPinBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimensions.permissionHaloSize,
      height: AppDimensions.permissionHaloSize,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primaryLight,
      ),
      alignment: Alignment.center,
      child: Container(
        width: AppDimensions.permissionCircleSize,
        height: AppDimensions.permissionCircleSize,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.primary,
        ),
        alignment: Alignment.center,
        child: SvgPicture.asset(
          AppAssets.locationIcon,
          width: 28.w,
          height: 36.h,
          colorFilter: const ColorFilter.mode(
            AppColors.onPrimary,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
