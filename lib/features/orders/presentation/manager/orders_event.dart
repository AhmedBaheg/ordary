import '../../domain/entities/order_entity.dart';

/// Base event for [OrdersBloc].
sealed class OrdersEvent {
  const OrdersEvent();
}

/// Loads orders list from repository.
final class LoadOrders extends OrdersEvent {
  const LoadOrders();
}

/// Switches the active status filter tab (current, completed, cancelled).
final class SelectOrdersTab extends OrdersEvent {
  const SelectOrdersTab(this.tab);

  final OrderStatus tab;
}
