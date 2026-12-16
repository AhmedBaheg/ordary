import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/onboarding_storage.dart';
import '../widgets/onboarding_controls.dart';
import '../widgets/onboarding_slide.dart';

/// UI-only onboarding flow shown once after authentication.
class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<({String title, String subtitle})> _slides(AppLocalizations l10n) {
    return [
      (
        title: l10n.onboardingDeliveryTitle,
        subtitle: l10n.onboardingDeliverySubtitle,
      ),
      (
        title: l10n.onboardingPaymentTitle,
        subtitle: l10n.onboardingPaymentSubtitle,
      ),
      (title: l10n.onboardingFoodTitle, subtitle: l10n.onboardingFoodSubtitle),
    ];
  }

  Future<void> _completeOnboarding() async {
    await OnboardingStorage.markOnboardingSeen();
    final hasSeenPermission =
        await OnboardingStorage.hasSeenLocationPermission();
    if (mounted) {
      context.go(hasSeenPermission ? Routes.home : Routes.locationPermission);
    }
  }

  void _onNext(int totalCount) {
    if (_currentIndex < totalCount - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      );
      return;
    }
    _completeOnboarding();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final slides = _slides(l10n);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: slides.length,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemBuilder: (context, index) {
                  final slide = slides[index];
                  return OnboardingSlide(
                    title: slide.title,
                    subtitle: slide.subtitle,
                  );
                },
              ),
            ),
            OnboardingControls(
              currentIndex: _currentIndex,
              totalCount: slides.length,
              onNext: () => _onNext(slides.length),
              onSkip: _completeOnboarding,
            ),
            SizedBox(height: AppDimensions.spacingActionGap),
          ],
        ),
      ),
    );
  }
}
