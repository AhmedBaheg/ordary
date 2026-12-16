import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/restaurant_entity.dart';
import 'restaurants_featured_card.dart';

/// Displays the two featured restaurant cards side-by-side.
class RestaurantsFeaturedSection extends StatelessWidget {
  const RestaurantsFeaturedSection({
    super.key,
    required this.featured,
    this.onRestaurantTap,
  });

  final List<FeaturedRestaurantEntity> featured;
  final VoidCallback? onRestaurantTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.restaurantsFeaturedTitle,
          style: AppTextStyles.homeSectionTitle,
        ),
        SizedBox(height: AppDimensions.spacingMd),
        Row(
          children: [
            for (var i = 0; i < featured.length; i++) ...[
              if (i > 0) SizedBox(width: AppDimensions.spacingSm),
              Expanded(
                child: RestaurantsFeaturedCard(
                  name: featured[i].localizedName(lang),
                  rating: featured[i].rating,
                  placeholderLabel: l10n.restaurantsImagePlaceholder,
                  onTap: onRestaurantTap,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
