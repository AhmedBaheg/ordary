import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_location_dashboard_header.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../manager/supermarket_bloc.dart';
import '../manager/supermarket_event.dart';
import '../manager/supermarket_state.dart';
import '../widgets/supermarket_categories_row.dart';
import '../widgets/supermarket_product_section.dart';
import '../widgets/supermarket_promo_banner.dart';

/// Supermarket overview screen backed by [SupermarketBloc] & mock products.
class SupermarketView extends StatelessWidget {
  const SupermarketView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;
    final currency = l10n.productDetailsCurrency;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<SupermarketBloc, SupermarketState>(
          builder: (context, state) {
            final bloc = context.read<SupermarketBloc>();
            final offers = state
                .filteredProducts(state.offers, lang)
                .map(
                  (e) => (
                    title: e.localizedTitle(lang),
                    price: '${e.priceAmount} $currency',
                  ),
                )
                .toList();
            final popular = state
                .filteredProducts(state.popular, lang)
                .map(
                  (e) => (
                    title: e.localizedTitle(lang),
                    price: '${e.priceAmount} $currency',
                  ),
                )
                .toList();

            return ListView(
              padding: EdgeInsets.fromLTRB(
                AppDimensions.homePaddingHorizontal,
                AppDimensions.spacingMd,
                AppDimensions.homePaddingHorizontal,
                AppDimensions.spacingLg,
              ),
              children: [
                AppLocationDashboardHeader(
                  showPinIcon: true,
                  onLocationTap: () => context.push(Routes.locationPicker),
                  onDashboardTap: () => context.canPop()
                      ? context.pop()
                      : context.go(Routes.home),
                ),
                SizedBox(height: AppDimensions.spacingMd),
                AppSearchBar(
                  hintText: l10n.supermarketSearchHint,
                  onChanged: (v) => bloc.add(UpdateSupermarketSearch(v)),
                ),
                SizedBox(height: AppDimensions.spacingLg),
                SupermarketPromoBanner(
                  onTap: () => context.push(Routes.storeDetails),
                ),
                SizedBox(height: AppDimensions.spacingLg),
                SupermarketCategoriesRow(
                  selectedIndex: state.selectedCategoryIndex,
                  onCategoryTap: (i) {
                    bloc.add(SelectSupermarketCategory(i));
                    context.push(Routes.storeDetails);
                  },
                ),
                SizedBox(height: AppDimensions.spacingLg),
                SupermarketProductSection(
                  title: l10n.homeSpecialOffers,
                  actionLabel: l10n.homeViewAll,
                  items: offers,
                  imageHeight: AppDimensions.supermarketOfferImageSize,
                  onActionTap: () => context.push(Routes.products),
                  onItemTap: () => context.push(Routes.storeDetails),
                ),
                if (offers.isNotEmpty && popular.isNotEmpty)
                  SizedBox(height: AppDimensions.spacingLg),
                SupermarketProductSection(
                  title: l10n.supermarketMostPopular,
                  actionLabel: l10n.homeViewAll,
                  items: popular,
                  imageHeight: AppDimensions.supermarketPopularImageHeight,
                  onActionTap: () => context.push(Routes.products),
                  onItemTap: () => context.push(Routes.storeDetails),
                ),
                if (offers.isEmpty && popular.isEmpty)
                  Center(
                    child: Text(
                      l10n.productsEmptyResult,
                      style: AppTextStyles.bodySmall,
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
