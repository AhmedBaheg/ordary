import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/cart_entity.dart';
import 'payment_fee_row.dart';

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
              PaymentFeeRow(
                label: l10n.paymentVatLabel,
                value: '£ ${payment.vatAmount}',
              ),
              SizedBox(height: AppDimensions.spacingXs),
              PaymentFeeRow(
                label: l10n.checkoutDiscountLabel,
                value: '- £ ${payment.discountAmount}',
                isDiscount: true,
              ),
              SizedBox(height: AppDimensions.spacingXs),
              PaymentFeeRow(
                label: l10n.paymentDeliveryFeeLabel,
                value: isHomeDelivery ? '+ ${payment.homeDeliveryFee}' : '0',
              ),
              SizedBox(height: AppDimensions.spacingXs),
              PaymentFeeRow(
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
