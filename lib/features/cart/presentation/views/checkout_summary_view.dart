import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../manager/cart_bloc.dart';
import '../manager/cart_quantity_cubit.dart';
import '../manager/cart_state.dart';
import '../widgets/cart_add_more_row.dart';
import '../widgets/cart_red_header.dart';
import '../widgets/cart_summary_box.dart';
import '../widgets/checkout_store_item_row.dart';

/// Checkout Summary screen backed by [CartBloc] and [CartQuantityCubit].
class CheckoutSummaryView extends StatelessWidget {
  const CheckoutSummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;
    final currency = l10n.productDetailsCurrency;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, cartState) {
          final storeItem = cartState.checkoutItem;
          return BlocBuilder<CartQuantityCubit, CartQuantityState>(
            builder: (context, qtyState) {
              final cubit = context.read<CartQuantityCubit>();
              final discount = storeItem?.discount ?? 5;
              final addons = storeItem?.addons ?? 5;
              final discountValue = qtyState.checkoutQty == 0
                  ? '0 $currency'
                  : '− $discount $currency';
              final addonsValue = qtyState.checkoutQty == 0
                  ? '0 $currency'
                  : '+ $addons $currency';

              return Column(
                children: [
                  CartRedHeader(
                    title: l10n.cartTitle,
                    actionLabel: l10n.cartClearAll,
                    onActionTap: cubit.clearCheckout,
                    onBackTap: () => context.canPop()
                        ? context.pop()
                        : context.go(Routes.cart),
                  ),
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.all(
                        AppDimensions.homePaddingHorizontal,
                      ),
                      children: [
                        if (qtyState.checkoutQty > 0 && storeItem != null) ...[
                          CheckoutStoreItemRow(
                            storeName: storeItem.localizedStoreName(lang),
                            itemName: storeItem.localizedItemName(lang),
                            priceLabel: '${storeItem.unitPrice} $currency',
                            quantity: qtyState.checkoutQty,
                            onDecrement: cubit.decrementCheckout,
                          ),
                          SizedBox(height: AppDimensions.spacingMd),
                          Divider(color: AppColors.border),
                          SizedBox(height: AppDimensions.spacingMd),
                        ] else ...[
                          Center(
                            child: Text(
                              l10n.cartEmptyMessage,
                              style: AppTextStyles.bodySmall,
                            ),
                          ),
                          SizedBox(height: AppDimensions.spacingMd),
                        ],
                        CartAddMoreRow(
                          label: l10n.checkoutAddMoreProducts,
                          labelStyle: AppTextStyles.bodyMedium,
                          onTap: () => context.push(Routes.products),
                        ),
                        SizedBox(height: AppDimensions.spacingLg),
                        CartSummaryBox(
                          title: l10n.checkoutOrderSummary,
                          rows: [
                            (
                              label: l10n.checkoutProductPriceLabel,
                              value: '${qtyState.checkoutSubtotal} $currency',
                              valueColor: null,
                            ),
                            (
                              label: l10n.checkoutDiscountLabel,
                              value: discountValue,
                              valueColor: AppColors.success,
                            ),
                            (
                              label: l10n.checkoutAddonsLabel,
                              value: addonsValue,
                              valueColor: null,
                            ),
                          ],
                          totalLabel: l10n.cartTotalLabel,
                          totalValue: '${qtyState.checkoutTotal} $currency',
                        ),
                      ],
                    ),
                  ),
                  SafeArea(
                    top: false,
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        AppDimensions.homePaddingHorizontal,
                        AppDimensions.spacingSm,
                        AppDimensions.homePaddingHorizontal,
                        AppDimensions.spacingLg,
                      ),
                      child: AppPrimaryButton(
                        text: l10n.checkoutContinueToPayment,
                        onPressed: () => context.push(Routes.payment),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
