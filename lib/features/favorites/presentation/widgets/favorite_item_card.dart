import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/favorite_entity.dart';

/// Unified favorite item card supporting both products and stores cleanly.
class FavoriteItemCard extends StatelessWidget {
  const FavoriteItemCard({
    super.key,
    required this.item,
    required this.onRemoveTap,
  });

  final FavoriteItemEntity item;
  final VoidCallback onRemoveTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;

    return Container(
      constraints: BoxConstraints(
        minHeight: AppDimensions.favoritesCardMinHeight,
      ),
      padding: EdgeInsets.all(AppDimensions.spacingSm),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: AppDimensions.favoritesImageWidth,
            height: AppDimensions.favoritesImageHeight,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            ),
            alignment: Alignment.center,
            child: Text(
              l10n.checkoutImageWord,
              style: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
            ),
          ),
          SizedBox(width: AppDimensions.spacingMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.localizedTitle(lang),
                  style: AppTextStyles.homeCardTitle,
                ),
                SizedBox(height: 6.h),
                Text(
                  item.localizedSubtitle(lang),
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textMuted,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  item.localizedAccent(lang),
                  style: AppTextStyles.homeBannerCta,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onRemoveTap,
            icon: Icon(Icons.favorite, size: 22.r, color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}
