import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/widgets/app_section_header.dart';
import 'supermarket_product_grid_card.dart';

/// Displays a titled row of supermarket product cards with an action link.
class SupermarketProductSection extends StatelessWidget {
  const SupermarketProductSection({
    super.key,
    required this.title,
    required this.actionLabel,
    required this.items,
    required this.imageHeight,
    required this.onActionTap,
    required this.onItemTap,
  });

  final String title;
  final String actionLabel;
  final List<({String title, String price})> items;
  final double imageHeight;
  final VoidCallback onActionTap;
  final VoidCallback onItemTap;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppSectionHeader(
          title: title,
          actionLabel: actionLabel,
          onActionTap: onActionTap,
        ),
        SizedBox(height: AppDimensions.spacingMd),
        Row(
          children: [
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) SizedBox(width: AppDimensions.spacingSm),
              Expanded(
                child: SupermarketProductGridCard(
                  title: items[i].title,
                  price: items[i].price,
                  imageHeight: imageHeight,
                  onTap: onItemTap,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
