import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/use_cases/get_orders_use_case.dart';
import 'orders_event.dart';
import 'orders_state.dart';

/// Manages customer order loading and tab filtering across statuses.
class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  OrdersBloc({required this._getOrdersUseCase}) : super(const OrdersState()) {
    on<LoadOrders>(_onLoadOrders);
    on<SelectOrdersTab>((e, emit) => emit(state.copyWith(selectedTab: e.tab)));
  }

  final GetOrdersUseCase _getOrdersUseCase;

  Future<void> _onLoadOrders(
    LoadOrders event,
    Emitter<OrdersState> emit,
  ) async {
    final result = await _getOrdersUseCase();
    if (result is Success<List<OrderEntity>>) {
      emit(state.copyWith(orders: result.data, isLoaded: true));
    }
  }
}
