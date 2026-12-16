import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/restaurant_entity.dart';
import 'restaurants_list_item_card.dart';

/// Nearby restaurants list section rendered inside [RestaurantsView].
class RestaurantsListSection extends StatelessWidget {
  const RestaurantsListSection({
    super.key,
    required this.restaurants,
    required this.onItemTap,
  });

  final List<RestaurantItemEntity> restaurants;
  final VoidCallback onItemTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.restaurantsSectionTitle,
          style: AppTextStyles.homeSectionTitle,
        ),
        SizedBox(height: AppDimensions.spacingMd),
        if (restaurants.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingLg),
            child: Center(
              child: Text(
                l10n.restaurantsEmptyResult,
                style: AppTextStyles.bodySmall,
              ),
            ),
          )
        else
          for (var i = 0; i < restaurants.length; i++) ...[
            if (i > 0) SizedBox(height: AppDimensions.spacingMd),
            RestaurantsListItemCard(
              name: restaurants[i].localizedName(lang),
              rating: restaurants[i].rating,
              deliveryTime: restaurants[i].localizedEta(lang),
              imageLabel: l10n.restaurantsShortImagePlaceholder,
              onTap: onItemTap,
            ),
          ],
      ],
    );
  }
}
