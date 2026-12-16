import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Special offer highlight banner on the Restaurants screen.
class RestaurantsSpecialOfferCard extends StatelessWidget {
  const RestaurantsSpecialOfferCard({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.restaurantsSpecialOffersTitle,
          style: AppTextStyles.homeSectionTitle,
        ),
        SizedBox(height: AppDimensions.spacingMd),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.spacingMd,
              vertical: AppDimensions.spacingMd,
            ),
            decoration: BoxDecoration(
              color: AppColors.secondaryLight,
              borderRadius: BorderRadius.circular(AppDimensions.homeCardRadius),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.restaurantsOfferTitle,
                        style: AppTextStyles.homeStoreTitle,
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        l10n.restaurantsOfferSubtitle,
                        style: AppTextStyles.bodySmall,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppDimensions.spacingSm),
                Container(
                  width: AppDimensions.restaurantsOfferImageWidth,
                  height: AppDimensions.restaurantsOfferImageHeight,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    l10n.restaurantsOfferImagePlaceholder,
                    style: AppTextStyles.caption,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
