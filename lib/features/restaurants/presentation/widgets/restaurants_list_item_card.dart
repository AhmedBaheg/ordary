import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Individual restaurant card displaying placeholder image, name, rating, and ETA.
class RestaurantsListItemCard extends StatelessWidget {
  const RestaurantsListItemCard({
    super.key,
    required this.name,
    required this.rating,
    required this.deliveryTime,
    required this.imageLabel,
    this.onTap,
  });

  final String name;
  final String rating;
  final String deliveryTime;
  final String imageLabel;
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
        child: Row(
          children: [
            Container(
              width: AppDimensions.restaurantsItemImageWidth,
              height: AppDimensions.restaurantsItemImageHeight,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              ),
              alignment: Alignment.center,
              child: Text(imageLabel, style: AppTextStyles.caption),
            ),
            SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.homeStoreTitle,
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(rating, style: AppTextStyles.homePrice),
                      SizedBox(width: 2.w),
                      Icon(
                        Icons.star_rounded,
                        size: 13.r,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  Text(deliveryTime, style: AppTextStyles.caption),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
