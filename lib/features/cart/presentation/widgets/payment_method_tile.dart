import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Selectable payment method card inside [PaymentMethodSummarySection].
class PaymentMethodTile extends StatelessWidget {
  const PaymentMethodTile({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppDimensions.paymentMethodCardHeight,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.secondaryLight : AppColors.background,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          border: isSelected ? Border.all(color: AppColors.primary) : null,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: isSelected
              ? AppTextStyles.labelSmall
              : AppTextStyles.bodySmall,
        ),
      ),
    );
  }
}
