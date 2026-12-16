import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Red balance card on [WalletView] with subtle translucent decorative circles.
class WalletBalanceCard extends StatelessWidget {
  const WalletBalanceCard({super.key, required this.balance});

  final int balance;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      child: Container(
        constraints: BoxConstraints(
          minHeight: AppDimensions.rewardsHeroCardHeight,
        ),
        color: AppColors.primary,
        child: Stack(
          children: [
            PositionedDirectional(
              end: 10.w,
              bottom: 24.h,
              child: _circle(100.r),
            ),
            PositionedDirectional(end: 70.w, top: 40.h, child: _circle(50.r)),
            Padding(
              padding: EdgeInsets.all(AppDimensions.spacingLg),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.walletBalanceLabel,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.secondaryLight,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      l10n.profileWalletValue(balance),
                      style: AppTextStyles.displayLarge.copyWith(
                        fontSize: 40.sp,
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circle(double size) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: AppColors.onPrimary.withValues(alpha: 0.14),
      shape: BoxShape.circle,
    ),
  );
}
