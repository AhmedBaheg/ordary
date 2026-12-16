import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Product card on the Store Details screen with heart toggle and '+' add button.
class StoreProductItemCard extends StatelessWidget {
  const StoreProductItemCard({
    super.key,
    required this.title,
    required this.storeName,
    required this.priceLabel,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.onAddTap,
    required this.onTap,
  });

  final String title;
  final String storeName;
  final String priceLabel;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback onAddTap;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppDimensions.spacingMd),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: AppDimensions.storeProductImageWidth,
              height: AppDimensions.storeProductImageHeight,
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              decoration: BoxDecoration(
                color: AppColors.secondaryLight,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              ),
              alignment: Alignment.center,
              child: Text(
                l10n.supermarketProductPlaceholder,
                style: AppTextStyles.caption,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(width: AppDimensions.spacingMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.homeStoreTitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 6.h),
                  Text(storeName, style: AppTextStyles.caption),
                  SizedBox(height: 6.h),
                  Text(priceLabel, style: AppTextStyles.homeStoreTitle),
                ],
              ),
            ),
            SizedBox(width: AppDimensions.spacingSm),
            SizedBox(
              height: AppDimensions.storeProductImageHeight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Semantics(
                    button: true,
                    label: l10n.productDetailsFavoriteLabel,
                    child: GestureDetector(
                      onTap: onFavoriteTap,
                      child: Icon(
                        isFavorite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        size: 22.r,
                        color: isFavorite
                            ? AppColors.primary
                            : AppColors.textMuted,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: onAddTap,
                    child: Container(
                      width: AppDimensions.storeAddButtonSize,
                      height: AppDimensions.storeAddButtonSize,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.add_rounded,
                        size: 18.r,
                        color: AppColors.onPrimary,
                      ),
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
