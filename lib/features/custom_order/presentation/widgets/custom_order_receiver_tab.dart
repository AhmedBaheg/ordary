import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../domain/entities/custom_order_entity.dart';
import 'custom_order_destination_selector.dart';
import 'custom_order_person_fields.dart';
import 'custom_order_store_fields.dart';

/// Receiver/place tab combining destination radio toggle with matching inputs.
class CustomOrderReceiverTab extends StatelessWidget {
  const CustomOrderReceiverTab({
    super.key,
    required this.destinationType,
    required this.onDestinationChanged,
    required this.personNameController,
    required this.personPhoneController,
    required this.personNotesController,
    required this.placeNameController,
    required this.placeNotesController,
    required this.destinationAddress,
    required this.onPickLocation,
  });

  final CustomOrderDestinationType destinationType;
  final ValueChanged<CustomOrderDestinationType> onDestinationChanged;
  final TextEditingController personNameController;
  final TextEditingController personPhoneController;
  final TextEditingController personNotesController;
  final TextEditingController placeNameController;
  final TextEditingController placeNotesController;
  final String? destinationAddress;
  final VoidCallback onPickLocation;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomOrderDestinationSelector(
          selectedType: destinationType,
          onChanged: onDestinationChanged,
        ),
        SizedBox(height: AppDimensions.spacingLg),
        if (destinationType == CustomOrderDestinationType.person)
          CustomOrderPersonFields(
            nameController: personNameController,
            phoneController: personPhoneController,
            notesController: personNotesController,
          )
        else
          CustomOrderStoreFields(
            placeNameController: placeNameController,
            notesController: placeNotesController,
            destinationAddress: destinationAddress,
            onPickLocation: onPickLocation,
          ),
      ],
    );
  }
}
