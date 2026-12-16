import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/custom_order_entity.dart';
import 'custom_order_tab_item.dart';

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
          CustomOrderTabItem(
            label: l10n.customOrderSenderTab,
            isSelected: activeTab == CustomOrderTab.sender,
            onTap: () => onTabSelected(CustomOrderTab.sender),
          ),
          CustomOrderTabItem(
            label: l10n.customOrderReceiverTab,
            isSelected: activeTab == CustomOrderTab.receiver,
            onTap: () => onTabSelected(CustomOrderTab.receiver),
          ),
        ],
      ),
    );
  }
}
