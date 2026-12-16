import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validation.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../widgets/auth_password_field.dart';
import '../widgets/auth_scroll_scaffold.dart';

/// UI-only screen for entering and confirming a new password.
class NewPasswordView extends StatefulWidget {
  const NewPasswordView({super.key});

  @override
  State<NewPasswordView> createState() => _NewPasswordViewState();
}

class _NewPasswordViewState extends State<NewPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.go(Routes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AuthScrollScaffold(
      useTallAvatar: true,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.authNewPasswordTitle,
              style: AppTextStyles.headlineMedium,
            ),
            SizedBox(height: AppDimensions.spacing36),
            AuthPasswordField(
              controller: _passwordController,
              labelText: l10n.authNewPasswordLabel,
              labelStyle: AppTextStyles.labelSmall,
              hintText: l10n.authStrongPasswordHint,
              isCompact: true,
              textInputAction: TextInputAction.next,
              validator: (v) => Validation.validatePassword(v, l10n: l10n),
            ),
            SizedBox(height: AppDimensions.spacingFieldGap),
            AuthPasswordField(
              controller: _confirmPasswordController,
              labelText: l10n.authConfirmNewPasswordLabel,
              labelStyle: AppTextStyles.labelSmall,
              hintText: l10n.authStrongPasswordHint,
              isCompact: true,
              textInputAction: TextInputAction.done,
              validator: (v) => Validation.validateConfirmPassword(
                v,
                passwordController: _passwordController,
                l10n: l10n,
              ),
            ),
            SizedBox(height: AppDimensions.spacing26),
            AppPrimaryButton(
              text: l10n.authConfirmButton,
              height: AppDimensions.buttonHeightMedium,
              textStyle: AppTextStyles.buttonCompact,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
