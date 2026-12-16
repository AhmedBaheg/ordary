import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Menu item card displayed inside the Restaurant Details screen.
class RestaurantMealCard extends StatelessWidget {
  const RestaurantMealCard({
    super.key,
    required this.title,
    required this.rating,
    required this.price,
    this.onTap,
    this.onAddTap,
  });

  final String title;
  final String rating;
  final String price;
  final VoidCallback? onTap;
  final VoidCallback? onAddTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.homeCardRadius),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              child: Image.asset(
                AppAssets.mcdonaldsMeal,
                width: AppDimensions.restaurantMealImageWidth,
                height: AppDimensions.restaurantMealImageHeight,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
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
                  SizedBox(height: 4.h),
                  Text(price, style: AppTextStyles.homeCardTitle),
                ],
              ),
            ),
            Semantics(
              button: true,
              label: l10n.productsAddLabel,
              child: GestureDetector(
                onTap: onAddTap ?? onTap,
                child: Container(
                  width: AppDimensions.productsAddButtonSize,
                  height: AppDimensions.productsAddButtonSize,
                  decoration: const BoxDecoration(
                    color: AppColors.containerBG,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: SvgPicture.asset(
                    AppAssets.plusIcon,
                    width: AppDimensions.plusIconSize,
                    height: AppDimensions.plusIconSize,
                    colorFilter: const ColorFilter.mode(
                      AppColors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
