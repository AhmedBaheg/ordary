import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Selectable category card supporting image tiles and centered text-only tiles.
class HomeCategoryCard extends StatelessWidget {
  const HomeCategoryCard({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.imagePath,
    this.height,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final String? imagePath;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final hasImage = imagePath != null;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: height ?? AppDimensions.homeCategoryCardHeight,
        padding: hasImage
            ? EdgeInsets.symmetric(horizontal: 6.w, vertical: 10.h)
            : EdgeInsets.only(bottom: AppDimensions.spacingMd),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.secondaryLight : AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.homeCardRadius),
          border: Border.all(
            color: isSelected
                ? AppColors.primary
                : AppColors.border.withValues(alpha: 0.6),
            width: isSelected ? 1.5.w : 1,
          ),
        ),
        alignment: hasImage ? Alignment.center : Alignment.bottomCenter,
        child: hasImage
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    imagePath!,
                    width: AppDimensions.homeCategoryImageSize,
                    height: AppDimensions.homeCategoryImageSize,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.homeCardTitle,
                  ),
                ],
              )
            : Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.homeCardTitle,
              ),
      ),
    );
  }
}
