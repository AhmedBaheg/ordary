import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/services/seasonal_config_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../language/presentation/manager/language_cubit.dart';
import '../widgets/splash_background.dart';

/// Initial splash screen displaying seasonal background & animated Ordary logo.
class SplashView extends StatefulWidget {
  const SplashView({super.key, this.seasonalConfigService});

  final SeasonalConfigService? seasonalConfigService;

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _scaleAnimation = Tween<double>(
      begin: 0.9,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
    _scheduleFirstLaunchCheck();
  }

  void _scheduleFirstLaunchCheck() {
    _navigationTimer = Timer(const Duration(milliseconds: 3000), () {
      if (!mounted) return;
      final hasSelectedLanguage = context
          .read<LanguageCubit>()
          .hasCompletedLanguageSelection;
      context.go(hasSelectedLanguage ? Routes.login : Routes.language);
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bgAsset =
        widget.seasonalConfigService?.backgroundAsset ??
        AppAssets.logoBackground;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        fit: StackFit.expand,
        children: [
          SplashBackground(assetPath: bgAsset),
          SafeArea(
            child: Center(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: 0.6.sh),
                    child: Image.asset(
                      AppAssets.logo,
                      width: 390.w,
                      fit: BoxFit.contain,
                      semanticLabel: l10n.appName,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
