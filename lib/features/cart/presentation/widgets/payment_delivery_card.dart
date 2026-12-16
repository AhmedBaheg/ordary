import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Selectable radio option card used in [PaymentDeliverySection].
class PaymentDeliveryCard extends StatelessWidget {
  const PaymentDeliveryCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(
          minHeight: AppDimensions.paymentDeliveryCardHeight,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.spacingSm,
          vertical: AppDimensions.spacingXs,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.secondaryLight : AppColors.background,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          border: isSelected ? Border.all(color: AppColors.primary) : null,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 12.r,
              height: 12.r,
              margin: EdgeInsets.only(top: 3.h),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : null,
                shape: BoxShape.circle,
                border: isSelected
                    ? null
                    : Border.all(color: AppColors.primary, width: 1.5),
              ),
            ),
            SizedBox(width: AppDimensions.spacingTiny),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.homeCardTitle,
                  ),
                  SizedBox(height: 2.h),
                  Text(subtitle, style: AppTextStyles.caption),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
