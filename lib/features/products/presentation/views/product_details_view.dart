import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../manager/products_bloc.dart';
import '../manager/products_state.dart';
import '../widgets/product_details_header.dart';
import '../widgets/product_details_hero.dart';
import '../widgets/product_details_options_section.dart';
import '../widgets/product_details_summary.dart';
import '../widgets/product_quantity_bar.dart';

/// Item details screen backed by [ProductsBloc] with size/add-on/qty controls.
class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({super.key});

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  bool _isFavorite = false;
  int _selectedSizeIndex = 1;
  final Set<int> _selectedAddons = {2};
  int _quantity = 1;

  void _toggleAddon(int index) {
    setState(() {
      if (!_selectedAddons.remove(index)) _selectedAddons.add(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;
    final currency = l10n.productDetailsCurrency;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            ProductDetailsHeader(
              onCartTap: () => context.push(Routes.cart),
              onBackTap: () =>
                  context.canPop() ? context.pop() : context.go(Routes.home),
            ),
            Expanded(
              child: BlocBuilder<ProductsBloc, ProductsState>(
                builder: (context, state) {
                  final details = state.details;
                  final unitPrice = details?.basePrice ?? 200;
                  final sizes =
                      details?.localizedSizes(lang) ??
                      [
                        l10n.productDetailsSize100,
                        l10n.productDetailsSize200,
                        l10n.productDetailsSize300,
                      ];
                  final addons =
                      details?.localizedAddons(lang) ??
                      [
                        l10n.productDetailsAddonKetchup,
                        l10n.productDetailsAddonMayo,
                        l10n.productDetailsAddonCheese,
                      ];
                  return ListView(
                    padding: EdgeInsets.fromLTRB(
                      AppDimensions.homePaddingHorizontal,
                      AppDimensions.spacingXs,
                      AppDimensions.homePaddingHorizontal,
                      AppDimensions.spacingLg,
                    ),
                    children: [
                      ProductDetailsHero(
                        isFavorite: _isFavorite,
                        onFavoriteTap: () =>
                            setState(() => _isFavorite = !_isFavorite),
                      ),
                      SizedBox(height: AppDimensions.spacingMd),
                      ProductDetailsSummary(
                        title:
                            details?.localizedTitle(lang) ??
                            l10n.productDetailsBurgerTitle,
                        category:
                            details?.localizedCategory(lang) ??
                            l10n.productDetailsCategory,
                        priceLabel: '$unitPrice $currency',
                      ),
                      SizedBox(height: AppDimensions.spacingMd),
                      ProductDetailsOptionsSection(
                        title: l10n.productDetailsSizesTitle,
                        options: sizes,
                        isSelected: (i) => _selectedSizeIndex == i,
                        onOptionTap: (i) =>
                            setState(() => _selectedSizeIndex = i),
                      ),
                      SizedBox(height: AppDimensions.spacingMd),
                      ProductDetailsOptionsSection(
                        title: l10n.productDetailsAddonsTitle,
                        options: addons,
                        isAddon: true,
                        isSelected: _selectedAddons.contains,
                        onOptionTap: _toggleAddon,
                      ),
                      SizedBox(height: AppDimensions.spacing18),
                      ProductQuantityBar(
                        quantity: _quantity,
                        totalPrice: unitPrice * _quantity,
                        onIncrement: () => setState(() => _quantity++),
                        onDecrement: () {
                          if (_quantity > 1) setState(() => _quantity--);
                        },
                      ),
                      SizedBox(height: AppDimensions.spacingMd),
                      AppPrimaryButton(
                        text: l10n.productDetailsAddToCart,
                        height: AppDimensions.buttonHeightCompact,
                        onPressed: () {},
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
