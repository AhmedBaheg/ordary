import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/custom_order_entity.dart';
import '../manager/custom_order_bloc.dart';
import '../manager/custom_order_event.dart';
import '../manager/custom_order_state.dart';

/// Holds form text controllers and action orchestration for [CustomOrderView].
class CustomOrderControllers {
  final senderName = TextEditingController();
  final senderPhone = TextEditingController();
  final personName = TextEditingController();
  final personPhone = TextEditingController();
  final personNotes = TextEditingController();
  final placeName = TextEditingController();
  final placeNotes = TextEditingController();

  bool _seeded = false;

  void seedDefaults(CustomOrderDefaultsEntity? defaults, String langCode) {
    if (_seeded || defaults == null) return;
    _seeded = true;
    senderName.text = defaults.senderName(langCode);
    senderPhone.text = defaults.senderPhone;
  }

  void handlePrimaryAction(
    BuildContext context,
    GlobalKey<FormState> formKey,
    CustomOrderState state,
  ) {
    if (!(formKey.currentState?.validate() ?? false)) return;
    final bloc = context.read<CustomOrderBloc>();
    if (state.activeTab == CustomOrderTab.sender) {
      bloc.add(const SelectCustomOrderTab(CustomOrderTab.receiver));
      return;
    }
    final isPerson = state.destinationType == CustomOrderDestinationType.person;
    bloc.add(
      SubmitCustomOrderRequested(
        CustomOrderSubmissionEntity(
          senderName: senderName.text.trim(),
          senderPhone: senderPhone.text.trim(),
          pickupAddress: state.pickupAddress ?? '',
          destinationType: state.destinationType,
          receiverOrPlaceName: (isPerson ? personName.text : placeName.text)
              .trim(),
          receiverPhone: isPerson ? personPhone.text.trim() : null,
          destinationAddress: isPerson ? null : state.destinationAddress,
          details: (isPerson ? personNotes.text : placeNotes.text).trim(),
        ),
      ),
    );
  }

  void dispose() {
    senderName.dispose();
    senderPhone.dispose();
    personName.dispose();
    personPhone.dispose();
    personNotes.dispose();
    placeName.dispose();
    placeNotes.dispose();
  }
}
