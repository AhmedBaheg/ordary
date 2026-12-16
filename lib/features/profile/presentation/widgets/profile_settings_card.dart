import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'profile_switch.dart';

/// Card housing dark mode, notifications switches, and change-password link.
class ProfileSettingsCard extends StatelessWidget {
  const ProfileSettingsCard({
    super.key,
    required this.isDarkMode,
    required this.isNotificationsEnabled,
    required this.onToggleDarkMode,
    required this.onToggleNotifications,
    required this.onChangePasswordTap,
  });

  final bool isDarkMode;
  final bool isNotificationsEnabled;
  final VoidCallback onToggleDarkMode;
  final VoidCallback onToggleNotifications;
  final VoidCallback onChangePasswordTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isLtr = Directionality.of(context) == TextDirection.ltr;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          _switchRow(l10n.profileDarkMode, isDarkMode, onToggleDarkMode),
          _divider(),
          _switchRow(
            l10n.profileNotifications,
            isNotificationsEnabled,
            onToggleNotifications,
          ),
          _divider(),
          InkWell(
            onTap: onChangePasswordTap,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.profileChangePassword,
                      style: AppTextStyles.homeCardTitle,
                    ),
                  ),
                  Transform.flip(
                    flipX: isLtr,
                    child: SvgPicture.asset(
                      AppAssets.backArrowIcon,
                      width: 6.w,
                      height: 12.h,
                      colorFilter: const ColorFilter.mode(
                        AppColors.textSecondary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Divider(
    height: 1,
    indent: 16.w,
    endIndent: 16.w,
    color: AppColors.secondaryLight,
  );

  Widget _switchRow(String label, bool value, VoidCallback onTap) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
    child: Row(
      children: [
        Expanded(child: Text(label, style: AppTextStyles.homeCardTitle)),
        ProfileSwitch(label: label, value: value, onTap: onTap),
      ],
    ),
  );
}
