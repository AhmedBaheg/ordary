import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../domain/entities/custom_order_entity.dart';
import '../manager/custom_order_state.dart';
import 'custom_order_bottom_button.dart';
import 'custom_order_controllers.dart';
import 'custom_order_header.dart';
import 'custom_order_receiver_tab.dart';
import 'custom_order_sender_tab.dart';
import 'custom_order_tab_bar.dart';

/// Layout body of [CustomOrderView] separating presentation from orchestration.
class CustomOrderBody extends StatelessWidget {
  const CustomOrderBody({
    super.key,
    required this.formKey,
    required this.controllers,
    required this.state,
    required this.onBackTap,
    required this.onTabSelected,
    required this.onDestinationChanged,
    required this.onPickLocation,
    required this.onActionPressed,
  });

  final GlobalKey<FormState> formKey;
  final CustomOrderControllers controllers;
  final CustomOrderState state;
  final VoidCallback onBackTap;
  final ValueChanged<CustomOrderTab> onTabSelected;
  final ValueChanged<CustomOrderDestinationType> onDestinationChanged;
  final ValueChanged<bool> onPickLocation;
  final VoidCallback onActionPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isSender = state.activeTab == CustomOrderTab.sender;

    return Column(
      children: [
        CustomOrderHeader(onBackTap: onBackTap),
        CustomOrderTabBar(
          activeTab: state.activeTab,
          onTabSelected: onTabSelected,
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(AppDimensions.homePaddingHorizontal),
            child: Form(
              key: formKey,
              child: isSender
                  ? CustomOrderSenderTab(
                      nameController: controllers.senderName,
                      phoneController: controllers.senderPhone,
                      pickupAddress: state.pickupAddress,
                      onPickLocation: () => onPickLocation(true),
                    )
                  : CustomOrderReceiverTab(
                      destinationType: state.destinationType,
                      onDestinationChanged: onDestinationChanged,
                      personNameController: controllers.personName,
                      personPhoneController: controllers.personPhone,
                      personNotesController: controllers.personNotes,
                      placeNameController: controllers.placeName,
                      placeNotesController: controllers.placeNotes,
                      destinationAddress: state.destinationAddress,
                      onPickLocation: () => onPickLocation(false),
                    ),
            ),
          ),
        ),
        CustomOrderBottomButton(
          label: isSender
              ? l10n.customOrderNext
              : l10n.customOrderSaveAndContinue,
          isLoading: state.status == CustomOrderStatus.submitting,
          onPressed: onActionPressed,
        ),
      ],
    );
  }
}
