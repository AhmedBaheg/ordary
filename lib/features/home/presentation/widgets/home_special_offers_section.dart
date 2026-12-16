import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/widgets/app_section_header.dart';
import '../../domain/entities/home_overview_entity.dart';
import 'home_offer_product_card.dart';

/// Displays the special offers product cards row on the Home screen.
class HomeSpecialOffersSection extends StatelessWidget {
  const HomeSpecialOffersSection({
    super.key,
    required this.offers,
    this.onViewAllTap,
  });

  final List<HomeOfferEntity> offers;
  final VoidCallback? onViewAllTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final languageCode = l10n.localeName;
    final currency = l10n.productDetailsCurrency;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSectionHeader(
          title: l10n.homeSpecialOffers,
          actionLabel: l10n.homeViewAll,
          onActionTap: onViewAllTap,
        ),
        SizedBox(height: AppDimensions.spacingMd),
        Row(
          children: [
            for (var i = 0; i < offers.length; i++) ...[
              if (i > 0) SizedBox(width: 10.w),
              Expanded(
                child: HomeOfferProductCard(
                  imagePath: offers[i].imagePath,
                  title: offers[i].localizedTitle(languageCode),
                  price: '${offers[i].priceAmount} $currency',
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
