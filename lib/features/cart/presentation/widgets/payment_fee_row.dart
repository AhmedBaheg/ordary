import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Single key-value fee breakdown row inside [PaymentFeeSummaryCard].
class PaymentFeeRow extends StatelessWidget {
  const PaymentFeeRow({
    super.key,
    required this.label,
    required this.value,
    this.isDiscount = false,
  });

  final String label;
  final String value;
  final bool isDiscount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodySmall),
        Text(
          value,
          textDirection: TextDirection.ltr,
          style: isDiscount
              ? AppTextStyles.labelSmall.copyWith(color: AppColors.success)
              : AppTextStyles.labelSmall.copyWith(color: AppColors.textPrimary),
        ),
      ],
    );
  }
}
