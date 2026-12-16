import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Countdown timer, submit slot, and resend-code button for OTP screens.
class AuthOtpResendSection extends StatefulWidget {
  const AuthOtpResendSection({
    super.key,
    required this.submitButton,
    this.onResend,
  });

  final Widget submitButton;
  final VoidCallback? onResend;

  @override
  State<AuthOtpResendSection> createState() => _AuthOtpResendSectionState();
}

class _AuthOtpResendSectionState extends State<AuthOtpResendSection> {
  static const int _initialSeconds = 60;

  Timer? _timer;
  int _secondsRemaining = _initialSeconds;

  @override
  void initState() {
    super.initState();
    _startTimer(reset: false);
  }

  void _startTimer({bool reset = true}) {
    _timer?.cancel();
    if (reset) {
      setState(() => _secondsRemaining = _initialSeconds);
    }
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining <= 1) {
        timer.cancel();
        setState(() => _secondsRemaining = 0);
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _formattedTime {
    final minutes = _secondsRemaining ~/ 60;
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final canResend = _secondsRemaining == 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.authResendIn,
          textAlign: TextAlign.center,
          style: AppTextStyles.caption,
        ),
        SizedBox(height: AppDimensions.spacingXxs),
        Text(
          _formattedTime,
          textAlign: TextAlign.center,
          style: AppTextStyles.labelSmall.copyWith(color: AppColors.primary),
        ),
        SizedBox(height: AppDimensions.spacingLg),
        widget.submitButton,
        SizedBox(height: AppDimensions.spacingMd),
        Center(
          child: TextButton(
            onPressed: canResend
                ? () {
                    _startTimer();
                    widget.onResend?.call();
                  }
                : null,
            child: Text(
              l10n.authResendCode,
              style: AppTextStyles.link.copyWith(
                color: canResend ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
