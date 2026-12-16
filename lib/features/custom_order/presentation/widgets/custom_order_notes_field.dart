import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validation.dart';
import '../../../../core/widgets/app_text_field.dart';

/// Shared multiline notes input section reused in person and store forms.
class CustomOrderNotesField extends StatelessWidget {
  const CustomOrderNotesField({
    super.key,
    required this.title,
    required this.hint,
    required this.controller,
  });

  final String title;
  final String hint;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.homeStoreTitle),
        SizedBox(height: AppDimensions.spacingXs),
        AppTextField(
          controller: controller,
          hintText: hint,
          hintStyle: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
          borderRadius: AppDimensions.radiusXl,
          minLines: 6,
          maxLines: 8,
          validator: (v) =>
              Validation.validateRequired(v, fieldLabel: title, l10n: l10n),
        ),
      ],
    );
  }
}
