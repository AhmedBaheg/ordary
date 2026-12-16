import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/di/app_bloc_providers.dart';
import 'core/localization/generated/app_localizations.dart';
import 'core/localization/locale_storage.dart';
import 'core/responsive/screen_util_config.dart';
import 'core/routing/app_router.dart';
import 'core/services/seasonal_config_service.dart';
import 'core/theme/app_theme.dart';
import 'features/language/presentation/manager/language_cubit.dart';
import 'features/onboarding/domain/repositories/location_repository.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final seasonalConfigService = SeasonalConfigService(
    FirebaseRemoteConfig.instance,
  );
  await seasonalConfigService.initialize();

  final preferences = await SharedPreferences.getInstance();

  runApp(
    OrdaryApp(
      localeStorage: LocaleStorage(preferences),
      router: AppRouter.createRouter(
        seasonalConfigService: seasonalConfigService,
      ),
    ),
  );
}

/// Root widget configuring ScreenUtil, Light Theme, Localization, and GoRouter.
class OrdaryApp extends StatelessWidget {
  const OrdaryApp({
    super.key,
    required this.localeStorage,
    this.router,
    this.locationRepository,
  });

  final LocaleStorage localeStorage;
  final GoRouter? router;
  final LocationRepository? locationRepository;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: AppBlocProviders.build(
        localeStorage: localeStorage,
        locationRepository: locationRepository,
      ),
      child: ScreenUtilConfig.init(
        builder: (context, child) {
          return BlocBuilder<LanguageCubit, LanguageState>(
            buildWhen: (previous, current) => current is LanguageChanged,
            builder: (context, state) {
              final locale = state is LanguageChanged
                  ? state.locale
                  : const Locale(LanguageCubit.defaultCode);

              return MaterialApp.router(
                debugShowCheckedModeBanner: false,
                locale: locale,
                theme: AppTheme.lightTheme,
                routerConfig: router ?? AppRouter.router,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                onGenerateTitle: (context) =>
                    AppLocalizations.of(context).appName,
              );
            },
          );
        },
      ),
    );
  }
}
