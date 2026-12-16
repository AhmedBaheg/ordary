import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validation.dart';

/// Single square numeric digit field used inside OTP verification rows.
class AuthOtpBox extends StatelessWidget {
  const AuthOtpBox({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SizedBox(
      width: AppDimensions.otpBoxSizeWidth,
      height: AppDimensions.otpBoxSizeHeight,
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: AppTextStyles.titleLarge,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        validator: (v) => Validation.otpValidator(v, l10n: l10n),
        onChanged: onChanged,
        decoration: InputDecoration(
          counterText: '',
          errorStyle: AppTextStyles.hiddenError,
          filled: true,
          fillColor: AppColors.surface,
          contentPadding: EdgeInsets.only(
            top: AppDimensions.spacingMd,
            bottom: AppDimensions.spacingMd,
          ),
          border: _border(AppColors.border),
          enabledBorder: _border(AppColors.border),
          focusedBorder: _border(AppColors.primary, width: 1.5),
          errorBorder: _border(AppColors.error),
          focusedErrorBorder: _border(AppColors.error, width: 1.5),
        ),
      ),
    );
  }

  OutlineInputBorder _border(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
