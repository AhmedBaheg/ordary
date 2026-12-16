import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../domain/entities/cart_entity.dart';
import '../../domain/use_cases/get_cart_overview_use_case.dart';
import 'cart_event.dart';
import 'cart_state.dart';

/// Loads Cart mock data and handles checkout/payment options via use cases.
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc({
    required GetCartOverviewUseCase getCartOverviewUseCase,
    required this._submitOrderUseCase,
  }) : _getOverviewUseCase = getCartOverviewUseCase,
       super(const CartState()) {
    on<LoadCartOverview>(_onLoad);
    on<SelectDeliveryMethod>(
      (e, emit) => emit(state.copyWith(isHomeDelivery: e.isHomeDelivery)),
    );
    on<SelectPaymentMethod>(
      (e, emit) => emit(state.copyWith(isCashSelected: e.isCash)),
    );
    on<SubmitOrderRequested>(_onSubmit);
  }

  final GetCartOverviewUseCase _getOverviewUseCase;
  final SubmitOrderUseCase _submitOrderUseCase;

  Future<void> _onLoad(LoadCartOverview event, Emitter<CartState> emit) async {
    final result = await _getOverviewUseCase();
    if (result is Success<CartOverviewEntity>) {
      emit(
        state.copyWith(
          cartItems: result.data.cartItems,
          checkoutItem: result.data.checkoutItem,
          payment: result.data.payment,
        ),
      );
    }
  }

  Future<void> _onSubmit(
    SubmitOrderRequested event,
    Emitter<CartState> emit,
  ) async {
    await _submitOrderUseCase(isScheduled: event.isScheduled);
    emit(state.copyWith(lastOrderScheduled: event.isScheduled));
  }
}
