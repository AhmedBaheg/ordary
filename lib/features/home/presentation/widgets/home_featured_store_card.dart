import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Individual featured store card displayed inside [HomeFeaturedStoresSection].
class HomeFeaturedStoreCard extends StatelessWidget {
  const HomeFeaturedStoreCard({
    super.key,
    required this.name,
    required this.category,
    required this.rating,
    required this.logoPath,
    this.onTap,
  });

  final String name;
  final String category;
  final String rating;
  final String logoPath;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(
          minHeight: AppDimensions.homeStoreCardHeight,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.inputCompactPadding,
          vertical: AppDimensions.spacingMd,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.homeCardRadius),
          border: Border.all(color: AppColors.border.withValues(alpha: 0.6)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.homeStoreTitle,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    category,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySmall,
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(rating, style: AppTextStyles.homePrice),
                      SizedBox(width: 4.w),
                      Icon(
                        Icons.star_rounded,
                        size: 15.r,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            Image.asset(
              logoPath,
              width: AppDimensions.homeStoreLogoSize,
              height: AppDimensions.homeStoreLogoSize,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
