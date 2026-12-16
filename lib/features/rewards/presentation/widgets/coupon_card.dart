import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/rewards_entity.dart';
import 'coupon_discount_badge.dart';

/// Available coupon card showing discount badge, details, & copy code CTA.
class CouponCard extends StatelessWidget {
  const CouponCard({super.key, required this.coupon, required this.onCopyCode});

  final CouponEntity coupon;
  final VoidCallback onCopyCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;
    final muted = AppTextStyles.caption.copyWith(color: AppColors.textMuted);

    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingMd),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          CouponDiscountBadge(coupon: coupon),
          SizedBox(width: AppDimensions.spacingMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  coupon.localizedTitle(lang),
                  style: AppTextStyles.homeStoreTitle,
                ),
                SizedBox(height: 4.h),
                Text(coupon.localizedLine1(lang), style: muted),
                SizedBox(height: 2.h),
                Text(coupon.localizedLine2(lang), style: muted),
                SizedBox(height: AppDimensions.spacingXs),
                _codeActionsWrap(l10n),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _codeActionsWrap(AppLocalizations l10n) => Align(
    alignment: AlignmentDirectional.centerEnd,
    child: Wrap(
      alignment: WrapAlignment.end,
      spacing: AppDimensions.spacingSm,
      runSpacing: 6.h,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onCopyCode,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 4.h),
            child: Text(
              l10n.couponsCopyCode,
              style: AppTextStyles.homeBannerCta,
            ),
          ),
        ),
        Container(
          constraints: BoxConstraints(minWidth: 96.w, minHeight: 30.h),
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Text(
            coupon.code,
            textAlign: TextAlign.center,
            style: AppTextStyles.homeBannerCta,
          ),
        ),
      ],
    ),
  );
}
