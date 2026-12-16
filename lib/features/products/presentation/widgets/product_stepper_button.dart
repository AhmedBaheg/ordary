import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';

/// Circular stepper symbol button used inside [ProductQuantityBar].
class ProductStepperButton extends StatelessWidget {
  const ProductStepperButton({
    super.key,
    required this.symbol,
    required this.backgroundColor,
    required this.textStyle,
    required this.onTap,
  });

  final String symbol;
  final Color backgroundColor;
  final TextStyle textStyle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: AppDimensions.productStepperButtonSize,
        height: AppDimensions.productStepperButtonSize,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Text(symbol, style: textStyle),
      ),
    );
  }
}
