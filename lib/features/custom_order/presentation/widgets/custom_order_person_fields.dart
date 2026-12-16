import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validation.dart';
import '../../../../core/widgets/app_text_field.dart';
import 'custom_order_notes_field.dart';

/// Person destination form fields shown when Person radio is selected.
class CustomOrderPersonFields extends StatelessWidget {
  const CustomOrderPersonFields({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.notesController,
  });

  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController notesController;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.customOrderPersonInfoTitle,
          style: AppTextStyles.homeStoreTitle,
        ),
        SizedBox(height: AppDimensions.spacingXs),
        AppTextField(
          controller: nameController,
          hintText: l10n.customOrderPersonNameHint,
          hintStyle: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
          borderRadius: AppDimensions.radiusXl,
          textInputAction: TextInputAction.next,
          validator: (v) => Validation.validateRequired(
            v,
            fieldLabel: l10n.customOrderPersonNameHint,
            l10n: l10n,
          ),
        ),
        SizedBox(height: AppDimensions.spacingSm),
        AppTextField(
          controller: phoneController,
          hintText: l10n.customOrderPhoneHint,
          hintStyle: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
          borderRadius: AppDimensions.radiusXl,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          suffixIcon: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppDimensions.spacingMd),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  l10n.customOrderPhoneCode,
                  textDirection: TextDirection.ltr,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          validator: (v) => Validation.validatePhone(v, l10n: l10n),
        ),
        SizedBox(height: AppDimensions.spacingLg),
        CustomOrderNotesField(
          title: l10n.customOrderExactNeedsTitle,
          hint: l10n.customOrderExactNeedsHint,
          controller: notesController,
        ),
      ],
    );
  }
}
