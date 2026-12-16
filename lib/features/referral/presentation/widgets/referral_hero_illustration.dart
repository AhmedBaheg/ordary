import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Circular illustration on [ReferralView] with central invite card & badges.
class ReferralHeroIllustration extends StatelessWidget {
  const ReferralHeroIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    final size = AppDimensions.referralHeroCircleSize;
    return SizedBox(
      width: size + 28.r,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size,
            height: size,
            decoration: const BoxDecoration(
              color: AppColors.secondaryLight,
              shape: BoxShape.circle,
            ),
          ),
          _phoneCard(),
          Positioned(left: 0, top: 36.h, child: _floatingBadge(Icons.add)),
          Positioned(
            right: 0,
            bottom: 36.h,
            child: _floatingBadge(Icons.check),
          ),
        ],
      ),
    );
  }

  Widget _phoneCard() {
    return Container(
      width: 58.w,
      height: 96.h,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        border: Border.all(color: AppColors.primary, width: 2.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 30.r,
            height: 30.r,
            decoration: const BoxDecoration(
              color: AppColors.emptyCartDot,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(height: 16.h),
          Container(
            width: 28.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
            ),
          ),
        ],
      ),
    );
  }

  Widget _floatingBadge(IconData icon) {
    return Container(
      width: AppDimensions.referralBadgeSize,
      height: AppDimensions.referralBadgeSize,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: 18.r, color: AppColors.primary),
    );
  }
}
