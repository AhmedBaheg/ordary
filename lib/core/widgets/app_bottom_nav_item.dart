import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_dimensions.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Individual bottom navigation item with active pill indicator.
class AppBottomNavItem extends StatelessWidget {
  const AppBottomNavItem({
    super.key,
    required this.assetPath,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.activeIcon,
    this.activePillColor,
  });

  final String assetPath;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final IconData? activeIcon;
  final Color? activePillColor;

  @override
  Widget build(BuildContext context) {
    final itemColor = isSelected ? AppColors.primary : AppColors.textMuted;
    final pillColor = activePillColor ?? AppColors.primaryLight;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: AppDimensions.navActivePillWidth,
              height: AppDimensions.navActivePillHeight,
              decoration: BoxDecoration(
                color: isSelected
                    ? pillColor
                    : AppColors.surface.withValues(alpha: 0),
                borderRadius: BorderRadius.circular(
                  AppDimensions.navActivePillHeight / 2,
                ),
              ),
              alignment: Alignment.center,
              child: isSelected && activeIcon != null
                  ? Icon(
                      activeIcon,
                      size: AppDimensions.navIconSize,
                      color: itemColor,
                    )
                  : SvgPicture.asset(
                      assetPath,
                      width: AppDimensions.navIconSize,
                      height: AppDimensions.navIconSize,
                      colorFilter: ColorFilter.mode(itemColor, BlendMode.srcIn),
                    ),
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: isSelected
                  ? AppTextStyles.navLabelSelected
                  : AppTextStyles.navLabelUnselected,
            ),
          ],
        ),
      ),
    );
  }
}
