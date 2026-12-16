import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Discount coupon input row with red Apply CTA on [PaymentView].
class PaymentCouponBox extends StatelessWidget {
  const PaymentCouponBox({
    super.key,
    required this.controller,
    required this.onApply,
  });

  final TextEditingController controller;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.paymentCouponTitle, style: AppTextStyles.homeStoreTitle),
        SizedBox(height: AppDimensions.spacingSm),
        Container(
          padding: EdgeInsetsDirectional.only(
            start: AppDimensions.inputPaddingHorizontal,
            end: 8.w,
            top: 6.h,
            bottom: 6.h,
          ),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  style: AppTextStyles.bodyMedium,
                  decoration: InputDecoration(
                    filled: false,
                    hintText: l10n.paymentCouponHint,
                    hintStyle: AppTextStyles.caption,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    isCollapsed: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              SizedBox(width: AppDimensions.spacingTiny),
              SizedBox(
                width: AppDimensions.paymentApplyButtonWidth,
                height: AppDimensions.paymentApplyButtonHeight,
                child: ElevatedButton(
                  onPressed: onApply,
                  child: Text(
                    l10n.paymentApply,
                    style: AppTextStyles.buttonCompact,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
