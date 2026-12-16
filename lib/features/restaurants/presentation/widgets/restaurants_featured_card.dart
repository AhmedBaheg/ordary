import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Card widget displaying a single featured restaurant inside [RestaurantsFeaturedSection].
class RestaurantsFeaturedCard extends StatelessWidget {
  const RestaurantsFeaturedCard({
    super.key,
    required this.name,
    required this.rating,
    required this.placeholderLabel,
    this.onTap,
  });

  final String name;
  final String rating;
  final String placeholderLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Container(
              height: AppDimensions.restaurantsFeaturedImageHeight,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              ),
              alignment: Alignment.center,
              child: Text(placeholderLabel, style: AppTextStyles.caption),
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                Expanded(
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.homeCardTitle,
                  ),
                ),
                SizedBox(width: 4.w),
                Text(rating, style: AppTextStyles.homePrice),
                SizedBox(width: 2.w),
                Icon(Icons.star_rounded, size: 13.r, color: AppColors.primary),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
