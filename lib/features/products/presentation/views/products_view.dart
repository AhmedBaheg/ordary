import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_filter_chips.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../manager/products_bloc.dart';
import '../manager/products_event.dart';
import '../manager/products_state.dart';
import '../widgets/products_header.dart';
import '../widgets/products_item_card.dart';

/// Products catalog screen backed by [ProductsBloc] & mock products repository.
class ProductsView extends StatefulWidget {
  const ProductsView({super.key});

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<ProductsView> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currency = l10n.productDetailsCurrency;
    final filters = [
      l10n.productsFilterAll,
      l10n.productsFilterBread,
      l10n.productsFilterFlour,
    ];

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            ProductsHeader(
              onBackTap: () =>
                  context.canPop() ? context.pop() : context.go(Routes.home),
            ),
            Expanded(
              child: BlocBuilder<ProductsBloc, ProductsState>(
                builder: (context, state) {
                  final bloc = context.read<ProductsBloc>();
                  final visible = state.filteredItems(l10n.localeName);
                  return ListView(
                    padding: EdgeInsets.fromLTRB(
                      AppDimensions.homePaddingHorizontal,
                      AppDimensions.spacingMd,
                      AppDimensions.homePaddingHorizontal,
                      AppDimensions.spacingLg,
                    ),
                    children: [
                      AppSearchBar(
                        controller: _searchController,
                        hintText: l10n.productsSearchHint,
                        onChanged: (v) => bloc.add(UpdateProductsSearch(v)),
                      ),
                      SizedBox(height: AppDimensions.spacingMd),
                      AppFilterChips(
                        labels: filters,
                        selectedIndex: state.selectedFilterIndex,
                        onSelected: (i) => bloc.add(SelectProductsFilter(i)),
                      ),
                      SizedBox(height: AppDimensions.spacing18),
                      if (visible.isEmpty)
                        Center(
                          child: Text(
                            l10n.productsEmptyResult,
                            style: AppTextStyles.bodySmall,
                          ),
                        )
                      else
                        for (var i = 0; i < visible.length; i++) ...[
                          if (i > 0) SizedBox(height: AppDimensions.spacingMd),
                          ProductsItemCard(
                            imagePath: visible[i].imagePath,
                            title: visible[i].localizedTitle(l10n.localeName),
                            subtitle: visible[i].localizedSubtitle(
                              l10n.localeName,
                            ),
                            price: '${visible[i].priceAmount} $currency',
                            onAddTap: () => context.push(Routes.productDetails),
                          ),
                        ],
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
