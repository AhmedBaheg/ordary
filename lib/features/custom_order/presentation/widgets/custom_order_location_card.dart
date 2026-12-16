import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Soft-blue location picker card displaying a target crosshair badge.
class CustomOrderLocationCard extends StatelessWidget {
  const CustomOrderLocationCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.hasLocation,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool hasLocation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final badgeSize = AppDimensions.permissionCardIconSize;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(
          minHeight: AppDimensions.customOrderLocationCardHeight,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.spacingMd,
          vertical: AppDimensions.spacingMd,
        ),
        decoration: BoxDecoration(
          color: AppColors.secondaryLight,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
        ),
        child: Row(
          children: [
            Container(
              width: badgeSize,
              height: badgeSize,
              decoration: const BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SvgPicture.asset(
                    AppAssets.gpsCrosshairTicks,
                    width: AppDimensions.customOrderCrosshairSize,
                    height: AppDimensions.customOrderCrosshairSize,
                  ),
                  SvgPicture.asset(
                    AppAssets.gpsTargetRing,
                    width: 14.r,
                    height: 14.r,
                  ),
                  SvgPicture.asset(
                    AppAssets.gpsTargetDot,
                    width: 5.r,
                    height: 5.r,
                  ),
                ],
              ),
            ),
            SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(title, style: AppTextStyles.homeStoreTitle),
                  SizedBox(height: 2.h),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.caption.copyWith(
                      color: hasLocation
                          ? AppColors.textPrimary
                          : AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
