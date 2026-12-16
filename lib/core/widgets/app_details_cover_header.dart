import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../assets/app_assets.dart';
import '../constants/app_dimensions.dart';
import '../theme/app_colors.dart';

/// Shared cover banner with overlapping white sheet curve and red back button.
class AppDetailsCoverHeader extends StatelessWidget {
  const AppDetailsCoverHeader({
    super.key,
    required this.coverHeight,
    required this.coverChild,
    required this.onBackTap,
    this.backgroundColor,
  });

  final double coverHeight;
  final Widget coverChild;
  final VoidCallback onBackTap;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            Container(
              height: coverHeight,
              width: double.infinity,
              color: backgroundColor ?? AppColors.secondaryLight,
              alignment: Alignment.center,
              child: coverChild,
            ),
            SizedBox(height: AppDimensions.spacingMd),
          ],
        ),
        Positioned(
          top: coverHeight - AppDimensions.restaurantCoverOverlap,
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppDimensions.radiusSheet),
              ),
            ),
          ),
        ),
        SafeArea(
          bottom: false,
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              start: AppDimensions.homePaddingHorizontal,
              top: AppDimensions.spacingXs,
            ),
            child: Align(
              alignment: AlignmentDirectional.topStart,
              child: GestureDetector(
                onTap: onBackTap,
                child: Container(
                  width: AppDimensions.headerIconContainer,
                  height: AppDimensions.headerIconContainer,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: SvgPicture.asset(
                    AppAssets.backArrowIcon,
                    width: 9.w,
                    height: 16.h,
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
      ],
    );
  }
}
