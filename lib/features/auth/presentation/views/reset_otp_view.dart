import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/routes.dart';
import '../widgets/auth_otp_form.dart';
import '../widgets/auth_scroll_scaffold.dart';

/// UI-only OTP verification screen for the password-reset flow.
class ResetOtpView extends StatelessWidget {
  const ResetOtpView({super.key, this.phoneNumber});

  final String? phoneNumber;

  @override
  Widget build(BuildContext context) {
    return AuthScrollScaffold(
      useTallAvatar: true,
      child: AuthOtpForm(
        phoneNumber: phoneNumber,
        centerTitle: false,
        onVerified: () => context.push(Routes.newPassword),
      ),
    );
  }
}
