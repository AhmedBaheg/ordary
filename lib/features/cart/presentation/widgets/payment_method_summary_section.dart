import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/cart_entity.dart';
import 'payment_fee_summary_card.dart';

/// Payment method selector, fee summary card, and total card on PaymentView.
class PaymentMethodSummarySection extends StatelessWidget {
  const PaymentMethodSummarySection({
    super.key,
    required this.payment,
    required this.isCashSelected,
    required this.isHomeDelivery,
    required this.onPaymentMethodChanged,
  });

  final PaymentBreakdownEntity payment;
  final bool isCashSelected;
  final bool isHomeDelivery;
  final ValueChanged<bool> onPaymentMethodChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.paymentMethodTitle, style: AppTextStyles.homeStoreTitle),
        SizedBox(height: AppDimensions.spacingSm),
        Row(
          children: [
            Expanded(
              child: _PaymentMethodTile(
                label: l10n.paymentCardWallet,
                isSelected: !isCashSelected,
                onTap: () => onPaymentMethodChanged(false),
              ),
            ),
            SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: _PaymentMethodTile(
                label: l10n.paymentCash,
                isSelected: isCashSelected,
                onTap: () => onPaymentMethodChanged(true),
              ),
            ),
          ],
        ),
        SizedBox(height: AppDimensions.spacingLg),
        PaymentFeeSummaryCard(payment: payment, isHomeDelivery: isHomeDelivery),
      ],
    );
  }
}

class _PaymentMethodTile extends StatelessWidget {
  const _PaymentMethodTile({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppDimensions.paymentMethodCardHeight,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.secondaryLight : AppColors.background,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          border: isSelected ? Border.all(color: AppColors.primary) : null,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: isSelected
              ? AppTextStyles.labelSmall
              : AppTextStyles.bodySmall,
        ),
      ),
    );
  }
}
