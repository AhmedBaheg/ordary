import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Promo banner placeholder card on the Supermarket overview screen.
class SupermarketPromoBanner extends StatelessWidget {
  const SupermarketPromoBanner({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppDimensions.supermarketPromoOuterHeight,
        padding: EdgeInsets.all(AppDimensions.spacingSm),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        ),
        child: Container(
          height: AppDimensions.supermarketPromoInnerHeight,
          decoration: BoxDecoration(
            color: AppColors.secondaryButton,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          ),
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.supermarketPromoTitle,
                style: AppTextStyles.linkBold,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 4.h),
              Text(
                l10n.supermarketPromoSubtitle,
                style: AppTextStyles.caption,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
