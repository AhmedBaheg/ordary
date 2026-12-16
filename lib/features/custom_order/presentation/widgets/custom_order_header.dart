import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Top navigation bar for [CustomOrderView] with centered title and back arrow.
class CustomOrderHeader extends StatelessWidget {
  const CustomOrderHeader({super.key, required this.onBackTap});

  final VoidCallback onBackTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ColoredBox(
      color: AppColors.surface,
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: AppDimensions.customOrderHeaderHeight,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.homePaddingHorizontal,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Text(
                      l10n.customOrderTitle,
                      style: AppTextStyles.titleLarge,
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Semantics(
                        button: true,
                        label: l10n.authPrevious,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: onBackTap,
                          child: Padding(
                            padding: EdgeInsets.all(AppDimensions.spacingTiny),
                            child: SvgPicture.asset(
                              AppAssets.backArrowIcon,
                              width: 10.w,
                              height: 17.h,
                              matchTextDirection: true,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1, thickness: 1, color: AppColors.border),
          ],
        ),
      ),
    );
  }
}
