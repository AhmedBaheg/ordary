import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_inline_filters.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../../../../core/widgets/app_search_icon.dart';
import '../../../../core/widgets/app_square_icon_button.dart';
import '../manager/supermarket_bloc.dart';
import '../manager/supermarket_event.dart';
import '../manager/supermarket_state.dart';
import 'store_product_item_card.dart';

/// Products header, search toggle, filters & Metro product list on StoreDetailsView.
class StoreProductsSection extends StatelessWidget {
  const StoreProductsSection({super.key, required this.state});

  final SupermarketState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;
    final storeCurrency = lang == 'ar' ? 'E£' : l10n.productDetailsCurrency;
    final bloc = context.read<SupermarketBloc>();
    final visible = state.filteredStoreProducts(lang);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.homePaddingHorizontal,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.restaurantDetailsAllProducts,
                style: AppTextStyles.homeSectionTitle,
              ),
              AppSquareIconButton(
                label: l10n.storeSearchLabel,
                backgroundColor: AppColors.secondaryLight,
                onTap: () => bloc.add(const ToggleStoreSearch()),
                child: const AppSearchIcon(
                  colorFilter: ColorFilter.mode(
                    AppColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
          ),
          if (state.showStoreSearch) ...[
            SizedBox(height: AppDimensions.spacingMd),
            AppSearchBar(
              hintText: l10n.storeSearchLabel,
              onChanged: (v) => bloc.add(UpdateStoreSearch(v)),
            ),
          ],
          SizedBox(height: AppDimensions.spacingMd),
          AppInlineFilters(
            labels: [l10n.productsFilterAll, l10n.storeFilterDetergents],
            selectedIndex: state.selectedStoreFilter,
            onSelected: (i) => bloc.add(SelectStoreFilter(i)),
          ),
          SizedBox(height: AppDimensions.spacingMd),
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
              StoreProductItemCard(
                title: visible[i].item.localizedTitle(lang),
                storeName: l10n.storeNameMetro,
                priceLabel: '${visible[i].item.priceAmount} $storeCurrency',
                isFavorite:
                    visible[i].index < state.productFavorites.length &&
                    state.productFavorites[visible[i].index],
                onFavoriteTap: () =>
                    bloc.add(ToggleStoreProductFavorite(visible[i].index)),
                onAddTap: () => bloc.add(
                  AddStoreProductToCart(visible[i].item.priceAmount),
                ),
                onTap: () => context.push(Routes.productDetails),
              ),
            ],
        ],
      ),
    );
  }
}
