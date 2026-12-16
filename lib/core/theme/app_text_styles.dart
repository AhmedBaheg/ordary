import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Centralized typography styles using the Cairo font family and ScreenUtil sizing.
abstract final class AppTextStyles {
  static String? get fontFamily => GoogleFonts.inter().fontFamily;

  static TextStyle _style({
    required double fontSize,
    required FontWeight fontWeight,
    Color color = AppColors.textPrimary,
    double? height,
    TextDecoration? decoration,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize.sp,
      fontWeight: fontWeight,
      color: color,
      height: height,
      decoration: decoration,
      decorationColor: color,
    );
  }

  // Display
  static TextStyle get displayLarge =>
      _style(fontSize: 32, fontWeight: FontWeight.w700);

  static TextStyle get displayMedium =>
      _style(fontSize: 26, fontWeight: FontWeight.w700);

  static TextStyle get displaySmall =>
      _style(fontSize: 28, fontWeight: FontWeight.w700);

  // Headline
  static TextStyle get headlineLarge =>
      _style(fontSize: 24, fontWeight: FontWeight.w700);

  static TextStyle get headlineMedium =>
      _style(fontSize: 21, fontWeight: FontWeight.w700);

  // Title
  static TextStyle get titleLarge =>
      _style(fontSize: 18, fontWeight: FontWeight.w600);

  static TextStyle get titleMedium =>
      _style(fontSize: 16, fontWeight: FontWeight.w600);

  static TextStyle get titleSmall =>
      _style(fontSize: 14, fontWeight: FontWeight.w600);

  // Body
  static TextStyle get bodyLarge =>
      _style(fontSize: 16, fontWeight: FontWeight.w400);

  static TextStyle get bodyMedium =>
      _style(fontSize: 14, fontWeight: FontWeight.w400);

  static TextStyle get bodySmall => _style(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  // Label
  static TextStyle get labelLarge =>
      _style(fontSize: 14, fontWeight: FontWeight.w500);

  static TextStyle get labelMedium => _style(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textMuted,
  );

  static TextStyle get labelSmall => _style(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.textMuted,
  );

  static TextStyle get caption => _style(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  // Links & Actions
  static TextStyle get link => _style(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.primary,
  );

  static TextStyle get linkBold => _style(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static TextStyle get linkUnderlined => _style(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: AppColors.primary,
    decoration: TextDecoration.underline,
  );

  // Button
  static TextStyle get button => _style(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.onPrimary,
  );

  static TextStyle get buttonCompact => _style(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.onPrimary,
  );

  // Navigation & Banner
  static TextStyle get bannerHeadline => _style(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.onPrimary,
  );

  static TextStyle get bannerLabel => _style(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.onPrimary,
  );

  static TextStyle get navLabelSelected => _style(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static TextStyle get navLabelUnselected => _style(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: AppColors.textMuted,
  );

  // Home cards & sections
  static TextStyle get homeSectionTitle =>
      _style(fontSize: 17, fontWeight: FontWeight.w700);

  static TextStyle get homeCardTitle =>
      _style(fontSize: 13, fontWeight: FontWeight.w700);

  static TextStyle get homeStoreTitle =>
      _style(fontSize: 14, fontWeight: FontWeight.w700);

  static TextStyle get homePrice => _style(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );

  static TextStyle get homeBannerCta => _style(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static TextStyle get homeBannerCaption => _style(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.onPrimary,
  );

  static TextStyle get productsPrice => _style(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  // Utility
  static TextStyle get hiddenError => const TextStyle(height: 0, fontSize: 0);
}
