import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Top product summary row inside [CartProductQuickDialog].
class CartModalProductHeader extends StatelessWidget {
  const CartModalProductHeader({
    super.key,
    required this.title,
    required this.unitPrice,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  final String title;
  final int unitPrice;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: AppDimensions.cartModalImageWidth,
          height: AppDimensions.cartModalImageHeight,
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.spacingTiny),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          ),
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.supermarketProductPlaceholder,
                style: AppTextStyles.caption,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 2.h),
              Text(
                l10n.supermarketProductPlaceholderEn,
                style: AppTextStyles.caption,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        SizedBox(width: AppDimensions.spacingSm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.titleLarge,
              ),
              SizedBox(height: AppDimensions.spacingXs),
              Row(
                mainAxisSize: MainAxisSize.min,
                textDirection: TextDirection.ltr,
                children: [
                  for (var i = 0; i < 5; i++)
                    Icon(
                      Icons.star_rounded,
                      size: 14.r,
                      color: AppColors.primary,
                    ),
                  SizedBox(width: 4.w),
                  Text('4.5', style: AppTextStyles.homePrice),
                ],
              ),
              SizedBox(height: AppDimensions.spacingXs),
              Text(
                '$unitPrice ${l10n.productDetailsCurrency}',
                style: AppTextStyles.titleMedium,
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: onFavoriteTap,
          child: Icon(
            isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            size: 22.r,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
