import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'cart_quantity_state.dart';

/// Manages item quantities and totals for Cart, Quick View, and Checkout.
class CartQuantityCubit extends Cubit<CartQuantityState> {
  CartQuantityCubit() : super(const CartQuantityState());

  void incrementItem(int index) {
    if (index == 0) {
      emit(state.copyWith(croissantQty: state.croissantQty + 1));
    } else if (index == 1) {
      emit(state.copyWith(shoesQty: state.shoesQty + 1));
    }
  }

  void decrementItem(int index) {
    if (index == 0 && state.croissantQty > 0) {
      emit(state.copyWith(croissantQty: state.croissantQty - 1));
    } else if (index == 1 && state.shoesQty > 0) {
      emit(state.copyWith(shoesQty: state.shoesQty - 1));
    }
  }

  void incrementCheckout() {
    emit(state.copyWith(checkoutQty: state.checkoutQty + 1));
  }

  void decrementCheckout() {
    if (state.checkoutQty > 0) {
      emit(state.copyWith(checkoutQty: state.checkoutQty - 1));
    }
  }

  void clearCheckout() {
    emit(state.copyWith(checkoutQty: 0));
  }
}
