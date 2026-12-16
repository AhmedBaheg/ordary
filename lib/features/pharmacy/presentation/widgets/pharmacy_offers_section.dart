import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/pharmacy_entity.dart';
import 'pharmacy_offer_discount_card.dart';

/// Two-column special offers section on the Pharmacy overview screen.
class PharmacyOffersSection extends StatelessWidget {
  const PharmacyOffersSection({
    super.key,
    required this.offers,
    required this.offerFavorites,
    required this.onToggleFavorite,
    this.onOfferTap,
  });

  final List<PharmacyOfferEntity> offers;
  final List<bool> offerFavorites;
  final ValueChanged<int> onToggleFavorite;
  final VoidCallback? onOfferTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.homeSpecialOffers, style: AppTextStyles.homeSectionTitle),
        SizedBox(height: AppDimensions.spacingMd),
        Row(
          children: [
            for (var i = 0; i < offers.length; i++) ...[
              if (i > 0) SizedBox(width: AppDimensions.spacingSm),
              Expanded(
                child: PharmacyOfferDiscountCard(
                  badgeText: offers[i].localizedDiscount(lang),
                  placeholderText: l10n.restaurantsOfferImagePlaceholder,
                  isFavorite: i < offerFavorites.length && offerFavorites[i],
                  favoriteLabel: l10n.productDetailsFavoriteLabel,
                  onFavoriteTap: () => onToggleFavorite(i),
                  onTap: onOfferTap,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
