import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../assets/app_assets.dart';
import '../constants/app_dimensions.dart';
import '../localization/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import 'app_bottom_nav_item.dart';

/// Shared stateless bottom navigation bar controlled via [currentIndex] and [onTap].
class AppBottomNavigationBar extends StatelessWidget {
  const AppBottomNavigationBar({
    super.key,
    required this.currentIndex,
    this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      height: AppDimensions.navBarHeight + bottomInset,
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(color: AppColors.border.withValues(alpha: 0.6)),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AppBottomNavItem(
            assetPath: AppAssets.navHomeIcon,
            label: l10n.homeNavHome,
            isSelected: currentIndex == 0,
            onTap: () => onTap?.call(0),
          ),
          AppBottomNavItem(
            assetPath: AppAssets.navFavoritesIcon,
            label: l10n.homeNavFavorites,
            isSelected: currentIndex == 1,
            onTap: () => onTap?.call(1),
            activeIcon: Icons.favorite,
            activePillColor: AppColors.secondaryLight,
          ),
          Expanded(
            child: Center(
              heightFactor: 1,
              child: Semantics(
                button: true,
                label: l10n.homeNavCart,
                child: GestureDetector(
                  onTap: () => onTap?.call(2),
                  child: Container(
                    width: AppDimensions.navCenterButtonSize,
                    height: AppDimensions.navCenterButtonSize,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.25),
                          blurRadius: 10.r,
                          offset: Offset(0, 3.h),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: SvgPicture.asset(
                      AppAssets.navCartIcon,
                      width: AppDimensions.navCenterIconSize,
                      height: AppDimensions.navCenterIconSize,
                      colorFilter: const ColorFilter.mode(
                        AppColors.onPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          AppBottomNavItem(
            assetPath: AppAssets.navOrdersIcon,
            label: l10n.homeNavOrders,
            isSelected: currentIndex == 3,
            onTap: () => onTap?.call(3),
          ),
          AppBottomNavItem(
            assetPath: AppAssets.navMenuIcon,
            label: l10n.homeNavMenu,
            isSelected: currentIndex == 4,
            onTap: () => onTap?.call(4),
          ),
        ],
      ),
    );
  }
}
