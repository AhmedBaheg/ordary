import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/utils/validation.dart';
import 'custom_order_labeled_field.dart';
import 'custom_order_location_card.dart';

/// Sender information tab showing name, phone, and pickup location selector.
class CustomOrderSenderTab extends StatelessWidget {
  const CustomOrderSenderTab({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.pickupAddress,
    required this.onPickLocation,
  });

  final TextEditingController nameController;
  final TextEditingController phoneController;
  final String? pickupAddress;
  final VoidCallback onPickLocation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hasAddress =
        pickupAddress != null && pickupAddress!.trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomOrderLabeledField(
          label: l10n.customOrderSenderNameLabel,
          controller: nameController,
          textInputAction: TextInputAction.next,
          validator: (v) => Validation.validateName(v, l10n: l10n),
        ),
        SizedBox(height: AppDimensions.spacingSm),
        CustomOrderLabeledField(
          label: l10n.customOrderSenderPhoneLabel,
          controller: phoneController,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.done,
          forceLtr: true,
          validator: (v) => Validation.validatePhone(v, l10n: l10n),
        ),
        SizedBox(height: AppDimensions.spacingMd),
        CustomOrderLocationCard(
          title: l10n.customOrderPickupLocationTitle,
          subtitle: hasAddress
              ? pickupAddress!
              : l10n.customOrderPickupLocationHint,
          hasLocation: hasAddress,
          onTap: onPickLocation,
        ),
      ],
    );
  }
}
