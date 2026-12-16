import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'cart_quantity_stepper.dart';

/// Store item row with quantity stepper and circular thumbnail on Checkout.
class CheckoutStoreItemRow extends StatelessWidget {
  const CheckoutStoreItemRow({
    super.key,
    required this.storeName,
    required this.itemName,
    required this.priceLabel,
    required this.quantity,
    required this.onDecrement,
  });

  final String storeName;
  final String itemName;
  final String priceLabel;
  final int quantity;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(storeName, style: AppTextStyles.homeCardTitle),
              SizedBox(height: AppDimensions.spacingXxs),
              Text(
                itemName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodySmall,
              ),
              SizedBox(height: AppDimensions.spacingXxs),
              Text(priceLabel, style: AppTextStyles.homeCardTitle),
            ],
          ),
        ),
        SizedBox(width: AppDimensions.spacingSm),
        CartQuantityStepper(quantity: quantity, onDecrement: onDecrement),
        SizedBox(width: AppDimensions.spacingSm),
        Container(
          width: AppDimensions.checkoutItemImageSize,
          height: AppDimensions.checkoutItemImageSize,
          decoration: const BoxDecoration(
            color: AppColors.background,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(l10n.checkoutImageWord, style: AppTextStyles.caption),
        ),
      ],
    );
  }
}
