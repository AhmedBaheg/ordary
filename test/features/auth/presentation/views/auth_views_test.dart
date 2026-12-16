import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/constants/app_dimensions.dart';
import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/core/utils/validation.dart';
import 'package:ordary/features/auth/presentation/views/create_account_view.dart';
import 'package:ordary/features/auth/presentation/views/forgot_password_view.dart';
import 'package:ordary/features/auth/presentation/views/login_view.dart';
import 'package:ordary/features/auth/presentation/views/new_password_view.dart';
import 'package:ordary/features/auth/presentation/views/phone_verification_view.dart';
import 'package:ordary/features/auth/presentation/views/reset_otp_view.dart';
import 'package:ordary/features/auth/presentation/widgets/auth_phone_device_badge.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpAtRoute(
    WidgetTester tester,
    String route, {
    Object? extra,
    String languageCode = 'ar',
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
    });
    final preferences = await SharedPreferences.getInstance();
    final router = AppRouter.createRouter()..go(route, extra: extra);

    await tester.pumpWidget(
      OrdaryApp(localeStorage: LocaleStorage(preferences), router: router),
    );
    await tester.pumpAndSettle();
  }

  test('Validation handles phone, password, confirm password, and OTP', () {
    final passCtrl = TextEditingController(text: 'secret123');
    addTearDown(passCtrl.dispose);

    expect(Validation.validateName(''), isNotNull);
    expect(Validation.validateName('Ahmed'), isNull);
    expect(Validation.validatePhone('123'), isNotNull);
    expect(Validation.validatePhone('01024243535'), isNull);
    expect(Validation.validatePassword('12345'), isNotNull);
    expect(Validation.validatePassword('123456'), isNull);
    expect(
      Validation.validateConfirmPassword('wrong', passwordController: passCtrl),
      isNotNull,
    );
    expect(
      Validation.validateConfirmPassword(
        'secret123',
        passwordController: passCtrl,
      ),
      isNull,
    );
    expect(Validation.otpValidator('a'), isNotNull);
    expect(Validation.otpValidator('5'), isNull);
  });

  testWidgets('LoginView validates, toggles password & navigates', (
    tester,
  ) async {
    await pumpAtRoute(tester, Routes.login);

    expect(find.byType(LoginView), findsOneWidget);
    expect(find.text('KOTTY'), findsOneWidget);
    expect(find.text('تسجيل الدخول'), findsNWidgets(2));
    expect(find.text('سجل باستخدام جوجل'), findsOneWidget);

    final badgeContainer = tester.widget<Container>(
      find
          .descendant(
            of: find.byType(AuthPhoneDeviceBadge),
            matching: find.byType(Container),
          )
          .first,
    );
    final badgeDecoration = badgeContainer.decoration! as BoxDecoration;
    expect(
      badgeDecoration.borderRadius,
      BorderRadius.circular(AppDimensions.radiusLg),
    );

    await tester.tap(find.text('تسجيل الدخول').last);
    await tester.pumpAndSettle();
    expect(find.text('يرجى إدخال رقم الهاتف'), findsOneWidget);
    expect(find.text('يرجى إدخال كلمة المرور'), findsOneWidget);

    await tester.tap(find.text('هل نسيت كلمة المرور؟'));
    await tester.pumpAndSettle();
    expect(find.byType(ForgotPasswordView), findsOneWidget);
  });

  testWidgets('CreateAccountView validates and reaches PhoneVerificationView', (
    tester,
  ) async {
    await pumpAtRoute(tester, Routes.createAccount);

    expect(find.byType(CreateAccountView), findsOneWidget);

    final fields = find.byType(TextFormField);
    expect(fields, findsNWidgets(6));

    await tester.enterText(fields.at(0), 'Ahmed Baheg');
    await tester.enterText(fields.at(1), '01024243535');
    await tester.enterText(fields.at(2), 'Cairo');
    await tester.enterText(fields.at(3), 'Nasr City');
    await tester.enterText(fields.at(4), '123456');
    await tester.enterText(fields.at(5), '123456');

    final submitBtn = find.text('إنشاء الحساب والبدء');
    await tester.ensureVisible(submitBtn);
    await tester.tap(submitBtn);
    await tester.pumpAndSettle();

    expect(find.byType(PhoneVerificationView), findsOneWidget);
    expect(find.text('لقد أرسلنا رمز تأكيد للرقم 01024243535'), findsOneWidget);
  });

  testWidgets('ForgotPassword -> ResetOtp -> NewPassword -> Login flow', (
    tester,
  ) async {
    await pumpAtRoute(tester, Routes.forgotPassword);

    expect(find.byType(ForgotPasswordView), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), '01024243535');
    await tester.tap(find.text('إرسال رمز التحقق'));
    await tester.pumpAndSettle();

    expect(find.byType(ResetOtpView), findsOneWidget);
    final otpFields = find.byType(TextFormField);
    expect(otpFields, findsNWidgets(4));
    for (var i = 0; i < 4; i++) {
      await tester.enterText(otpFields.at(i), '${i + 1}');
    }
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();

    expect(find.byType(NewPasswordView), findsOneWidget);
    final passwordFields = find.byType(TextFormField);
    await tester.enterText(passwordFields.at(0), '123456');
    await tester.enterText(passwordFields.at(1), '123456');
    await tester.tap(find.text('تأكيد'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginView), findsOneWidget);
  });

  testWidgets('Auth screens render without overflow on small & large screens', (
    tester,
  ) async {
    for (final route in const [
      Routes.login,
      Routes.createAccount,
      Routes.phoneVerification,
      Routes.forgotPassword,
      Routes.resetOtp,
      Routes.newPassword,
    ]) {
      for (final size in const [Size(320, 568), Size(430, 932)]) {
        await pumpAtRoute(tester, route, surfaceSize: size, languageCode: 'en');
        expect(tester.takeException(), isNull);
      }
    }
  });
}
