import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Hero summary card displaying convertible points balance & star badge.
class PointsHeroCard extends StatelessWidget {
  const PointsHeroCard({super.key, required this.points});

  final int points;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      constraints: BoxConstraints(
        minHeight: AppDimensions.rewardsHeroCardHeight,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingLg,
        vertical: AppDimensions.spacingMd,
      ),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      ),
      child: Row(
        children: [
          Container(
            width: AppDimensions.rewardsPointsCircleSize,
            height: AppDimensions.rewardsPointsCircleSize,
            decoration: const BoxDecoration(
              color: AppColors.secondaryLight,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(
              Icons.star_rounded,
              size: 64.r,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: AppDimensions.spacingLg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.pointsConvertibleLabel,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textMuted,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '$points',
                  style: AppTextStyles.displayLarge.copyWith(fontSize: 38.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
