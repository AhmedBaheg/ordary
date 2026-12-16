import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/rewards_entity.dart';

/// Left/start vertical discount badge pill inside [CouponCard].
class CouponDiscountBadge extends StatelessWidget {
  const CouponDiscountBadge({super.key, required this.coupon});

  final CouponEntity coupon;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isRed = coupon.highlightPrimary;
    final fg = isRed ? AppColors.onPrimary : AppColors.primary;
    final sub = isRed ? AppColors.secondaryLight : AppColors.primary;

    return Container(
      width: AppDimensions.rewardsCouponBadgeWidth,
      height: AppDimensions.rewardsCouponBadgeHeight,
      decoration: BoxDecoration(
        color: isRed ? AppColors.primary : AppColors.background,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            coupon.badgeValue,
            style: AppTextStyles.headlineMedium.copyWith(color: fg),
          ),
          SizedBox(height: 4.h),
          Text(
            coupon.isPercentage
                ? l10n.couponsDiscountWord
                : l10n.couponsCurrencyOff,
            textAlign: TextAlign.center,
            style: AppTextStyles.caption.copyWith(color: sub),
          ),
        ],
      ),
    );
  }
}
