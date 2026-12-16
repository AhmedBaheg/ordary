import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/cart_entity.dart';

/// Fee breakdown and Total Amount cards displayed on [PaymentView].
class PaymentFeeSummaryCard extends StatelessWidget {
  const PaymentFeeSummaryCard({
    super.key,
    required this.payment,
    required this.isHomeDelivery,
  });

  final PaymentBreakdownEntity payment;
  final bool isHomeDelivery;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final total = payment.totalFor(isHomeDelivery: isHomeDelivery);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.cardPaddingHorizontal,
            vertical: AppDimensions.cardPaddingVertical,
          ),
          decoration: BoxDecoration(
            color: AppColors.secondaryLight,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          ),
          child: Column(
            children: [
              _FeeRow(
                label: l10n.paymentVatLabel,
                value: '£ ${payment.vatAmount}',
              ),
              SizedBox(height: AppDimensions.spacingXs),
              _FeeRow(
                label: l10n.checkoutDiscountLabel,
                value: '- £ ${payment.discountAmount}',
                isDiscount: true,
              ),
              SizedBox(height: AppDimensions.spacingXs),
              _FeeRow(
                label: l10n.paymentDeliveryFeeLabel,
                value: isHomeDelivery ? '+ ${payment.homeDeliveryFee}' : '0',
              ),
              SizedBox(height: AppDimensions.spacingXs),
              _FeeRow(
                label: l10n.paymentServiceFeeLabel,
                value: '+ ${payment.serviceFee}',
              ),
            ],
          ),
        ),
        SizedBox(height: AppDimensions.spacingMd),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.cardPaddingHorizontal,
            vertical: AppDimensions.cardPaddingVertical,
          ),
          decoration: BoxDecoration(
            color: AppColors.secondaryLight,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.paymentTotalAmountLabel, style: AppTextStyles.caption),
              SizedBox(height: 4.h),
              Text(
                '$total ${l10n.productDetailsCurrency}',
                style: AppTextStyles.productsPrice,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FeeRow extends StatelessWidget {
  const _FeeRow({
    required this.label,
    required this.value,
    this.isDiscount = false,
  });

  final String label;
  final String value;
  final bool isDiscount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodySmall),
        Text(
          value,
          textDirection: TextDirection.ltr,
          style: isDiscount
              ? AppTextStyles.labelSmall.copyWith(color: AppColors.success)
              : AppTextStyles.labelSmall.copyWith(color: AppColors.textPrimary),
        ),
      ],
    );
  }
}
