import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Selectable size/add-on option row for the Item Details screen.
class ProductOptionTile extends StatelessWidget {
  const ProductOptionTile({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.isAddon = false,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isAddon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppDimensions.productOptionHeight,
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.secondaryLight,
            width: isSelected ? 1.5.w : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 18.r,
              height: 18.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? AppColors.primary : AppColors.surface,
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                ),
              ),
              alignment: Alignment.center,
              child: isSelected && !isAddon
                  ? Container(
                      width: 6.r,
                      height: 6.r,
                      decoration: const BoxDecoration(
                        color: AppColors.surface,
                        shape: BoxShape.circle,
                      ),
                    )
                  : null,
            ),
            SizedBox(width: 10.w),
            Expanded(child: Text(label, style: AppTextStyles.bodySmall)),
          ],
        ),
      ),
    );
  }
}
