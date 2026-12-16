import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Selectable row inside [LanguageBottomSheet] with flag & checkmark circle.
class LanguageSheetOption extends StatelessWidget {
  const LanguageSheetOption({
    super.key,
    required this.label,
    required this.flagAsset,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final String flagAsset;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        constraints: BoxConstraints(
          minHeight: AppDimensions.optionCardMinHeight,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.cardPaddingHorizontal,
          vertical: AppDimensions.cardPaddingVertical,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: AppDimensions.languageFlagBoxSize,
              height: AppDimensions.languageFlagBoxSize,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(flagAsset, width: 18.r, height: 18.r),
            ),
            SizedBox(width: AppDimensions.spacingSm),
            Expanded(child: Text(label, style: AppTextStyles.titleMedium)),
            SizedBox(width: AppDimensions.spacingSm),
            _checkIndicator(),
          ],
        ),
      ),
    );
  }

  Widget _checkIndicator() {
    return Container(
      width: AppDimensions.languageCheckCircleSize,
      height: AppDimensions.languageCheckCircleSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? AppColors.primary : AppColors.surface,
        border: isSelected
            ? null
            : Border.all(color: AppColors.border, width: 1.5),
      ),
      alignment: Alignment.center,
      child: isSelected
          ? SvgPicture.asset(
              AppAssets.checkWhiteIcon,
              width: 12.r,
              height: 10.r,
            )
          : null,
    );
  }
}
