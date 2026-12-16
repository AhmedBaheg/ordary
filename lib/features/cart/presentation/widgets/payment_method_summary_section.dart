import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/cart_entity.dart';
import 'payment_fee_summary_card.dart';
import 'payment_method_tile.dart';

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
              child: PaymentMethodTile(
                label: l10n.paymentCardWallet,
                isSelected: !isCashSelected,
                onTap: () => onPaymentMethodChanged(false),
              ),
            ),
            SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: PaymentMethodTile(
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
