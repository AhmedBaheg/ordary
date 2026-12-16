import 'package:flutter/material.dart';

import '../../../../core/assets/app_assets.dart';

/// Full-screen seasonal background image with safe fallback to default branding.
class SplashBackground extends StatelessWidget {
  const SplashBackground({super.key, required this.assetPath});

  final String assetPath;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) =>
          Image.asset(AppAssets.logoBackground, fit: BoxFit.cover),
    );
  }
}
