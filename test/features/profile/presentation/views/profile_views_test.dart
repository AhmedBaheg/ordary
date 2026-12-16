import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/auth/presentation/views/login_view.dart';
import 'package:ordary/features/profile/data/data_sources/local/mock_profile_local_data_source.dart';
import 'package:ordary/features/profile/data/repo/profile_repo_impl.dart';
import 'package:ordary/features/profile/domain/use_cases/profile_use_cases.dart';
import 'package:ordary/features/profile/presentation/manager/profile_cubit.dart';
import 'package:ordary/features/profile/presentation/manager/profile_state.dart';
import 'package:ordary/features/profile/presentation/views/profile_menu_view.dart';
import 'package:ordary/features/profile/presentation/views/profile_settings_view.dart';
import 'package:ordary/features/profile/presentation/widgets/profile_switch.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpRoute(
    WidgetTester tester, {
    required String route,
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
    final router = AppRouter.createRouter()..go(route);

    await tester.pumpWidget(
      OrdaryApp(localeStorage: LocaleStorage(preferences), router: router),
    );
    await tester.pumpAndSettle();
  }

  test(
    'ProfileCubit loads mock profile, toggles settings, & logs out',
    () async {
      const repo = ProfileRepoImpl(MockProfileLocalDataSourceImpl());
      final cubit = ProfileCubit(
        getProfileUseCase: const GetProfileUseCase(repo),
        preferencesUseCase: const UpdateProfilePreferencesUseCase(repo),
        accountActionsUseCase: const ProfileAccountActionsUseCase(repo),
      );

      await cubit.loadProfile();
      expect(cubit.state.isLoaded, isTrue);
      expect(cubit.state.profile?.fullNameAr, 'عمر محمد');
      expect(cubit.state.profile?.walletBalance, 54);
      expect(cubit.state.profile?.isDarkMode, isFalse);
      expect(cubit.state.profile?.isNotificationsEnabled, isTrue);

      await cubit.toggleDarkMode();
      expect(cubit.state.profile?.isDarkMode, isTrue);

      await cubit.toggleNotifications();
      expect(cubit.state.profile?.isNotificationsEnabled, isFalse);

      await cubit.logout();
      expect(cubit.state.actionStatus, ProfileActionStatus.loggedOut);
      cubit.clearActionStatus();
      expect(cubit.state.actionStatus, ProfileActionStatus.idle);

      await cubit.deleteAccount();
      expect(cubit.state.actionStatus, ProfileActionStatus.accountDeleted);

      await cubit.close();
    },
  );

  testWidgets(
    'ProfileMenuView & ProfileSettingsView navigate and toggle state',
    (tester) async {
      await pumpRoute(tester, route: Routes.home, languageCode: 'ar');

      await tester.tap(find.text('القائمة'));
      await tester.pumpAndSettle();

      expect(find.byType(ProfileMenuView), findsOneWidget);
      expect(find.text('مستخدم'), findsOneWidget);
      expect(find.text('عمر محمد'), findsOneWidget);
      expect(find.text('0 نقاط'), findsOneWidget);
      expect(find.text('54 ج.م'), findsOneWidget);

      await tester.tap(find.text('الملف الشخصي'));
      await tester.pumpAndSettle();

      expect(find.byType(ProfileSettingsView), findsOneWidget);
      expect(find.text('عميل مميز'), findsOneWidget);
      expect(find.text('الوضع الداكن'), findsOneWidget);
      expect(find.text('الإشعارات'), findsOneWidget);
      expect(find.text('تغيير كلمة المرور'), findsOneWidget);

      final settingsCtx = tester.element(find.byType(ProfileSettingsView));
      await tester.tap(find.byType(ProfileSwitch).first);
      await tester.pumpAndSettle();
      expect(
        settingsCtx.read<ProfileCubit>().state.profile?.isDarkMode,
        isTrue,
      );

      await tester.tap(find.text('حذف الحساب نهائياً'));
      await tester.pumpAndSettle();
      expect(find.text('إلغاء'), findsOneWidget);
      await tester.tap(find.text('إلغاء'));
      await tester.pumpAndSettle();

      await tester.tap(find.bySemanticsLabel('السابق'));
      await tester.pumpAndSettle();
      expect(find.byType(ProfileMenuView), findsOneWidget);

      await tester.ensureVisible(find.text('تسجيل الخروج'));
      await tester.tap(find.text('تسجيل الخروج'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginView), findsOneWidget);
    },
  );

  testWidgets(
    'Profile screens render cleanly in English on small & large sizes',
    (tester) async {
      for (final route in [Routes.profileMenu, Routes.profileSettings]) {
        for (final size in const [Size(320, 568), Size(430, 932)]) {
          await pumpRoute(
            tester,
            route: route,
            languageCode: 'en',
            surfaceSize: size,
          );
          expect(tester.takeException(), isNull);
        }
      }
    },
  );
}
