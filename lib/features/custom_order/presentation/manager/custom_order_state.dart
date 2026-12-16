import '../../domain/entities/custom_order_entity.dart';

/// Lifecycle status for loading defaults and submitting a custom order.
enum CustomOrderStatus { initial, loaded, submitting, submitted, failure }

/// Immutable state managed by [CustomOrderBloc].
class CustomOrderState {
  const CustomOrderState({
    this.status = CustomOrderStatus.initial,
    this.activeTab = CustomOrderTab.sender,
    this.destinationType = CustomOrderDestinationType.person,
    this.defaults,
    this.pickupAddress,
    this.destinationAddress,
  });

  final CustomOrderStatus status;
  final CustomOrderTab activeTab;
  final CustomOrderDestinationType destinationType;
  final CustomOrderDefaultsEntity? defaults;
  final String? pickupAddress;
  final String? destinationAddress;

  CustomOrderState copyWith({
    CustomOrderStatus? status,
    CustomOrderTab? activeTab,
    CustomOrderDestinationType? destinationType,
    CustomOrderDefaultsEntity? defaults,
    String? pickupAddress,
    String? destinationAddress,
    bool clearLocations = false,
  }) {
    return CustomOrderState(
      status: status ?? this.status,
      activeTab: activeTab ?? this.activeTab,
      destinationType: destinationType ?? this.destinationType,
      defaults: defaults ?? this.defaults,
      pickupAddress: clearLocations
          ? null
          : (pickupAddress ?? this.pickupAddress),
      destinationAddress: clearLocations
          ? null
          : (destinationAddress ?? this.destinationAddress),
    );
  }
}
