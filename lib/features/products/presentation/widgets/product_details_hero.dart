import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Product hero image card with favorite button and gallery page badge.
class ProductDetailsHero extends StatelessWidget {
  const ProductDetailsHero({
    super.key,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.homeCardRadius),
      child: Stack(
        children: [
          Image.asset(
            AppAssets.mcdonaldsMeal,
            width: double.infinity,
            height: AppDimensions.productHeroHeight,
            fit: BoxFit.cover,
          ),
          PositionedDirectional(
            top: 12.h,
            end: 12.w,
            child: Semantics(
              button: true,
              label: l10n.productDetailsFavoriteLabel,
              child: GestureDetector(
                onTap: onFavoriteTap,
                child: Container(
                  width: 34.r,
                  height: 34.r,
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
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
          ),
          PositionedDirectional(
            bottom: 12.h,
            start: 12.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppColors.textPrimary.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text('1 / 3', style: AppTextStyles.homeBannerCaption),
            ),
          ),
        ],
      ),
    );
  }
}
