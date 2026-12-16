import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Soft blue quantity pill stepper reused across Cart, Modal, and Checkout.
class CartQuantityStepper extends StatelessWidget {
  const CartQuantityStepper({
    super.key,
    required this.quantity,
    required this.onDecrement,
    this.onIncrement,
    this.showIncrement = false,
    this.width,
    this.height,
  });

  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback? onIncrement;
  final bool showIncrement;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? AppDimensions.cartStepperWidth,
      height: height ?? AppDimensions.cartStepperHeight,
      decoration: BoxDecoration(
        color: AppColors.secondaryLight,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          if (showIncrement)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onIncrement,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
                child: Icon(Icons.add, size: 15.r, color: AppColors.textMuted),
              ),
            ),

          Text('$quantity', style: AppTextStyles.labelSmall),

          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onDecrement,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
              child: Icon(Icons.remove, size: 15.r, color: AppColors.textMuted),
            ),
          ),
        ],
      ),
    );
  }
}
