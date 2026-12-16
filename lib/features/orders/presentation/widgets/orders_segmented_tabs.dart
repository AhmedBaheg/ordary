import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/order_entity.dart';
import 'orders_status_theme.dart';

/// Segmented pill switcher for Current, Completed, and Cancelled order tabs.
class OrdersSegmentedTabs extends StatelessWidget {
  const OrdersSegmentedTabs({
    super.key,
    required this.selectedTab,
    required this.onTabSelected,
  });

  final OrderStatus selectedTab;
  final ValueChanged<OrderStatus> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      height: AppDimensions.ordersSegmentHeight,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      ),
      child: Row(
        children: [
          for (final status in OrderStatus.values)
            Expanded(
              child: _buildSegment(
                status: status,
                style: OrdersStatusStyle.of(status, l10n),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSegment({
    required OrderStatus status,
    required OrdersStatusStyle style,
  }) {
    final isSelected = status == selectedTab;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onTabSelected(status),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: AppDimensions.ordersPillHeight,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? style.accentColor : Colors.transparent,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        ),
        child: Text(
          style.tabLabel,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.labelSmall.copyWith(
            color: isSelected ? AppColors.onPrimary : AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}
