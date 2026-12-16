import '../../domain/entities/order_entity.dart';

/// Immutable state exposed by [OrdersBloc].
class OrdersState {
  const OrdersState({
    this.orders = const [],
    this.selectedTab = OrderStatus.current,
    this.isLoaded = false,
  });

  final List<OrderEntity> orders;
  final OrderStatus selectedTab;
  final bool isLoaded;

  List<OrderEntity> get filteredOrders =>
      orders.where((o) => o.status == selectedTab).toList();

  OrdersState copyWith({
    List<OrderEntity>? orders,
    OrderStatus? selectedTab,
    bool? isLoaded,
  }) {
    return OrdersState(
      orders: orders ?? this.orders,
      selectedTab: selectedTab ?? this.selectedTab,
      isLoaded: isLoaded ?? this.isLoaded,
    );
  }
}
