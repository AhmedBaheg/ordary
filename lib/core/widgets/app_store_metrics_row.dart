import 'package:flutter/material.dart';

import '../localization/generated/app_localizations.dart';
import '../theme/app_text_styles.dart';
import 'app_metric_cell.dart';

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
          child: AppMetricCell(
            label: l10n.restaurantDetailsReviewsLabel,
            value: Text('★ $rating', style: AppTextStyles.homeCardTitle),
          ),
        ),
        Expanded(
          child: AppMetricCell(
            label: l10n.restaurantDetailsLocationLabel,
            value: locationWidget,
          ),
        ),
        Expanded(
          child: AppMetricCell(
            label: l10n.restaurantDetailsDeliveryLabel,
            value: Text(deliveryTime, style: AppTextStyles.homeCardTitle),
          ),
        ),
      ],
    );
  }
}
