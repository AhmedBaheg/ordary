import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_store_metrics_row.dart';

/// White rounded restaurant summary card overlapping the cover image bottom edge.
class RestaurantDetailsInfoCard extends StatelessWidget {
  const RestaurantDetailsInfoCard({super.key});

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
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusSheet),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                child: Image.asset(
                  AppAssets.mcdonaldsLogo,
                  width: AppDimensions.restaurantLogoSize,
                  height: AppDimensions.restaurantLogoSize,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: AppDimensions.spacingMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.restaurantsMcDonalds,
                      style: AppTextStyles.titleMedium,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      l10n.restaurantDetailsCategory,
                      style: AppTextStyles.caption,
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('4.5', style: AppTextStyles.homePrice),
                        SizedBox(width: 2.w),
                        Icon(
                          Icons.star_rounded,
                          size: 14.r,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.spacingLg),
          AppStoreMetricsRow(
            rating: '4.5',
            locationWidget: Text(
              l10n.restaurantDetailsLocationValue,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.homeCardTitle,
            ),
            deliveryTime: l10n.restaurantsDeliveryTimeMcd,
          ),
        ],
      ),
    );
  }
}
