import 'package:flutter/material.dart';

import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/order_entity.dart';

/// Visual tokens and localized labels mapped uniformly per [OrderStatus].
class OrdersStatusStyle {
  const OrdersStatusStyle({
    required this.accentColor,
    required this.badgeBackground,
    required this.tabLabel,
    required this.badgeLabel,
  });

  final Color accentColor;
  final Color badgeBackground;
  final String tabLabel;
  final String badgeLabel;

  static OrdersStatusStyle of(OrderStatus status, AppLocalizations l10n) {
    return switch (status) {
      OrderStatus.current => OrdersStatusStyle(
        accentColor: AppColors.primary,
        badgeBackground: AppColors.secondaryLight,
        tabLabel: l10n.ordersTabCurrent,
        badgeLabel: l10n.ordersStatusCurrentBadge,
      ),
      OrderStatus.completed => OrdersStatusStyle(
        accentColor: AppColors.ordersCompleted,
        badgeBackground: AppColors.ordersCompletedLight,
        tabLabel: l10n.ordersTabCompleted,
        badgeLabel: l10n.ordersStatusCompletedBadge,
      ),
      OrderStatus.cancelled => OrdersStatusStyle(
        accentColor: AppColors.ordersCancelled,
        badgeBackground: AppColors.ordersCancelledLight,
        tabLabel: l10n.ordersTabCancelled,
        badgeLabel: l10n.ordersStatusCancelledBadge,
      ),
    };
  }
}
