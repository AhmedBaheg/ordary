import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';
import '../theme/app_text_styles.dart';

/// Single metric column used inside [AppStoreMetricsRow].
class AppMetricCell extends StatelessWidget {
  const AppMetricCell({super.key, required this.label, required this.value});

  final String label;
  final Widget value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: AppTextStyles.caption),
        SizedBox(height: AppDimensions.spacingXxs),
        value,
      ],
    );
  }
}
