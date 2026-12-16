import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import 'location_bottom_sheet.dart';
import 'location_gps_button.dart';

/// Positioned GPS action button and confirmation bottom sheet on map picker.
class LocationBottomControls extends StatelessWidget {
  const LocationBottomControls({
    super.key,
    required this.address,
    required this.isSaving,
    required this.onGpsPressed,
    required this.onConfirmPressed,
  });

  final String address;
  final bool isSaving;
  final VoidCallback onGpsPressed;
  final VoidCallback onConfirmPressed;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.mapPaddingHorizontal,
            ),
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: LocationGpsButton(onPressed: onGpsPressed),
            ),
          ),
          SizedBox(height: AppDimensions.spacingMd),
          LocationBottomSheet(
            address: address,
            isSaving: isSaving,
            onConfirm: onConfirmPressed,
          ),
        ],
      ),
    );
  }
}
