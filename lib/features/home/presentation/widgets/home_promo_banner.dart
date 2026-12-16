import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Highlighted promotional banner featuring KOTTY offers and primary CTA.
class HomePromoBanner extends StatelessWidget {
  const HomePromoBanner({super.key, this.onShopNowTap});

  final VoidCallback? onShopNowTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      constraints: BoxConstraints(minHeight: AppDimensions.homeBannerHeight),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppDimensions.homeBannerRadius),
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            end: 50.w,
            top: 8.h,
            child: _BannerCircle(size: 35.r),
          ),
          PositionedDirectional(
            end: 16.w,
            top: 22.h,
            child: _BannerCircle(size: 76.r),
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: 22.w,
              end: 112.w,
              top: 18.h,
              bottom: 18.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.homeBannerTitle, style: AppTextStyles.bannerLabel),
                SizedBox(height: 2.h),
                Text(
                  l10n.homeBannerHeadline,
                  style: AppTextStyles.bannerHeadline,
                ),
                SizedBox(height: 2.h),
                Text(
                  l10n.homeBannerSubtitle,
                  style: AppTextStyles.homeBannerCaption,
                ),
              ],
            ),
          ),
          PositionedDirectional(
            end: 18.w,
            bottom: 16.h,
            child: GestureDetector(
              onTap: onShopNowTap,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 7.h),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.homeBannerRadius,
                  ),
                ),
                child: Text(
                  l10n.homeShopNow,
                  style: AppTextStyles.homeBannerCta,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerCircle extends StatelessWidget {
  const _BannerCircle({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.onPrimary.withValues(alpha: 0.14),
      ),
    );
  }
}
