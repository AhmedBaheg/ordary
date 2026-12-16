import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Footer link directing existing users back to Login from Create Account.
class CreateAccountFooter extends StatelessWidget {
  const CreateAccountFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Center(
      child: Text.rich(
        TextSpan(
          text: l10n.authAlreadyHaveAccount,
          style: AppTextStyles.caption,
          children: [
            TextSpan(
              text: l10n.authLoginTitle,
              style: AppTextStyles.linkUnderlined,
              recognizer: TapGestureRecognizer()
                ..onTap = () => context.go(Routes.login),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
