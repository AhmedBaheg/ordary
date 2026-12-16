import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validation.dart';
import 'auth_password_field.dart';

/// Password and confirm-password inputs for [CreateAccountFormFields].
class CreateAccountPasswordFields extends StatelessWidget {
  const CreateAccountPasswordFields({
    super.key,
    required this.passwordController,
    required this.confirmPasswordController,
  });

  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      children: [
        AuthPasswordField(
          controller: passwordController,
          labelText: l10n.authPasswordLabel,
          labelStyle: AppTextStyles.labelSmall,
          hintText: l10n.authStrongPasswordHint,
          isCompact: true,
          textInputAction: TextInputAction.next,
          validator: (v) => Validation.validatePassword(v, l10n: l10n),
        ),
        SizedBox(height: AppDimensions.spacingMd),
        AuthPasswordField(
          controller: confirmPasswordController,
          labelText: l10n.authConfirmPasswordLabel,
          labelStyle: AppTextStyles.labelSmall,
          hintText: l10n.authStrongPasswordHint,
          isCompact: true,
          textInputAction: TextInputAction.done,
          validator: (v) => Validation.validateConfirmPassword(
            v,
            passwordController: passwordController,
            l10n: l10n,
          ),
        ),
      ],
    );
  }
}
