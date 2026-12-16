import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_primary_button.dart';
import 'login_google_button.dart';

/// Primary login CTA, divider, Google button, and create-account footer.
class LoginActionsSection extends StatelessWidget {
  const LoginActionsSection({super.key, required this.onLoginPressed});

  final VoidCallback onLoginPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppPrimaryButton(
          text: l10n.authLoginButton,
          borderRadius: AppDimensions.radiusLg,
          onPressed: onLoginPressed,
        ),
        SizedBox(height: AppDimensions.spacingDividerGap),
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.inputPaddingHorizontal,
              ),
              child: Text(l10n.authOrDivider, style: AppTextStyles.caption),
            ),
            const Expanded(child: Divider()),
          ],
        ),
        SizedBox(height: AppDimensions.spacingLg),
        LoginGoogleButton(onPressed: () {}),
        SizedBox(height: AppDimensions.spacingLg),
        Text(
          l10n.authNoAccount,
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        SizedBox(height: AppDimensions.spacingXxs),
        Center(
          child: TextButton(
            onPressed: () => context.push(Routes.createAccount),
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              l10n.authCreateAccountAction,
              style: AppTextStyles.linkBold,
            ),
          ),
        ),
      ],
    );
  }
}
