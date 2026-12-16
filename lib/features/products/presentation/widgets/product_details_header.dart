import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Top header bar for the Item Details screen with back chevron and cart icon.
class ProductDetailsHeader extends StatelessWidget {
  const ProductDetailsHeader({
    super.key,
    required this.onBackTap,
    this.onCartTap,
  });

  final VoidCallback onBackTap;
  final VoidCallback? onCartTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.homePaddingHorizontal,
        vertical: AppDimensions.spacingMd,
      ),
      color: AppColors.surface,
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
                Text(l10n.productDetailsTitle, style: AppTextStyles.titleLarge),
              ],
            ),
          ),
          const Spacer(),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onCartTap,
            child: SvgPicture.asset(
              AppAssets.cartDetailsIcon,
              width: 30.w,
              height: 24.h,
            ),
          ),
        ],
      ),
    );
  }
}
