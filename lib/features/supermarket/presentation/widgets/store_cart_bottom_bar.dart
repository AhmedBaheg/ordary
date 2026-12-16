import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Sticky bottom cart bar displaying item count, total amount, and View Cart CTA.
class StoreCartBottomBar extends StatelessWidget {
  const StoreCartBottomBar({
    super.key,
    required this.itemCount,
    required this.totalAmount,
    required this.onViewCartTap,
  });

  final int itemCount;
  final int totalAmount;
  final VoidCallback onViewCartTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.homePaddingHorizontal,
            vertical: AppDimensions.spacingMd,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.storeItemsCount(itemCount),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodyMedium,
                    ),
                    SizedBox(height: AppDimensions.spacingXxs),
                    Text(
                      l10n.storeTotalAmount(totalAmount),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.productsPrice,
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppDimensions.spacingSm),
              SizedBox(
                width: AppDimensions.storeCartButtonWidth,
                height: AppDimensions.storeCartButtonHeight,
                child: ElevatedButton(
                  onPressed: onViewCartTap,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l10n.storeViewCart,
                      style: AppTextStyles.button,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
