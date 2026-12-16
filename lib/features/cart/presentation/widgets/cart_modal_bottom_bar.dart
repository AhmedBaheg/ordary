import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../manager/cart_quantity_cubit.dart';
import 'cart_quantity_stepper.dart';

/// Bottom Cubit-powered stepper, item total, & Confirm button for quick modal.
class CartModalBottomBar extends StatelessWidget {
  const CartModalBottomBar({
    super.key,
    required this.itemIndex,
    required this.unitPrice,
    required this.onConfirmTap,
  });

  final int itemIndex;
  final int unitPrice;
  final VoidCallback onConfirmTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocBuilder<CartQuantityCubit, CartQuantityState>(
      builder: (context, state) {
        final quantity = state.quantityForItem(itemIndex);
        final cubit = context.read<CartQuantityCubit>();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.cartItemTotalLabel, style: AppTextStyles.caption),
            SizedBox(height: 2.h),
            Text(
              '${unitPrice * quantity} ${l10n.productDetailsCurrency}',
              style: AppTextStyles.productsPrice,
            ),
            SizedBox(height: AppDimensions.spacingMd),
            Row(
              children: [
                CartQuantityStepper(
                  quantity: quantity,
                  showIncrement: true,
                  width: AppDimensions.cartStepperWidth,
                  height: AppDimensions.storeCartButtonHeight,
                  onDecrement: () => cubit.decrementItem(itemIndex),
                  onIncrement: () => cubit.incrementItem(itemIndex),
                ),
                SizedBox(width: AppDimensions.spacingSm),
                Expanded(
                  child: AppPrimaryButton(
                    text: l10n.cartConfirmAction,
                    height: AppDimensions.storeCartButtonHeight,
                    onPressed: onConfirmTap,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
