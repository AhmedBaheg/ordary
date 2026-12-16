import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'profile_avatar_badge.dart';

/// Expanded red header for [ProfileSettingsView] with back nav and tier info.
class ProfileSettingsHeader extends StatelessWidget {
  const ProfileSettingsHeader({
    super.key,
    required this.title,
    required this.tierLabel,
    required this.onBackTap,
  });

  final String title;
  final String tierLabel;
  final VoidCallback onBackTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pad = AppDimensions.homePaddingHorizontal;
    final titleStyle = AppTextStyles.titleLarge.copyWith(
      color: AppColors.onPrimary,
    );

    return Container(
      width: double.infinity,
      color: AppColors.primary,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(pad, 14.h, pad, AppDimensions.spacingLg),
          child: Column(
            children: [
              Row(
                children: [
                  Semantics(
                    button: true,
                    label: l10n.authPrevious,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: onBackTap,
                      child: SvgPicture.asset(
                        AppAssets.backArrowIcon,
                        width: 10.w,
                        height: 17.h,
                        colorFilter: const ColorFilter.mode(
                          AppColors.onPrimary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: AppDimensions.spacingSm),
                  Expanded(
                    child: Text(l10n.profileItemAccount, style: titleStyle),
                  ),
                ],
              ),
              SizedBox(height: AppDimensions.spacingLg),
              Row(
                children: [
                  ProfileAvatarBadge(
                    size: AppDimensions.profileSettingsAvatarSize,
                  ),
                  SizedBox(width: AppDimensions.spacingMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: titleStyle),
                        SizedBox(height: 4.h),
                        Text(
                          tierLabel,
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.secondaryLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
