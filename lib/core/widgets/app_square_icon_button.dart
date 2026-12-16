import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';

/// Shared rounded-square icon action button used on store/pharmacy details.
class AppSquareIconButton extends StatelessWidget {
  const AppSquareIconButton({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.onTap,
    required this.child,
  });

  final String label;
  final Color backgroundColor;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: AppDimensions.headerIconContainer,
          height: AppDimensions.headerIconContainer,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          ),
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
  }
}
