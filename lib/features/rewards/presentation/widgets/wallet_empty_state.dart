import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Empty state illustration and message for [WalletHistorySection].
class WalletEmptyState extends StatelessWidget {
  const WalletEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: AppDimensions.rewardsWalletEmptySize,
              height: AppDimensions.rewardsWalletEmptySize,
              decoration: const BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    bottom: 22.h,
                    child: SvgPicture.asset(
                      AppAssets.walletEmptyBoxIcon,
                      width: 64.w,
                      height: 54.h,
                    ),
                  ),
                  Positioned(
                    top: 14.h,
                    child: Container(
                      width: 34.r,
                      height: 34.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.rewardsMutedBorder,
                          width: 3.r,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.close_rounded,
                        size: 22.r,
                        color: AppColors.rewardsMutedBorder,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: AppDimensions.spacingMd),
            Text(
              l10n.walletNoDataTitle,
              style: AppTextStyles.titleMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              l10n.walletNoDataSubtitle,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.rewardsMutedBorder,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
