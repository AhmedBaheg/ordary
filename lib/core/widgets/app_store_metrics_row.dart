import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';
import '../localization/generated/app_localizations.dart';
import '../theme/app_text_styles.dart';

/// Shared 3-column metrics row (Reviews | Location | Delivery Time).
class AppStoreMetricsRow extends StatelessWidget {
  const AppStoreMetricsRow({
    super.key,
    required this.rating,
    required this.locationWidget,
    required this.deliveryTime,
  });

  final String rating;
  final Widget locationWidget;
  final String deliveryTime;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Row(
      children: [
        Expanded(
          child: _MetricCell(
            label: l10n.restaurantDetailsReviewsLabel,
            value: Text('★ $rating', style: AppTextStyles.homeCardTitle),
          ),
        ),
        Expanded(
          child: _MetricCell(
            label: l10n.restaurantDetailsLocationLabel,
            value: locationWidget,
          ),
        ),
        Expanded(
          child: _MetricCell(
            label: l10n.restaurantDetailsDeliveryLabel,
            value: Text(deliveryTime, style: AppTextStyles.homeCardTitle),
          ),
        ),
      ],
    );
  }
}

class _MetricCell extends StatelessWidget {
  const _MetricCell({required this.label, required this.value});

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
