import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Custom pill toggle matching Figma styling for profile preferences.
class ProfileSwitch extends StatelessWidget {
  const ProfileSwitch({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final bool value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      toggled: value,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: AppDimensions.profileSwitchWidth,
          height: AppDimensions.profileSwitchHeight,
          padding: EdgeInsets.all(3.r),
          decoration: BoxDecoration(
            color: value ? AppColors.primary : AppColors.border,
            borderRadius: BorderRadius.circular(20.r),
          ),
          alignment: value
              ? AlignmentDirectional.centerStart
              : AlignmentDirectional.centerEnd,
          child: Container(
            width: AppDimensions.profileSwitchThumbSize,
            height: AppDimensions.profileSwitchThumbSize,
            decoration: const BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
