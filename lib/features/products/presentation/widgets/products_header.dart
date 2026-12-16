import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Top header bar for the Products screen with back button, title, and cart icon.
class ProductsHeader extends StatelessWidget {
  const ProductsHeader({super.key, required this.onBackTap, this.onCartTap});

  final VoidCallback onBackTap;
  final VoidCallback? onCartTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.homePaddingHorizontal,
        AppDimensions.spacingMd,
        AppDimensions.homePaddingHorizontal,
        AppDimensions.spacingMd,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(color: AppColors.border.withValues(alpha: 0.45)),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onBackTap,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  AppAssets.backArrowIcon,
                  width: 10.w,
                  height: 17.h,
                ),
                SizedBox(width: AppDimensions.spacingSm),
                Text(l10n.productsTitle, style: AppTextStyles.headlineMedium),
              ],
            ),
          ),
          const Spacer(),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onCartTap,
            child: Container(
              width: AppDimensions.headerIconContainer,
              height: AppDimensions.headerIconContainer,
              decoration: const BoxDecoration(
                color: AppColors.secondaryLight,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(
                AppAssets.cartOutlineIcon,
                width: 22.w,
                height: 13.h,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
