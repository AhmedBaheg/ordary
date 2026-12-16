import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/utils/onboarding_storage.dart';
import '../widgets/auth_otp_form.dart';
import '../widgets/auth_scroll_scaffold.dart';

/// UI-only phone verification screen entered after account creation.
class PhoneVerificationView extends StatelessWidget {
  const PhoneVerificationView({super.key, this.phoneNumber});

  final String? phoneNumber;

  @override
  Widget build(BuildContext context) {
    return AuthScrollScaffold(
      topSpacing: AppDimensions.spacingDividerGap,
      avatarBottomSpacing: AppDimensions.spacingOtpTitle,
      child: AuthOtpForm(
        phoneNumber: phoneNumber,
        onVerified: () async {
          final hasSeenOnboarding = await OnboardingStorage.hasSeenOnboarding();
          final hasSeenPermission =
              await OnboardingStorage.hasSeenLocationPermission();
          if (!context.mounted) return;
          if (!hasSeenOnboarding) {
            context.go(Routes.onboarding);
          } else if (!hasSeenPermission) {
            context.go(Routes.locationPermission);
          } else {
            context.go(Routes.home);
          }
        },
      ),
    );
  }
}
