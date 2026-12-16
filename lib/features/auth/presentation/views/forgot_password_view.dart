import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validation.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../widgets/auth_scroll_scaffold.dart';

/// UI-only forgot-password screen accepting the user's phone number.
class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.push(Routes.resetOtp, extra: _phoneController.text.trim());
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
              l10n.authForgotPasswordTitle,
              style: AppTextStyles.headlineMedium,
            ),
            SizedBox(height: AppDimensions.spacingXxs),
            Text(
              l10n.authForgotPasswordSubtitle,
              style: AppTextStyles.labelMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: AppDimensions.spacingLg),
            AppTextField(
              controller: _phoneController,
              labelText: l10n.authPhoneNumberLabel,
              labelStyle: AppTextStyles.labelSmall,
              hintText: l10n.authPhoneHint,
              isCompact: true,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.done,
              prefixIcon: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.inputCompactPadding,
                ),
                child: SvgPicture.asset(
                  AppAssets.phoneIcon,
                  width: AppDimensions.headerIconSize,
                  height: AppDimensions.headerIconSize,
                ),
              ),
              validator: (v) => Validation.validatePhone(v, l10n: l10n),
            ),
            SizedBox(height: AppDimensions.spacingFieldGap),
            AppPrimaryButton(
              text: l10n.authSendVerificationCode,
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
