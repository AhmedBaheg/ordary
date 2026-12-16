import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validation.dart';
import '../../../../core/widgets/app_text_field.dart';
import 'custom_order_location_card.dart';
import 'custom_order_notes_field.dart';

/// Restaurant / Store destination form fields shown when Store is selected.
class CustomOrderStoreFields extends StatelessWidget {
  const CustomOrderStoreFields({
    super.key,
    required this.placeNameController,
    required this.notesController,
    required this.destinationAddress,
    required this.onPickLocation,
  });

  final TextEditingController placeNameController;
  final TextEditingController notesController;
  final String? destinationAddress;
  final VoidCallback onPickLocation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hasAddress =
        destinationAddress != null && destinationAddress!.trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.customOrderPlaceInfoTitle,
          style: AppTextStyles.homeStoreTitle,
        ),
        SizedBox(height: AppDimensions.spacingXs),
        AppTextField(
          controller: placeNameController,
          hintText: l10n.customOrderPlaceNameHint,
          hintStyle: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
          borderRadius: AppDimensions.radiusXl,
          textInputAction: TextInputAction.next,
          validator: (v) => Validation.validateRequired(
            v,
            fieldLabel: l10n.customOrderPlaceNameHint,
            l10n: l10n,
          ),
        ),
        SizedBox(height: AppDimensions.spacingSm),
        CustomOrderLocationCard(
          title: l10n.customOrderPlaceLocationTitle,
          subtitle: hasAddress
              ? destinationAddress!
              : l10n.customOrderPlaceLocationHint,
          hasLocation: hasAddress,
          onTap: onPickLocation,
        ),
        SizedBox(height: AppDimensions.spacingLg),
        CustomOrderNotesField(
          title: l10n.customOrderWhatNeededTitle,
          hint: l10n.customOrderWhatNeededHint,
          controller: notesController,
        ),
      ],
    );
  }
}
