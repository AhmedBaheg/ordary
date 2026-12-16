import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/favorite_entity.dart';
import 'favorite_item_card.dart';

/// Scrollable list of saved favorite items or empty state for [selectedTab].
class FavoritesItemsList extends StatelessWidget {
  const FavoritesItemsList({
    super.key,
    required this.items,
    required this.selectedTab,
    required this.onRemoveTap,
  });

  final List<FavoriteItemEntity> items;
  final FavoritesTab selectedTab;
  final ValueChanged<String> onRemoveTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (items.isEmpty) {
      final msg = selectedTab == FavoritesTab.products
          ? l10n.favoritesEmptyProducts
          : l10n.favoritesEmptyStores;
      return Center(child: Text(msg, style: AppTextStyles.bodySmall));
    }
    return ListView.separated(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.homePaddingHorizontal,
      ),
      itemCount: items.length,
      separatorBuilder: (_, _) => SizedBox(height: AppDimensions.spacingSm),
      itemBuilder: (context, index) {
        final item = items[index];
        return FavoriteItemCard(
          item: item,
          onRemoveTap: () => onRemoveTap(item.id),
        );
      },
    );
  }
}
