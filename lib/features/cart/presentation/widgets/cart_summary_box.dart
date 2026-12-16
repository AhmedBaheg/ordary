import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Shared soft blue price breakdown summary box used across Cart and Checkout.
class CartSummaryBox extends StatelessWidget {
  const CartSummaryBox({
    super.key,
    this.title,
    required this.rows,
    required this.totalLabel,
    required this.totalValue,
  });

  final String? title;
  final List<({String label, String value, Color? valueColor})> rows;
  final String totalLabel;
  final String totalValue;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.cardPaddingHorizontal,
        vertical: AppDimensions.cardPaddingVertical,
      ),
      decoration: BoxDecoration(
        color: AppColors.secondaryLight,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(title!, style: AppTextStyles.homeStoreTitle),
            SizedBox(height: AppDimensions.spacingMd),
          ],
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) SizedBox(height: AppDimensions.spacingXs),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(rows[i].label, style: AppTextStyles.caption),
                Text(
                  rows[i].value,
                  style: rows[i].valueColor == AppColors.success
                      ? AppTextStyles.bodySmall.copyWith(
                          color: AppColors.success,
                        )
                      : AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textPrimary,
                        ),
                ),
              ],
            ),
          ],
          SizedBox(height: AppDimensions.spacingMd),
          Divider(color: AppColors.border),
          SizedBox(height: AppDimensions.spacingXs),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(totalLabel, style: AppTextStyles.homeStoreTitle),
              Text(totalValue, style: AppTextStyles.homeBannerCta),
            ],
          ),
        ],
      ),
    );
  }
}
