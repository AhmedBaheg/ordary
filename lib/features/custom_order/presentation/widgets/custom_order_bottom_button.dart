import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_primary_button.dart';

/// Pinned bottom primary action bar for the Custom Order steps.
class CustomOrderBottomButton extends StatelessWidget {
  const CustomOrderBottomButton({
    super.key,
    required this.label,
    required this.isLoading,
    required this.onPressed,
  });

  final String label;
  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surface,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppDimensions.homePaddingHorizontal,
            AppDimensions.spacingXs,
            AppDimensions.homePaddingHorizontal,
            AppDimensions.spacingLg,
          ),
          child: AppPrimaryButton(
            text: label,
            isLoading: isLoading,
            onPressed: onPressed,
          ),
        ),
      ),
    );
  }
}
