import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/onboarding_storage.dart';
import '../../../../core/utils/validation.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../manager/auth_bloc.dart';
import '../manager/auth_event.dart';
import '../manager/auth_state.dart';
import '../widgets/auth_password_field.dart';
import '../widgets/auth_phone_device_badge.dart';
import '../widgets/login_actions_section.dart';
import '../widgets/login_brand_header.dart';
import '../widgets/login_remember_forgot_row.dart';

/// Login screen backed by [AuthBloc] with phone/password validation & Google CTA.
class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<AuthBloc>().add(
      LoginSubmitted(
        phoneNumber: _phoneController.text.trim(),
        password: _passwordController.text,
      ),
    );
  }

  Future<void> _navigateAfterAuth() async {
    final hasSeenOnboarding = await OnboardingStorage.hasSeenOnboarding();
    final hasSeenPermission =
        await OnboardingStorage.hasSeenLocationPermission();
    if (!mounted) return;
    if (!hasSeenOnboarding) {
      context.go(Routes.onboarding);
    } else if (!hasSeenPermission) {
      context.go(Routes.locationPermission);
    } else {
      context.go(Routes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) _navigateAfterAuth();
        },
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.pagePaddingHorizontal,
                ),
                sliver: SliverFillRemaining(
                  hasScrollBody: false,
                  child: _buildForm(l10n),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm(AppLocalizations l10n) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: AppDimensions.spacingLg),
          const LoginBrandHeader(),
          SizedBox(height: AppDimensions.spacingSectionSm),
          Text(l10n.authLoginTitle, style: AppTextStyles.displaySmall),
          SizedBox(height: AppDimensions.spacingFormGap),
          AppTextField(
            controller: _phoneController,
            labelText: l10n.authPhoneNumberLabel,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.next,
            prefixIcon: const AuthPhoneDeviceBadge(),
            validator: (v) => Validation.validatePhone(v, l10n: l10n),
          ),
          SizedBox(height: AppDimensions.spacingFieldGap),
          AuthPasswordField(
            controller: _passwordController,
            labelText: l10n.authPasswordLabel,
            textInputAction: TextInputAction.done,
            validator: (v) => Validation.validatePassword(v, l10n: l10n),
          ),
          SizedBox(height: AppDimensions.spacingMd),
          LoginRememberForgotRow(
            rememberMe: _rememberMe,
            onToggleRememberMe: () =>
                setState(() => _rememberMe = !_rememberMe),
          ),
          SizedBox(height: AppDimensions.spacingActionGap),
          LoginActionsSection(onLoginPressed: _submit),
          const Spacer(),
          SizedBox(height: AppDimensions.spacingLg),
        ],
      ),
    );
  }
}
