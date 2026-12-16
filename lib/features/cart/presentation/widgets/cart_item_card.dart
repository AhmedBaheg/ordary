import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'cart_quantity_stepper.dart';

/// Cart item card showing placeholder thumbnail, metadata, unit price, and stepper.
class CartItemCard extends StatelessWidget {
  const CartItemCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.priceLabel,
    required this.quantity,
    required this.onDecrement,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String priceLabel;
  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppDimensions.spacingSm),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              width: AppDimensions.cartItemImageWidth,
              height: AppDimensions.cartItemImageHeight,
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.spacingTiny,
              ),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              ),
              alignment: Alignment.center,
              child: Text(
                l10n.supermarketProductPlaceholder,
                style: AppTextStyles.caption,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: SizedBox(
                height: AppDimensions.cartItemImageHeight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.homeCardTitle,
                    ),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.caption,
                    ),
                    Text(priceLabel, style: AppTextStyles.homeBannerCta),
                  ],
                ),
              ),
            ),
            SizedBox(width: AppDimensions.spacingTiny),
            CartQuantityStepper(quantity: quantity, onDecrement: onDecrement),
          ],
        ),
      ),
    );
  }
}
