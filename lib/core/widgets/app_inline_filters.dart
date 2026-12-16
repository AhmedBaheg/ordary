import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_dimensions.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Shared inline category filter tabs with soft pill highlight on selection.
class AppInlineFilters extends StatelessWidget {
  const AppInlineFilters({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 18.w,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (var i = 0; i < labels.length; i++)
          GestureDetector(
            onTap: () => onSelected(i),
            child: Container(
              padding: i == selectedIndex
                  ? EdgeInsets.symmetric(horizontal: 22.w, vertical: 7.h)
                  : EdgeInsets.symmetric(horizontal: 4.w, vertical: 7.h),
              decoration: BoxDecoration(
                color: i == selectedIndex ? AppColors.secondaryLight : null,
                borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
              ),
              child: Text(
                labels[i],
                style: i == selectedIndex
                    ? AppTextStyles.homeBannerCta
                    : AppTextStyles.bodySmall,
              ),
            ),
          ),
      ],
    );
  }
}
