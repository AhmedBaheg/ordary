import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Placeholder body shown for secondary bottom navigation tabs until implemented.
class HomePlaceholderTab extends StatelessWidget {
  const HomePlaceholderTab({
    super.key,
    required this.title,
    required this.iconPath,
  });

  final String title;
  final String iconPath;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      bottom: false,
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.pagePaddingHorizontal,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: AppDimensions.permissionCircleSize,
                height: AppDimensions.permissionCircleSize,
                decoration: const BoxDecoration(
                  color: AppColors.primaryLight,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  iconPath,
                  width: AppDimensions.navCenterIconSize,
                  height: AppDimensions.navCenterIconSize,
                  colorFilter: const ColorFilter.mode(
                    AppColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              SizedBox(height: AppDimensions.spacingMd),
              Text(title, style: AppTextStyles.headlineMedium),
              SizedBox(height: AppDimensions.spacingXxs),
              Text(
                l10n.homePlaceholderSubtitle,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
