import 'package:flutter/material.dart';

/// Centralized color tokens for the application's light theme.
abstract final class AppColors {
  // Brand colors
  static const Color primary = Color(0xFFF43A3D);
  static const Color primaryLight = Color(0x33F43A3D);
  static const Color secondaryLight = Color(0xFFEAF2F7);

  // Interface colors
  static const Color background = Color(0xFFF5F2FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color secondaryButton = Color(0xFFECEAF3);
  static const Color border = Color(0xFFDED8E8);
  static const Color textPrimary = Color(0xFF000000);
  static const Color textSecondary = Color(0xFFA09AA7);
  static const Color textMuted = Color(0xFF514A5F);
  static const Color onPrimary = surface;
  static const Color modalBarrier = Color(0x47241E35);

  // Status colors
  static const Color success = Color(0xFF16B77A);
  static const Color warning = Color(0xFFF5A000);
  static const Color error = Color(0xFFDC3545);
  static const Color info = Color(0xFF159AD6);
  static const Color ordersCompleted = Color(0xFF278A55);
  static const Color ordersCompletedLight = Color(0xFFEAF7EF);
  static const Color ordersCancelled = Color(0xFFB54B55);
  static const Color ordersCancelledLight = Color(0xFFFCEDEE);
  static const Color emptyCartDot = Color(0xFFDCD4FA);
  static const Color rewardsCreditGreen = Color(0xFF39A96B);
  static const Color rewardsMutedBorder = Color(0xFFC6C0CD);
  static const Color rewardsScaffold = Color(0xFFFCFAFF);
  static const Color containerBG = Color(0xFFFEEAEA);
}
