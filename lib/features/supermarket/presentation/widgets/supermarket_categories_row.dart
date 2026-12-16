import 'package:flutter/material.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'supermarket_category_tile.dart';

/// Displays the three Supermarket category cards under "Shop by Category".
class SupermarketCategoriesRow extends StatelessWidget {
  const SupermarketCategoriesRow({
    super.key,
    required this.selectedIndex,
    required this.onCategoryTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final items = [
      (icon: AppAssets.supermarketMarketIcon, label: l10n.supermarketMarket),
      (icon: AppAssets.supermarketSnacksIcon, label: l10n.supermarketSnacks),
      (icon: AppAssets.supermarketDairyIcon, label: l10n.supermarketDairy),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.supermarketShopByCategory,
          style: AppTextStyles.homeSectionTitle,
        ),
        SizedBox(height: AppDimensions.spacingMd),
        Row(
          children: [
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) SizedBox(width: AppDimensions.spacingSm),
              Expanded(
                child: SupermarketCategoryTile(
                  iconPath: items[i].icon,
                  label: items[i].label,
                  isSelected: selectedIndex == i,
                  onTap: () => onCategoryTap(i),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
