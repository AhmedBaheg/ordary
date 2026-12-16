import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/custom_order_entity.dart';

/// Two-tab switcher between sender details and receiver/place details.
class CustomOrderTabBar extends StatelessWidget {
  const CustomOrderTabBar({
    super.key,
    required this.activeTab,
    required this.onTabSelected,
  });

  final CustomOrderTab activeTab;
  final ValueChanged<CustomOrderTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      color: AppColors.surface,
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.homePaddingHorizontal,
      ),
      child: Row(
        children: [
          _TabItem(
            label: l10n.customOrderSenderTab,
            isSelected: activeTab == CustomOrderTab.sender,
            onTap: () => onTabSelected(CustomOrderTab.sender),
          ),
          _TabItem(
            label: l10n.customOrderReceiverTab,
            isSelected: activeTab == CustomOrderTab.receiver,
            onTap: () => onTabSelected(CustomOrderTab.receiver),
          ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingMd),
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: AppTextStyles.labelSmall.copyWith(
                  color: isSelected ? AppColors.primary : AppColors.textMuted,
                ),
              ),
            ),
            Container(
              height: AppDimensions.customOrderTabIndicatorHeight,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
