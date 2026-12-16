import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../manager/cart_quantity_cubit.dart';
import 'cart_summary_box.dart';

/// Bottom totals box and Confirm Orders CTA for [CartItemsView].
class CartItemsFooter extends StatelessWidget {
  const CartItemsFooter({
    super.key,
    required this.state,
    required this.currency,
    required this.onConfirmTap,
  });

  final CartQuantityState state;
  final String currency;
  final VoidCallback onConfirmTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.homePaddingHorizontal,
        AppDimensions.spacingSm,
        AppDimensions.homePaddingHorizontal,
        AppDimensions.spacingLg,
      ),
      child: Column(
        children: [
          CartSummaryBox(
            rows: [
              (
                label: l10n.cartItemsPriceLabel,
                value: '${state.itemsSubtotal} $currency',
                valueColor: null,
              ),
              (
                label: l10n.cartDeliveryLabel,
                value: '${state.activeDeliveryFee} $currency',
                valueColor: null,
              ),
            ],
            totalLabel: l10n.cartTotalLabel,
            totalValue: '${state.itemsTotal} $currency',
          ),
          SizedBox(height: AppDimensions.spacingLg),
          AppPrimaryButton(
            text: l10n.cartConfirmOrders,
            onPressed: onConfirmTap,
          ),
        ],
      ),
    );
  }
}
