import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../manager/auth_bloc.dart';
import '../manager/auth_event.dart';
import '../manager/auth_state.dart';
import '../widgets/auth_scroll_scaffold.dart';
import '../widgets/create_account_footer.dart';
import '../widgets/create_account_form_fields.dart';

/// Registration screen backed by [AuthBloc] before OTP verification.
class CreateAccountView extends StatefulWidget {
  const CreateAccountView({super.key});

  @override
  State<CreateAccountView> createState() => _CreateAccountViewState();
}

class _CreateAccountViewState extends State<CreateAccountView> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _governorateController = TextEditingController();
  final _regionController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _governorateController.dispose();
    _regionController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<AuthBloc>().add(
      CreateAccountSubmitted(
        fullName: _fullNameController.text.trim(),
        phoneNumber: _phoneController.text.trim(),
        governorate: _governorateController.text.trim(),
        region: _regionController.text.trim(),
        password: _passwordController.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAccountCreated) {
          context.push(Routes.phoneVerification, extra: state.user.phoneNumber);
        }
      },
      child: AuthScrollScaffold(
        topSpacing: AppDimensions.spacingLg,
        avatarBottomSpacing: AppDimensions.spacing18,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.authCreateAccountTitle,
                style: AppTextStyles.headlineMedium,
              ),
              SizedBox(height: AppDimensions.spacingXxs),
              Text(
                l10n.authCreateAccountSubtitle,
                style: AppTextStyles.caption,
              ),
              SizedBox(height: AppDimensions.spacingFieldGap),
              CreateAccountFormFields(
                fullNameController: _fullNameController,
                phoneController: _phoneController,
                governorateController: _governorateController,
                regionController: _regionController,
                passwordController: _passwordController,
                confirmPasswordController: _confirmPasswordController,
              ),
              SizedBox(height: AppDimensions.spacingFieldGap),
              AppPrimaryButton(
                text: l10n.authCreateAccountSubmit,
                height: AppDimensions.buttonHeightCompact,
                textStyle: AppTextStyles.buttonCompact,
                onPressed: _submit,
              ),
              SizedBox(height: AppDimensions.spacingMd),
              AppPrimaryButton(
                text: l10n.authPrevious,
                height: AppDimensions.buttonHeightCompact,
                backgroundColor: AppColors.secondaryButton,
                foregroundColor: AppColors.textMuted,
                textStyle: AppTextStyles.buttonCompact.copyWith(
                  color: AppColors.textMuted,
                ),
                onPressed: () => context.pop(),
              ),
              SizedBox(height: AppDimensions.spacing18),
              const CreateAccountFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
