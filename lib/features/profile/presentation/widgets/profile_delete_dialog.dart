import 'package:flutter/material.dart';

import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Shared confirmation dialog before deleting user account permanently.
class ProfileDeleteDialog extends StatelessWidget {
  const ProfileDeleteDialog({super.key, required this.onConfirm});

  final VoidCallback onConfirm;

  static Future<void> show(BuildContext context, VoidCallback onConfirm) {
    return showDialog<void>(
      context: context,
      builder: (_) => ProfileDeleteDialog(onConfirm: onConfirm),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      backgroundColor: AppColors.surface,
      title: Text(l10n.profileDeleteAccount, style: AppTextStyles.titleMedium),
      content: Text(
        l10n.profileDeleteConfirmMessage,
        style: AppTextStyles.bodySmall,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.profileCancel, style: AppTextStyles.bodySmall),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            onConfirm();
          },
          child: Text(l10n.profileConfirmDelete, style: AppTextStyles.linkBold),
        ),
      ],
    );
  }
}
