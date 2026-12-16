/// Base event for [CartBloc].
sealed class CartEvent {
  const CartEvent();
}

final class LoadCartOverview extends CartEvent {
  const LoadCartOverview();
}

final class SelectDeliveryMethod extends CartEvent {
  const SelectDeliveryMethod({required this.isHomeDelivery});

  final bool isHomeDelivery;
}

final class SelectPaymentMethod extends CartEvent {
  const SelectPaymentMethod({required this.isCash});

  final bool isCash;
}

final class SubmitOrderRequested extends CartEvent {
  const SubmitOrderRequested({required this.isScheduled});

  final bool isScheduled;
}
