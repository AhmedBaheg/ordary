import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/pharmacy_entity.dart';
import 'pharmacy_item_card.dart';

/// Nearby pharmacies list section displayed on [PharmacyView].
class PharmacyListSection extends StatelessWidget {
  const PharmacyListSection({
    super.key,
    required this.pharmacies,
    required this.favorites,
    required this.onToggleFavorite,
    required this.onItemTap,
  });

  final List<({int index, PharmacyEntity item})> pharmacies;
  final List<bool> favorites;
  final ValueChanged<int> onToggleFavorite;
  final VoidCallback onItemTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.pharmacySectionTitle, style: AppTextStyles.homeSectionTitle),
        SizedBox(height: AppDimensions.spacingMd),
        if (pharmacies.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingLg),
            child: Center(
              child: Text(
                l10n.pharmacyEmptyResult,
                style: AppTextStyles.bodySmall,
              ),
            ),
          )
        else
          for (var i = 0; i < pharmacies.length; i++) ...[
            if (i > 0) SizedBox(height: AppDimensions.spacingMd),
            PharmacyItemCard(
              title: pharmacies[i].item.localizedName(lang),
              rating: pharmacies[i].item.rating,
              imageLabel: l10n.pharmacyLogoPlaceholder,
              isFavorite:
                  pharmacies[i].index < favorites.length &&
                  favorites[pharmacies[i].index],
              onFavoriteTap: () => onToggleFavorite(pharmacies[i].index),
              onTap: onItemTap,
            ),
          ],
      ],
    );
  }
}
