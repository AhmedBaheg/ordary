import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Floating GPS recenter button using the layered target SVG assets.
class LocationGpsButton extends StatelessWidget {
  const LocationGpsButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final size = AppDimensions.mapGpsButtonSize;

    return Material(
      color: AppColors.surface,
      shape: const CircleBorder(side: BorderSide(color: AppColors.border)),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SvgPicture.asset(
                AppAssets.gpsCrosshairTicks,
                width: 28.w,
                height: 28.w,
              ),
              SvgPicture.asset(
                AppAssets.gpsTargetRing,
                width: 18.w,
                height: 18.w,
              ),
              SvgPicture.asset(AppAssets.gpsTargetDot, width: 6.w, height: 6.w),
            ],
          ),
        ),
      ),
    );
  }
}
