import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Discount offer card with badge and favorite toggle on Pharmacy screen.
class PharmacyOfferDiscountCard extends StatelessWidget {
  const PharmacyOfferDiscountCard({
    super.key,
    required this.badgeText,
    required this.placeholderText,
    required this.isFavorite,
    required this.favoriteLabel,
    required this.onFavoriteTap,
    this.onTap,
  });

  final String badgeText;
  final String placeholderText;
  final bool isFavorite;
  final String favoriteLabel;
  final VoidCallback onFavoriteTap;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppDimensions.pharmacyOfferHeight,
        padding: EdgeInsets.fromLTRB(10.w, 10.h, 10.w, 20.h),
        decoration: BoxDecoration(
          color: AppColors.secondaryLight,
          borderRadius: BorderRadius.circular(AppDimensions.homeCardRadius),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface.withValues(alpha: 0.72),
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          ),
          child: Stack(
            children: [
              Center(
                child: Text(placeholderText, style: AppTextStyles.caption),
              ),
              PositionedDirectional(
                top: 0,
                end: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    badgeText,
                    style: AppTextStyles.homeBannerCaption,
                  ),
                ),
              ),
              PositionedDirectional(
                top: 8.h,
                start: 8.w,
                child: Semantics(
                  button: true,
                  label: favoriteLabel,
                  child: GestureDetector(
                    onTap: onFavoriteTap,
                    child: Icon(
                      isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      size: 18.r,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
