import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'payment_delivery_card.dart';

/// Selectable delivery type cards (Home Delivery vs Store Pickup) on Payment.
class PaymentDeliverySection extends StatelessWidget {
  const PaymentDeliverySection({
    super.key,
    required this.isHomeDelivery,
    required this.onChanged,
  });

  final bool isHomeDelivery;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currency = l10n.productDetailsCurrency;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.paymentDeliveryType, style: AppTextStyles.homeStoreTitle),
        SizedBox(height: AppDimensions.spacingSm),
        Row(
          children: [
            Expanded(
              child: PaymentDeliveryCard(
                title: l10n.paymentHomeDelivery,
                subtitle: '20 $currency',
                isSelected: isHomeDelivery,
                onTap: () => onChanged(true),
              ),
            ),
            SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: PaymentDeliveryCard(
                title: l10n.paymentStorePickup,
                subtitle: l10n.paymentFree,
                isSelected: !isHomeDelivery,
                onTap: () => onChanged(false),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
