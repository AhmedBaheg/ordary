import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'product_stepper_button.dart';

/// Displays total price and quantity increment/decrement stepper.
class ProductQuantityBar extends StatelessWidget {
  const ProductQuantityBar({
    super.key,
    required this.quantity,
    required this.totalPrice,
    required this.onIncrement,
    required this.onDecrement,
  });

  final int quantity;
  final int totalPrice;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.productDetailsTotalPriceLabel,
              style: AppTextStyles.caption,
            ),
            Text(
              '$totalPrice ${l10n.productDetailsCurrency}',
              style: AppTextStyles.productsPrice,
            ),
          ],
        ),
        const Spacer(),
        Container(
          height: AppDimensions.productStepperHeight,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            border: Border.all(color: AppColors.secondaryLight),
          ),
          child: Row(
            children: [
              ProductStepperButton(
                symbol: '+',
                backgroundColor: AppColors.primary,
                textStyle: AppTextStyles.buttonCompact,
                onTap: onIncrement,
              ),
              SizedBox(width: 14.w),
              Text('$quantity', style: AppTextStyles.titleSmall),
              SizedBox(width: 14.w),
              ProductStepperButton(
                symbol: '−',
                backgroundColor: AppColors.containerBG,
                textStyle: AppTextStyles.linkBold,
                onTap: onDecrement,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
