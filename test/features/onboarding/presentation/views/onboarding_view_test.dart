import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/core/utils/onboarding_storage.dart';
import 'package:ordary/features/home/presentation/views/home_view.dart';
import 'package:ordary/features/onboarding/presentation/views/location_permission_view.dart';
import 'package:ordary/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpAtRoute(
    WidgetTester tester,
    String route, {
    String languageCode = 'ar',
    bool hasSeenOnboarding = false,
    bool hasSeenLocationPermission = false,
    Size surfaceSize = const Size(390, 844),
  }) async {
    tester.view.physicalSize = surfaceSize;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    SharedPreferences.setMockInitialValues({
      'has_selected_language': true,
      'selected_language_code': languageCode,
      if (hasSeenOnboarding) 'has_seen_onboarding': true,
      if (hasSeenLocationPermission) 'has_seen_location_permission': true,
    });
    final preferences = await SharedPreferences.getInstance();
    final router = AppRouter.createRouter()..go(route);

    await tester.pumpWidget(
      OrdaryApp(localeStorage: LocaleStorage(preferences), router: router),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'OnboardingView walks Delivery -> Payment -> Food and saves seen',
    (tester) async {
      await pumpAtRoute(tester, Routes.onboarding);

      expect(find.byType(OnboardingView), findsOneWidget);
      expect(find.text('توصيل سريع'), findsOneWidget);
      expect(find.text('طلباتك توصل بأسرع وقت'), findsOneWidget);
      expect(find.text('تخطي'), findsNothing);

      await tester.tap(find.text('التالي'));
      await tester.pumpAndSettle();

      expect(find.text('ادفع بسهولة'), findsOneWidget);
      expect(find.text('ادفع كاش أو أونلاين بكل سهولة'), findsOneWidget);
      expect(find.text('تخطي'), findsOneWidget);

      await tester.tap(find.text('التالي'));
      await tester.pumpAndSettle();

      expect(find.text('اطلب الأكلات اللي بتحبها'), findsOneWidget);
      expect(
        find.text('اختار من أقرب المطاعم ليك كل الأكل اللي انت محتاجه'),
        findsOneWidget,
      );
      expect(find.text('تخطي'), findsOneWidget);

      await tester.tap(find.text('التالي'));
      await tester.pumpAndSettle();

      expect(await OnboardingStorage.hasSeenOnboarding(), isTrue);
      expect(find.byType(LocationPermissionView), findsOneWidget);
    },
  );

  testWidgets('OnboardingView Skip marks onboarding seen', (tester) async {
    await pumpAtRoute(
      tester,
      Routes.onboarding,
      languageCode: 'en',
      hasSeenLocationPermission: true,
    );

    expect(find.text('Fast Delivery'), findsOneWidget);
    expect(find.text('Skip'), findsNothing);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Pay Easily'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(await OnboardingStorage.hasSeenOnboarding(), isTrue);
    expect(find.byType(HomeView), findsOneWidget);
  });

  testWidgets('LoginView navigates to OnboardingView only on first auth', (
    tester,
  ) async {
    await pumpAtRoute(tester, Routes.login, hasSeenOnboarding: false);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), '01024243535');
    await tester.enterText(fields.at(1), '123456');
    await tester.tap(find.text('تسجيل الدخول').last);
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingView), findsOneWidget);

    await pumpAtRoute(
      tester,
      Routes.login,
      hasSeenOnboarding: true,
      hasSeenLocationPermission: true,
    );
    final fieldsSecond = find.byType(TextFormField);
    await tester.enterText(fieldsSecond.at(0), '01024243535');
    await tester.enterText(fieldsSecond.at(1), '123456');
    await tester.tap(find.text('تسجيل الدخول').last);
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingView), findsNothing);
    expect(find.byType(HomeView), findsOneWidget);
  });

  testWidgets(
    'OnboardingView renders without overflow on small & large screens',
    (tester) async {
      for (final size in const [Size(320, 568), Size(430, 932)]) {
        await pumpAtRoute(
          tester,
          Routes.onboarding,
          languageCode: 'en',
          surfaceSize: size,
        );
        expect(tester.takeException(), isNull);
      }
    },
  );
}
