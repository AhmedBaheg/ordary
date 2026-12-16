import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Selectable language option row with custom radio indicator.
class LanguageOptionCard extends StatelessWidget {
  const LanguageOptionCard({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        constraints: BoxConstraints(
          minHeight: AppDimensions.optionCardMinHeight,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.cardPaddingHorizontal,
          vertical: AppDimensions.cardPaddingVertical,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryLight : AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 1.2 : 1,
          ),
        ),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            children: [
              Expanded(child: Text(title, style: AppTextStyles.bodyLarge)),
              SizedBox(width: AppDimensions.spacingSm),
              _buildRadioIndicator(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRadioIndicator() {
    return Container(
      width: AppDimensions.radioOuterSize,
      height: AppDimensions.radioOuterSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? AppColors.primary : AppColors.surface,
        border: isSelected
            ? null
            : Border.all(color: AppColors.border, width: 1.5),
      ),
      alignment: Alignment.center,
      child: isSelected
          ? Container(
              width: AppDimensions.radioInnerSize,
              height: AppDimensions.radioInnerSize,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surface,
              ),
            )
          : null,
    );
  }
}
