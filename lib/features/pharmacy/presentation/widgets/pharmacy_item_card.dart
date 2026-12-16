import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Shared list card for pharmacy stores and pharmacy medicine items.
class PharmacyItemCard extends StatelessWidget {
  const PharmacyItemCard({
    super.key,
    required this.title,
    required this.rating,
    required this.imageLabel,
    required this.isFavorite,
    required this.onFavoriteTap,
    this.price,
    this.imageHeight,
    this.onTap,
  });

  final String title;
  final String rating;
  final String imageLabel;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final String? price;
  final double? imageHeight;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          border: Border.all(color: AppColors.secondaryLight),
        ),
        child: Row(
          children: [
            Container(
              width: AppDimensions.pharmacyItemImageWidth,
              height: imageHeight ?? AppDimensions.pharmacyItemImageHeight,
              decoration: BoxDecoration(
                color: AppColors.secondaryLight,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              ),
              alignment: Alignment.center,
              child: Text(
                imageLabel,
                textAlign: TextAlign.center,
                style: AppTextStyles.caption,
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
                  SizedBox(height: 6.h),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    textDirection: TextDirection.ltr,
                    children: [
                      Icon(
                        Icons.star_rounded,
                        size: 13.r,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: 2.w),
                      Text(rating, style: AppTextStyles.homePrice),
                    ],
                  ),
                  if (price != null) ...[
                    SizedBox(height: 6.h),
                    Text(price!, style: AppTextStyles.homeCardTitle),
                  ],
                ],
              ),
            ),
            Semantics(
              button: true,
              label: l10n.productDetailsFavoriteLabel,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onFavoriteTap,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                  child: Icon(
                    isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    size: 26.r,
                    color: isFavorite
                        ? AppColors.primary
                        : AppColors.textSecondary,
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
