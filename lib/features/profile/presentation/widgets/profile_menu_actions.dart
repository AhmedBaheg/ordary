import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Bottom logout and account-deletion action buttons on [ProfileMenuView].
class ProfileMenuActions extends StatelessWidget {
  const ProfileMenuActions({
    super.key,
    required this.onLogoutTap,
    required this.onDeleteTap,
  });

  final VoidCallback onLogoutTap;
  final VoidCallback onDeleteTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.homePaddingHorizontal,
      ),
      child: Column(
        children: [
          _buildButton(
            label: l10n.profileLogout,
            background: AppColors.ordersCancelledLight,
            textStyle: AppTextStyles.homeCardTitle.copyWith(
              color: AppColors.ordersCancelled,
            ),
            onTap: onLogoutTap,
          ),
          SizedBox(height: AppDimensions.spacingSm),
          _buildButton(
            label: l10n.profileDeleteAccount,
            background: AppColors.surface,
            borderColor: AppColors.border,
            textStyle: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textMuted,
            ),
            onTap: onDeleteTap,
          ),
        ],
      ),
    );
  }

  Widget _buildButton({
    required String label,
    required Color background,
    required TextStyle textStyle,
    required VoidCallback onTap,
    Color? borderColor,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: AppDimensions.profileButtonHeight,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
          border: borderColor != null ? Border.all(color: borderColor) : null,
        ),
        alignment: Alignment.center,
        child: Text(label, style: textStyle),
      ),
    );
  }
}
