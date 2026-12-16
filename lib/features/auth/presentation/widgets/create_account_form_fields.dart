import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validation.dart';
import '../../../../core/widgets/app_text_field.dart';
import 'auth_layered_svg_icon.dart';
import 'create_account_password_fields.dart';

/// Input fields section for the create-account registration form.
class CreateAccountFormFields extends StatelessWidget {
  const CreateAccountFormFields({
    super.key,
    required this.fullNameController,
    required this.phoneController,
    required this.governorateController,
    required this.regionController,
    required this.passwordController,
    required this.confirmPasswordController,
  });

  final TextEditingController fullNameController;
  final TextEditingController phoneController;
  final TextEditingController governorateController;
  final TextEditingController regionController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        AppTextField(
          controller: fullNameController,
          labelText: l10n.authFullNameLabel,
          labelStyle: AppTextStyles.labelSmall,
          hintText: l10n.authFullNameHint,
          isCompact: true,
          textInputAction: TextInputAction.next,
          prefixIcon: const AuthLayeredSvgIcon.user(),
          validator: (v) => Validation.validateName(v, l10n: l10n),
        ),
        SizedBox(height: AppDimensions.spacingMd),
        AppTextField(
          controller: phoneController,
          labelText: l10n.authPhoneNumberLabel,
          labelStyle: AppTextStyles.labelSmall,
          hintText: l10n.authPhoneHint,
          isCompact: true,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          prefixIcon: _svgPrefix(AppAssets.phoneIcon),
          validator: (v) => Validation.validatePhone(v, l10n: l10n),
        ),
        SizedBox(height: AppDimensions.spacingMd),
        AppTextField(
          controller: governorateController,
          labelText: l10n.authGovernorateLabel,
          labelStyle: AppTextStyles.labelSmall,
          hintText: l10n.authGovernorateHint,
          isCompact: true,
          textInputAction: TextInputAction.next,
          prefixIcon: _svgPrefix(AppAssets.locationIcon, width: 12.w),
          validator: (v) => Validation.validateRequired(
            v,
            fieldLabel: l10n.authGovernorateHint,
            l10n: l10n,
          ),
        ),
        SizedBox(height: AppDimensions.spacingMd),
        AppTextField(
          controller: regionController,
          labelText: l10n.authRegionLabel,
          labelStyle: AppTextStyles.labelSmall,
          hintText: l10n.authRegionHint,
          isCompact: true,
          textInputAction: TextInputAction.next,
          prefixIcon: const AuthLayeredSvgIcon.region(),
          validator: (v) => Validation.validateRequired(
            v,
            fieldLabel: l10n.authRegionHint,
            l10n: l10n,
          ),
        ),
        SizedBox(height: AppDimensions.spacingMd),
        CreateAccountPasswordFields(
          passwordController: passwordController,
          confirmPasswordController: confirmPasswordController,
        ),
      ],
    );
  }

  Widget _svgPrefix(String assetPath, {double? width}) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.inputCompactPadding,
      ),
      child: SvgPicture.asset(
        assetPath,
        width: width ?? AppDimensions.headerIconSize,
        height: AppDimensions.headerIconSize,
        fit: BoxFit.contain,
      ),
    );
  }
}
