import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_concentric_icon_badge.dart';
import '../../../../core/widgets/app_primary_button.dart';

/// Empty cart placeholder shown when [CartItemsView] has no active items.
class CartEmptyState extends StatelessWidget {
  const CartEmptyState({super.key, required this.onStartShopping});

  final VoidCallback onStartShopping;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final muted = AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted);

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.homePaddingHorizontal),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppConcentricIconBadge(child: _buildBagIllustration()),
            SizedBox(height: AppDimensions.spacingMd),
            Text(l10n.cartEmptyMessage, style: AppTextStyles.titleLarge),
            SizedBox(height: AppDimensions.spacingXs),
            Text(
              '${l10n.emptyCartSubtitleLine1}\n${l10n.emptyCartSubtitleLine2}',
              textAlign: TextAlign.center,
              style: muted,
            ),
            SizedBox(height: AppDimensions.spacingLg),
            SizedBox(
              width: AppDimensions.emptyActionWidth,
              child: AppPrimaryButton(
                text: l10n.emptyCartStartShopping,
                onPressed: onStartShopping,
              ),
            ),
            SizedBox(height: AppDimensions.spacingMd),
            _buildHelperBanner(l10n),
          ],
        ),
      ),
    );
  }

  Widget _buildHelperBanner(AppLocalizations l10n) {
    return Container(
      width: AppDimensions.emptyActionWidth,
      constraints: BoxConstraints(minHeight: AppDimensions.emptyBannerHeight),
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.spacingMd),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      ),
      alignment: Alignment.center,
      child: Text(
        l10n.emptyCartHelperBanner,
        textAlign: TextAlign.center,
        style: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
      ),
    );
  }

  Widget _buildBagIllustration() {
    Widget dot() => Container(
      width: 10.r,
      height: 10.r,
      decoration: const BoxDecoration(
        color: AppColors.emptyCartDot,
        shape: BoxShape.circle,
      ),
    );
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        SvgPicture.asset(AppAssets.emptyCartBagIcon, width: 28.w, height: 40.h),
        Positioned(bottom: -3.h, left: -5.w, child: dot()),
        Positioned(bottom: -3.h, right: -5.w, child: dot()),
      ],
    );
  }
}
