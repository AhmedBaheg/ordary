import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_primary_button.dart';
import 'auth_otp_boxes_row.dart';
import 'auth_otp_resend_section.dart';

/// Shared 4-digit OTP verification form with countdown timer and resend action.
class AuthOtpForm extends StatefulWidget {
  const AuthOtpForm({
    super.key,
    required this.onVerified,
    this.phoneNumber,
    this.centerTitle = true,
  });

  final VoidCallback onVerified;
  final String? phoneNumber;
  final bool centerTitle;

  @override
  State<AuthOtpForm> createState() => _AuthOtpFormState();
}

class _AuthOtpFormState extends State<AuthOtpForm> {
  static const int _otpLength = 4;
  final _formKey = GlobalKey<FormState>();
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(_otpLength, (_) => TextEditingController());
    _focusNodes = List.generate(_otpLength, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onDigitChanged(int index, String value) {
    if (value.isNotEmpty && index < _otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  void _submit(AppLocalizations l10n) {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onVerified();
      return;
    }
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.authOtpIncomplete)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final phone = widget.phoneNumber?.trim() ?? '';
    final subtitle = phone.isNotEmpty
        ? l10n.authOtpSentToPhone(phone)
        : l10n.authOtpSentGeneric;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.authPhoneVerificationTitle,
            textAlign: widget.centerTitle ? TextAlign.center : TextAlign.start,
            style: AppTextStyles.headlineMedium,
          ),
          SizedBox(height: AppDimensions.spacingLg),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.caption.copyWith(color: AppColors.primary),
          ),
          SizedBox(height: AppDimensions.spacingLg),
          AuthOtpBoxesRow(
            controllers: _controllers,
            focusNodes: _focusNodes,
            onDigitChanged: _onDigitChanged,
          ),
          SizedBox(height: AppDimensions.spacingLg),
          AuthOtpResendSection(
            submitButton: AppPrimaryButton(
              text: l10n.next,
              height: AppDimensions.buttonHeightCompact,
              textStyle: AppTextStyles.buttonCompact,
              onPressed: () => _submit(l10n),
            ),
          ),
        ],
      ),
    );
  }
}
