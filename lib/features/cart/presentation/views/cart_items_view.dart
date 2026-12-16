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
import '../widgets/cart_empty_state.dart';
import '../widgets/cart_item_card.dart';
import '../widgets/cart_items_header.dart';
import '../widgets/cart_product_quick_dialog.dart';
import '../widgets/cart_summary_box.dart';

/// Cart Items screen backed by [CartBloc] catalog & [CartQuantityCubit] qty.
class CartItemsView extends StatelessWidget {
  const CartItemsView({super.key, this.onBackTap});

  final VoidCallback? onBackTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;
    final currency = l10n.productDetailsCurrency;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: BlocBuilder<CartBloc, CartState>(
          builder: (context, cartState) {
            return BlocBuilder<CartQuantityCubit, CartQuantityState>(
              builder: (context, qtyState) {
                final cubit = context.read<CartQuantityCubit>();
                final visible = [
                  for (var i = 0; i < cartState.cartItems.length; i++)
                    if (qtyState.quantityForItem(i) > 0)
                      (index: i, item: cartState.cartItems[i]),
                ];
                return Column(
                  children: [
                    CartItemsHeader(
                      onBackTap:
                          onBackTap ??
                          () => context.canPop()
                              ? context.pop()
                              : context.go(Routes.home),
                    ),
                    Divider(color: AppColors.border),
                    Expanded(
                      child: visible.isEmpty
                          ? CartEmptyState(
                              onStartShopping:
                                  onBackTap ??
                                  () => context.canPop()
                                      ? context.pop()
                                      : context.go(Routes.home),
                            )
                          : ListView(
                              padding: EdgeInsets.all(
                                AppDimensions.homePaddingHorizontal,
                              ),
                              children: [
                                for (var i = 0; i < visible.length; i++) ...[
                                  if (i > 0)
                                    SizedBox(height: AppDimensions.spacingMd),
                                  CartItemCard(
                                    title: visible[i].item.localizedTitle(lang),
                                    subtitle: visible[i].item.localizedSubtitle(
                                      lang,
                                    ),
                                    priceLabel:
                                        '${visible[i].item.unitPrice} $currency',
                                    quantity: qtyState.quantityForItem(
                                      visible[i].index,
                                    ),
                                    onDecrement: () =>
                                        cubit.decrementItem(visible[i].index),
                                    onTap: () => CartProductQuickDialog.show(
                                      context,
                                      itemIndex: visible[i].index,
                                      title: visible[i].item.localizedTitle(
                                        lang,
                                      ),
                                      unitPrice: visible[i].item.unitPrice,
                                    ),
                                  ),
                                ],
                                SizedBox(height: AppDimensions.spacingLg),
                                CartAddMoreRow(
                                  label: l10n.cartAddMoreItems,
                                  labelStyle: AppTextStyles.homeBannerCta,
                                  onTap: () => context.push(Routes.products),
                                ),
                              ],
                            ),
                    ),
                    if (visible.isNotEmpty)
                      _buildFooter(context, l10n, qtyState, currency),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildFooter(
    BuildContext context,
    AppLocalizations l10n,
    CartQuantityState state,
    String currency,
  ) {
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
            onPressed: () => context.push(Routes.checkoutSummary),
          ),
        ],
      ),
    );
  }
}
