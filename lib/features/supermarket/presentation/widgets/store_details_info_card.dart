import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_square_icon_button.dart';
import '../../../../core/widgets/app_store_metrics_row.dart';

/// Overlapping white store summary card with Favorite/Share actions & metrics.
class StoreDetailsInfoCard extends StatelessWidget {
  const StoreDetailsInfoCard({
    super.key,
    required this.isFavorite,
    required this.onFavoriteTap,
    this.onShareTap,
  });

  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback? onShareTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.homePaddingHorizontal,
        AppDimensions.spacingXs,
        AppDimensions.homePaddingHorizontal,
        AppDimensions.spacingLg,
      ),
      color: AppColors.surface,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.storeLogoSize,
                height: AppDimensions.storeLogoSize,
                decoration: BoxDecoration(
                  color: AppColors.secondaryLight,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                ),
                alignment: Alignment.center,
                child: Text(
                  l10n.storeCoverWord,
                  style: AppTextStyles.homePrice,
                ),
              ),
              SizedBox(width: AppDimensions.spacingSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.storeNameMetro, style: AppTextStyles.titleLarge),
                    SizedBox(height: 2.h),
                    Text(l10n.storeSubtitleMetro, style: AppTextStyles.caption),
                    SizedBox(height: 6.h),
                    Wrap(
                      spacing: AppDimensions.spacingTiny,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(l10n.storeMinOrder, style: AppTextStyles.caption),
                        Text(
                          l10n.storeZeroPrice,
                          style: AppTextStyles.homeBannerCta,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              AppSquareIconButton(
                label: l10n.productDetailsFavoriteLabel,
                backgroundColor: AppColors.secondaryLight,
                onTap: onFavoriteTap,
                child: Icon(
                  isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  size: 19.r,
                  color: isFavorite ? AppColors.primary : AppColors.textMuted,
                ),
              ),
              SizedBox(width: AppDimensions.spacingTiny),
              AppSquareIconButton(
                label: l10n.pharmacyShareLabel,
                backgroundColor: AppColors.secondaryButton,
                onTap: onShareTap ?? () {},
                child: SvgPicture.asset(
                  AppAssets.shareIcon,
                  width: 18.r,
                  height: 18.r,
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.spacingMd),
          Divider(color: AppColors.secondaryLight),
          SizedBox(height: AppDimensions.spacingMd),
          AppStoreMetricsRow(
            rating: '0.0',
            locationWidget: Container(
              width: 10.r,
              height: 10.r,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
            deliveryTime: l10n.storeDeliveryTime,
          ),
        ],
      ),
    );
  }
}
