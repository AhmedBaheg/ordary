import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';
import '../theme/app_colors.dart';

/// Shared concentric circle container used in empty cart and guest prompts.
class AppConcentricIconBadge extends StatelessWidget {
  const AppConcentricIconBadge({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimensions.emptyCircleOuterSize,
      height: AppDimensions.emptyCircleOuterSize,
      decoration: const BoxDecoration(
        color: AppColors.secondaryLight,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Container(
        width: AppDimensions.emptyCircleInnerSize,
        height: AppDimensions.emptyCircleInnerSize,
        decoration: const BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}
