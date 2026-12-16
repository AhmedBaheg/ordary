import '../../domain/entities/custom_order_entity.dart';

/// Base event for [CustomOrderBloc].
sealed class CustomOrderEvent {
  const CustomOrderEvent();
}

/// Loads initial mock/local sender defaults.
final class LoadCustomOrderDefaults extends CustomOrderEvent {
  const LoadCustomOrderDefaults();
}

/// Switches active step tab between sender and receiver/place.
final class SelectCustomOrderTab extends CustomOrderEvent {
  const SelectCustomOrderTab(this.tab);

  final CustomOrderTab tab;
}

/// Switches destination type between person and restaurant/store.
final class SelectCustomOrderDestination extends CustomOrderEvent {
  const SelectCustomOrderDestination(this.destinationType);

  final CustomOrderDestinationType destinationType;
}

/// Stores selected pickup address from the map picker.
final class UpdatePickupAddress extends CustomOrderEvent {
  const UpdatePickupAddress(this.address);

  final String address;
}

/// Stores selected restaurant/store address from the map picker.
final class UpdateDestinationAddress extends CustomOrderEvent {
  const UpdateDestinationAddress(this.address);

  final String address;
}

/// Submits the completed custom order request.
final class SubmitCustomOrderRequested extends CustomOrderEvent {
  const SubmitCustomOrderRequested(this.submission);

  final CustomOrderSubmissionEntity submission;
}

/// Resets transient tab, locations, and status when opening the flow.
final class ResetCustomOrderFlow extends CustomOrderEvent {
  const ResetCustomOrderFlow();
}
