import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/auth/presentation/views/login_view.dart';
import 'package:ordary/features/language/data/data_sources/local/language_local_data_source.dart';
import 'package:ordary/features/language/data/repositories/language_repository_impl.dart';
import 'package:ordary/features/language/domain/use_cases/change_language_use_case.dart';
import 'package:ordary/features/language/domain/use_cases/get_language_use_case.dart';
import 'package:ordary/features/language/presentation/manager/language_cubit.dart';
import 'package:ordary/features/language/presentation/views/language_view.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<LocaleStorage> createStorage([
    Map<String, Object> values = const {},
  ]) async {
    SharedPreferences.setMockInitialValues(values);
    final preferences = await SharedPreferences.getInstance();
    return LocaleStorage(preferences);
  }

  testWidgets(
    'LanguageView renders Arabic UI, previews English, and saves on Next',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final storage = await createStorage();
      final router = AppRouter.createRouter()..go(Routes.language);

      await tester.pumpWidget(
        OrdaryApp(localeStorage: storage, router: router),
      );
      await tester.pumpAndSettle();

      expect(find.byType(LanguageView), findsOneWidget);
      expect(find.text('KOTTY'), findsOneWidget);
      expect(find.byType(SvgPicture), findsOneWidget);
      expect(find.text('اختر لغتك'), findsOneWidget);
      expect(find.text('اختر اللغة التي تود الاستمرار بها'), findsOneWidget);
      expect(find.text('🇬🇧 English'), findsOneWidget);
      expect(find.text('🇪🇬 عربي'), findsOneWidget);
      expect(find.text('التالي'), findsOneWidget);

      // Language tiles remain LTR even when the app locale is Arabic.
      final englishRect = tester.getRect(find.text('🇬🇧 English'));
      expect(englishRect.left, lessThan(200));

      await tester.tap(find.text('🇬🇧 English'));
      await tester.pumpAndSettle();

      // Preview switches UI immediately without persisting until Next is tapped.
      expect(find.text('Choose your language'), findsOneWidget);
      expect(
        find.text('Choose the language you want to continue with'),
        findsOneWidget,
      );
      expect(find.text('Next'), findsOneWidget);
      expect(storage.hasSelectedLanguage, isFalse);

      final nextButton = find.text('Next');
      await tester.ensureVisible(nextButton);
      await tester.tap(nextButton);
      await tester.pumpAndSettle();

      expect(storage.hasSelectedLanguage, isTrue);
      expect(storage.savedLanguageCode, LanguageCubit.englishCode);
      expect(find.byType(LoginView), findsOneWidget);
    },
  );

  testWidgets(
    'LanguageView renders without overflow on small & large screens',
    (tester) async {
      final storage = await createStorage();

      for (final size in const [Size(320, 568), Size(430, 932)]) {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final router = AppRouter.createRouter()..go(Routes.language);
        await tester.pumpWidget(
          OrdaryApp(localeStorage: storage, router: router),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
      }
    },
  );

  test('LanguageCubit emits LanguageLoading and LanguageChanged', () async {
    final storage = await createStorage();
    final repository = LanguageRepositoryImpl(
      LanguageLocalDataSourceImpl(storage),
    );
    final cubit = LanguageCubit(
      changeLanguageUseCase: ChangeLanguageUseCase(repository),
      getLanguageUseCase: GetLanguageUseCase(repository),
    );

    expect(cubit.state, isA<LanguageInitial>());
    expect(cubit.hasCompletedLanguageSelection, isFalse);

    await cubit.getLanguage();
    expect(
      cubit.state,
      LanguageChanged(locale: const Locale(LanguageCubit.arabicCode)),
    );

    cubit.previewLanguage(LanguageCubit.englishCode);
    expect(
      cubit.state,
      LanguageChanged(locale: const Locale(LanguageCubit.englishCode)),
    );
    expect(cubit.hasCompletedLanguageSelection, isFalse);

    await cubit.changeLanguage(LanguageCubit.englishCode);
    expect(
      cubit.state,
      LanguageChanged(locale: const Locale(LanguageCubit.englishCode)),
    );
    expect(cubit.hasCompletedLanguageSelection, isTrue);
    expect(storage.savedLanguageCode, LanguageCubit.englishCode);

    await cubit.close();
  });
}
