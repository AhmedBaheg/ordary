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

/// Guest prompt displayed inside [FavoritesView] when user is not logged in.
class FavoritesGuestPrompt extends StatelessWidget {
  const FavoritesGuestPrompt({
    super.key,
    required this.onLoginTap,
    required this.onCreateAccountTap,
  });

  final VoidCallback onLoginTap;
  final VoidCallback onCreateAccountTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.homePaddingHorizontal),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppConcentricIconBadge(
              child: SvgPicture.asset(
                AppAssets.navFavoritesIcon,
                width: 34.r,
                height: 34.r,
                colorFilter: const ColorFilter.mode(
                  AppColors.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
            SizedBox(height: AppDimensions.spacingLg),
            Text(
              l10n.favoritesLoginFirstTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.titleLarge,
            ),
            SizedBox(height: AppDimensions.spacingXs),
            Text(
              l10n.favoritesLoginFirstSubtitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textMuted,
              ),
            ),
            SizedBox(height: AppDimensions.spacingLg),
            SizedBox(
              width: AppDimensions.emptyActionWidth,
              child: AppPrimaryButton(
                text: l10n.authLoginButton,
                onPressed: onLoginTap,
              ),
            ),
            SizedBox(height: AppDimensions.spacingMd),
            Text(
              l10n.authNoAccount,
              style: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
            ),
            SizedBox(height: 6.h),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onCreateAccountTap,
              child: Text(
                l10n.favoritesCreateNewAccount,
                style: AppTextStyles.homeBannerCta,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
