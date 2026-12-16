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
import 'pharmacy_action_buttons.dart';

/// Overlapping white summary card with actions on the Pharmacy Details screen.
class PharmacyDetailsInfoCard extends StatelessWidget {
  const PharmacyDetailsInfoCard({
    super.key,
    required this.isFavorite,
    required this.onFavoriteTap,
    this.onShareTap,
    this.onContactTap,
    this.onPrescriptionTap,
  });

  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback? onShareTap;
  final VoidCallback? onContactTap;
  final VoidCallback? onPrescriptionTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.homePaddingHorizontal,
        AppDimensions.spacing18,
        AppDimensions.homePaddingHorizontal,
        AppDimensions.spacingLg,
      ),
      color: AppColors.surface,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.restaurantLogoSize,
                height: AppDimensions.restaurantLogoSize,
                decoration: BoxDecoration(
                  color: AppColors.secondaryLight,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                ),
                alignment: Alignment.center,
                child: Text(
                  l10n.pharmacyBadgeWord,
                  style: AppTextStyles.homePrice,
                ),
              ),
              SizedBox(width: AppDimensions.spacingSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.pharmacyDetailsName,
                      style: AppTextStyles.titleLarge,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      l10n.pharmacyDetailsSubtitle,
                      style: AppTextStyles.caption,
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
                  color: AppColors.primary,
                ),
              ),
              SizedBox(width: AppDimensions.spacingTiny),
              AppSquareIconButton(
                label: l10n.pharmacyShareLabel,
                backgroundColor: AppColors.secondaryLight,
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
            rating: '4.5',
            locationWidget: Container(
              width: 10.r,
              height: 10.r,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
            deliveryTime: l10n.pharmacyDeliveryTime,
          ),
          SizedBox(height: AppDimensions.spacingMd),
          PharmacyActionButtons(
            onContactTap: onContactTap,
            onPrescriptionTap: onPrescriptionTap,
          ),
        ],
      ),
    );
  }
}
