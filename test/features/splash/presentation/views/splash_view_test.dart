import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/assets/app_assets.dart';
import 'package:ordary/core/di/app_bloc_providers.dart';
import 'package:ordary/core/localization/generated/app_localizations.dart';
import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/responsive/screen_util_config.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/services/seasonal_config_service.dart';
import 'package:ordary/core/theme/app_colors.dart';
import 'package:ordary/core/theme/app_theme.dart';
import 'package:ordary/features/auth/presentation/views/login_view.dart';
import 'package:ordary/features/splash/presentation/views/splash_view.dart';

class _StubSeasonalConfigService extends Fake implements SeasonalConfigService {
  _StubSeasonalConfigService(this.asset);

  final String asset;

  @override
  String get backgroundAsset => asset;
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpSplash(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
    Size surfaceSize = const Size(390, 844),
    SeasonalConfigService? seasonalConfigService,
  }) async {
    SharedPreferences.setMockInitialValues({
      'has_selected_language': true,
      'selected_language_code': locale.languageCode,
    });
    final preferences = await SharedPreferences.getInstance();
    final localeStorage = LocaleStorage(preferences);

    tester.view.physicalSize = surfaceSize;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: AppBlocProviders.build(localeStorage: localeStorage),
        child: ScreenUtilConfig.init(
          builder: (context, child) {
            return MaterialApp.router(
              locale: locale,
              theme: AppTheme.lightTheme,
              routerConfig: AppRouter.createRouter(
                seasonalConfigService: seasonalConfigService,
              ),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
            );
          },
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 700));
  }

  testWidgets('SplashView displays default background, logo, and navigates', (
    tester,
  ) async {
    await pumpSplash(tester);

    expect(find.byType(SplashView), findsOneWidget);
    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
    expect(scaffold.backgroundColor, AppColors.background);

    final images = tester.widgetList<Image>(find.byType(Image)).toList();
    expect(images.length, 2);
    expect((images[0].image as AssetImage).assetName, AppAssets.logoBackground);
    expect((images[1].image as AssetImage).assetName, AppAssets.logo);
    expect(images[1].semanticLabel, 'Ordary');

    await tester.pump(const Duration(milliseconds: 900));
    await tester.pumpAndSettle();
    expect(find.byType(LoginView), findsOneWidget);
  });

  testWidgets('SplashView displays seasonal New Year background when active', (
    tester,
  ) async {
    await pumpSplash(
      tester,
      seasonalConfigService: _StubSeasonalConfigService(
        AppAssets.happyNewYearBg,
      ),
    );

    final images = tester.widgetList<Image>(find.byType(Image)).toList();
    expect((images[0].image as AssetImage).assetName, AppAssets.happyNewYearBg);
    expect((images[1].image as AssetImage).assetName, AppAssets.logo);

    await tester.pump(const Duration(milliseconds: 900));
    await tester.pumpAndSettle();
    expect(find.byType(LoginView), findsOneWidget);
  });

  testWidgets('SplashView supports Arabic locale and small/large screens', (
    tester,
  ) async {
    await pumpSplash(
      tester,
      locale: const Locale('ar'),
      surfaceSize: const Size(320, 568),
    );
    final arLogo = tester.widgetList<Image>(find.byType(Image)).last;
    expect(arLogo.semanticLabel, 'أورداري');
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pumpAndSettle();

    await pumpSplash(
      tester,
      locale: const Locale('en'),
      surfaceSize: const Size(430, 932),
    );
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
