import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ordary/core/theme/app_colors.dart';
import 'package:ordary/core/theme/app_text_styles.dart';
import 'package:ordary/core/theme/app_theme.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  test('AppColors expose expected palette hex values', () {
    expect(AppColors.primary, const Color(0xFFF43A3D));
    expect(AppColors.primaryLight, const Color(0x33F43A3D));
    expect(AppColors.secondaryLight, const Color(0xFFEAF2F7));
    expect(AppColors.background, const Color(0xFFF5F2FA));
    expect(AppColors.surface, const Color(0xFFFFFFFF));
    expect(AppColors.border, const Color(0xFFDED8E8));
    expect(AppColors.textPrimary, const Color(0xFF000000));
    expect(AppColors.textSecondary, const Color(0xFFA09AA7));
    expect(AppColors.success, const Color(0xFF16B77A));
    expect(AppColors.warning, const Color(0xFFF5A000));
    expect(AppColors.error, const Color(0xFFDC3545));
    expect(AppColors.info, const Color(0xFF159AD6));
  });

  testWidgets('AppTheme.lightTheme builds cleanly with ScreenUtilInit', (
    tester,
  ) async {
    late ThemeData capturedTheme;
    late TextStyle capturedTitleStyle;

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (context, child) {
          return MaterialApp(
            theme: AppTheme.lightTheme,
            home: Builder(
              builder: (context) {
                capturedTheme = Theme.of(context);
                capturedTitleStyle = AppTextStyles.titleLarge;
                return const Scaffold(body: SizedBox.shrink());
              },
            ),
          );
        },
      ),
    );

    expect(capturedTheme.brightness, Brightness.light);
    expect(capturedTheme.scaffoldBackgroundColor, AppColors.background);
    expect(capturedTheme.colorScheme.primary, AppColors.primary);
    expect(capturedTheme.colorScheme.surface, AppColors.surface);
    expect(capturedTheme.colorScheme.error, AppColors.error);
    expect(capturedTitleStyle.color, AppColors.textPrimary);
  });
}
