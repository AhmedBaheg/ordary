import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/favorite_entity.dart';

/// Segmented pill tabs switching between Favorite Products and Stores.
class FavoritesSegmentedTabs extends StatelessWidget {
  const FavoritesSegmentedTabs({
    super.key,
    required this.selectedTab,
    required this.isGuest,
    required this.onTabSelected,
  });

  final FavoritesTab selectedTab;
  final bool isGuest;
  final ValueChanged<FavoritesTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      height: AppDimensions.favoritesSegmentHeight,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildTab(
              tab: FavoritesTab.products,
              label: l10n.favoritesTabProducts,
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: _buildTab(
              tab: FavoritesTab.stores,
              label: l10n.favoritesTabStores,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab({required FavoritesTab tab, required String label}) {
    final isSelected = tab == selectedTab;
    final inactiveColor = isGuest ? AppColors.surface : Colors.transparent;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onTabSelected(tab),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : inactiveColor,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.labelSmall.copyWith(
            color: isSelected ? AppColors.onPrimary : AppColors.primary,
          ),
        ),
      ),
    );
  }
}
