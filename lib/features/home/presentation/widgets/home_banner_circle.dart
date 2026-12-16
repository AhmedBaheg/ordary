import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Decorative translucent circular accent inside [HomePromoBanner].
class HomeBannerCircle extends StatelessWidget {
  const HomeBannerCircle({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.onPrimary.withValues(alpha: 0.14),
      ),
    );
  }
}
