import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Center crosshair dot overlay rendered over the OpenStreetMap picker.
class LocationCenterPin extends StatelessWidget {
  const LocationCenterPin({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Center(
        child: Container(
          width: AppDimensions.mapCenterHaloSize,
          height: AppDimensions.mapCenterHaloSize,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryLight,
          ),
          alignment: Alignment.center,
          child: Container(
            width: AppDimensions.mapCenterDotOuter,
            height: AppDimensions.mapCenterDotOuter,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface,
            ),
            alignment: Alignment.center,
            child: Container(
              width: AppDimensions.mapCenterDotInner,
              height: AppDimensions.mapCenterDotInner,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
