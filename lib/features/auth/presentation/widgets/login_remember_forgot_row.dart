import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Remember-me checkbox and Forgot Password link row on [LoginView].
class LoginRememberForgotRow extends StatelessWidget {
  const LoginRememberForgotRow({
    super.key,
    required this.rememberMe,
    required this.onToggleRememberMe,
  });

  final bool rememberMe;
  final VoidCallback onToggleRememberMe;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppDimensions.spacingTiny,
      runSpacing: AppDimensions.spacingTiny,
      children: [
        InkWell(
          onTap: onToggleRememberMe,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: AppDimensions.checkboxSize,
                height: AppDimensions.checkboxSize,
                decoration: BoxDecoration(
                  color: rememberMe ? AppColors.primary : AppColors.surface,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
                  border: Border.all(color: AppColors.primary, width: 1.5),
                ),
                child: rememberMe
                    ? Icon(
                        Icons.check,
                        size: AppDimensions.checkboxIconSize,
                        color: AppColors.onPrimary,
                      )
                    : null,
              ),
              SizedBox(width: AppDimensions.spacingTiny),
              Text(l10n.authRememberMe, style: AppTextStyles.labelMedium),
            ],
          ),
        ),
        TextButton(
          onPressed: () => context.push(Routes.forgotPassword),
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(l10n.authForgotPasswordLink, style: AppTextStyles.link),
        ),
      ],
    );
  }
}
