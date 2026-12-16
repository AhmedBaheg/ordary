import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/routing/routes.dart';
import '../manager/home_bloc.dart';
import '../manager/home_state.dart';
import 'home_categories_section.dart';
import 'home_featured_stores_section.dart';
import 'home_location_header.dart';
import 'home_promo_banner.dart';
import 'home_search_bar.dart';
import 'home_special_offers_section.dart';

/// Primary scrollable content of the Home tab backed by [HomeBloc].
class HomeTabBody extends StatelessWidget {
  const HomeTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppDimensions.homePaddingHorizontal,
          AppDimensions.spacingMd,
          AppDimensions.homePaddingHorizontal,
          AppDimensions.spacingLg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const HomeLocationHeader(),
            SizedBox(height: AppDimensions.spacing18),
            const HomeSearchBar(),
            SizedBox(height: AppDimensions.spacing18),
            HomePromoBanner(onShopNowTap: () => context.push(Routes.products)),
            SizedBox(height: AppDimensions.spacingLg),
            HomeCategoriesSection(
              onCategoryChanged: (index) {
                if (index == HomeCategoriesSection.restaurantsIndex) {
                  context.push(Routes.restaurants);
                } else if (index == HomeCategoriesSection.pharmacyIndex) {
                  context.push(Routes.pharmacy);
                } else if (index == HomeCategoriesSection.supermarketIndex) {
                  context.push(Routes.supermarket);
                } else {
                  context.push(Routes.customOrder);
                }
              },
            ),
            SizedBox(height: AppDimensions.spacingLg),
            BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                if (state is! HomeLoaded) {
                  return const SizedBox.shrink();
                }
                return Column(
                  children: [
                    HomeFeaturedStoresSection(
                      stores: state.overview.stores,
                      onViewAllTap: () => context.push(Routes.supermarket),
                      onStoreTap: () => context.push(Routes.storeDetails),
                    ),
                    SizedBox(height: AppDimensions.spacingLg),
                    HomeSpecialOffersSection(
                      offers: state.overview.offers,
                      onViewAllTap: () => context.push(Routes.products),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
