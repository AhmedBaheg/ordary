import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_details_cover_header.dart';
import '../../../../core/widgets/app_filter_chips.dart';
import '../manager/restaurants_bloc.dart';
import '../manager/restaurants_event.dart';
import '../manager/restaurants_state.dart';
import '../widgets/restaurant_details_info_card.dart';
import '../widgets/restaurant_meal_card.dart';

/// Restaurant details screen backed by [RestaurantsBloc] and mock menu meals.
class RestaurantDetailsView extends StatelessWidget {
  const RestaurantDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currency = l10n.productDetailsCurrency;
    final filters = [
      l10n.productsFilterAll,
      l10n.restaurantFilterBurgers,
      l10n.restaurantFilterMeals,
      l10n.restaurantFilterDrinks,
    ];

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: BlocBuilder<RestaurantsBloc, RestaurantsState>(
        builder: (context, state) {
          final bloc = context.read<RestaurantsBloc>();
          return SingleChildScrollView(
            padding: EdgeInsets.only(bottom: AppDimensions.spacingLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppDetailsCoverHeader(
                  coverHeight: AppDimensions.restaurantCoverHeight,
                  coverChild: Image.asset(
                    AppAssets.mcdonaldsCover,
                    width: double.infinity,
                    height: AppDimensions.restaurantCoverHeight,
                    fit: BoxFit.cover,
                  ),
                  onBackTap: () => context.canPop()
                      ? context.pop()
                      : context.go(Routes.restaurants),
                ),
                const RestaurantDetailsInfoCard(),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.homePaddingHorizontal,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.restaurantDetailsAllProducts,
                        style: AppTextStyles.homeSectionTitle,
                      ),
                      SizedBox(height: AppDimensions.spacingMd),
                      AppFilterChips(
                        labels: filters,
                        selectedIndex: state.selectedFilterIndex,
                        chipHeight: 34.h,
                        onSelected: (i) => bloc.add(SelectRestaurantsFilter(i)),
                      ),
                      SizedBox(height: AppDimensions.spacingMd),
                      for (var i = 0; i < state.meals.length; i++) ...[
                        if (i > 0) SizedBox(height: AppDimensions.spacingMd),
                        RestaurantMealCard(
                          title: state.meals[i].localizedTitle(l10n.localeName),
                          rating: state.meals[i].rating,
                          price: '${state.meals[i].priceAmount} $currency',
                          onTap: () => context.push(Routes.productDetails),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
