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
import '../manager/restaurants_bloc.dart';
import '../manager/restaurants_event.dart';
import '../manager/restaurants_state.dart';
import '../widgets/restaurants_featured_section.dart';
import '../widgets/restaurants_list_section.dart';
import '../widgets/restaurants_special_offer_card.dart';

/// Restaurants listing screen backed by [RestaurantsBloc] and mock data.
class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key});

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<RestaurantsBloc, RestaurantsState>(
          builder: (context, state) {
            final bloc = context.read<RestaurantsBloc>();
            return ListView(
              padding: EdgeInsets.fromLTRB(
                AppDimensions.homePaddingHorizontal,
                AppDimensions.spacingMd,
                AppDimensions.homePaddingHorizontal,
                AppDimensions.spacingLg,
              ),
              children: [
                AppLocationDashboardHeader(
                  onDashboardTap: () => context.canPop()
                      ? context.pop()
                      : context.go(Routes.home),
                  onLocationTap: () => context.push(Routes.locationPicker),
                ),
                SizedBox(height: AppDimensions.spacingMd),
                AppSearchBar(
                  controller: _searchController,
                  hintText: l10n.restaurantsSearchHint,
                  onChanged: (v) => bloc.add(UpdateRestaurantsSearch(v)),
                ),
                SizedBox(height: AppDimensions.spacingMd),
                Container(
                  height: AppDimensions.restaurantsAdHeight,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.homeCardRadius,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    l10n.restaurantsAdBanner,
                    style: AppTextStyles.bodySmall,
                  ),
                ),
                SizedBox(height: AppDimensions.spacingLg),
                RestaurantsFeaturedSection(
                  featured: state.featured,
                  onRestaurantTap: () => context.push(Routes.restaurantDetails),
                ),
                SizedBox(height: AppDimensions.spacingLg),
                RestaurantsSpecialOfferCard(
                  onTap: () => context.push(Routes.restaurantDetails),
                ),
                SizedBox(height: AppDimensions.spacingLg),
                RestaurantsListSection(
                  restaurants: state.filteredNearby(l10n.localeName),
                  onItemTap: () => context.push(Routes.restaurantDetails),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
