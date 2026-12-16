import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/features/auth/presentation/views/login_view.dart';
import 'package:ordary/features/language/presentation/views/language_view.dart';
import 'package:ordary/features/splash/presentation/views/splash_view.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('First launch navigates from SplashView to LanguageView', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      OrdaryApp(
        localeStorage: LocaleStorage(preferences),
        router: AppRouter.createRouter(),
      ),
    );
    await tester.pump();
    expect(find.byType(SplashView), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    expect(find.byType(LanguageView), findsOneWidget);
  });

  testWidgets('Returning launch navigates from SplashView to LoginView', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'has_selected_language': true,
      'selected_language_code': 'ar',
    });
    final preferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      OrdaryApp(
        localeStorage: LocaleStorage(preferences),
        router: AppRouter.createRouter(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    expect(find.byType(LoginView), findsOneWidget);
    expect(find.byType(LanguageView), findsNothing);
  });
}
