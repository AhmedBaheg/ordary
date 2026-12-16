import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Empty-state layout matching KOTTY_addresses_empty with Add Address CTA.
class AddressesEmptyBody extends StatelessWidget {
  const AddressesEmptyBody({super.key, required this.onAddTap});

  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.homePaddingHorizontal),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: AppDimensions.addressesPinCircleSize,
              height: AppDimensions.addressesPinCircleSize,
              decoration: const BoxDecoration(
                color: AppColors.secondaryLight,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(
                AppAssets.locationIcon,
                width: 68.w,
                height: 92.h,
                colorFilter: const ColorFilter.mode(
                  AppColors.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
            SizedBox(height: AppDimensions.spacingLg),
            Text(
              l10n.addressesEmptyTitle,
              style: AppTextStyles.headlineMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppDimensions.spacingXs),
            Text(
              l10n.addressesEmptySubtitle,
              style: AppTextStyles.bodySmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppDimensions.spacingXl),
            SizedBox(
              width: AppDimensions.addressesButtonWidth,
              height: AppDimensions.addressesButtonHeight,
              child: ElevatedButton(
                onPressed: onAddTap,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_circle_outline,
                      size: 20.r,
                      color: AppColors.onPrimary,
                    ),
                    SizedBox(width: AppDimensions.spacingSm),
                    Flexible(
                      child: Text(
                        l10n.addressesAddAction,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.button,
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
}
