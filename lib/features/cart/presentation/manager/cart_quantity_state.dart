part of 'cart_quantity_cubit.dart';

/// Immutable quantity and subtotal state for Cart and Checkout screens.
@immutable
final class CartQuantityState {
  const CartQuantityState({
    this.croissantQty = 1,
    this.shoesQty = 1,
    this.checkoutQty = 1,
  });

  static const int croissantUnitPrice = 225;
  static const int shoesUnitPrice = 500;
  static const int cartDeliveryFee = 20;
  static const int checkoutUnitPrice = 50;
  static const int checkoutDiscount = 5;
  static const int checkoutAddons = 5;

  final int croissantQty;
  final int shoesQty;
  final int checkoutQty;

  int get itemsSubtotal =>
      (croissantQty * croissantUnitPrice) + (shoesQty * shoesUnitPrice);

  int get activeDeliveryFee => itemsSubtotal == 0 ? 0 : cartDeliveryFee;

  int get itemsTotal => itemsSubtotal + activeDeliveryFee;

  int get checkoutSubtotal => checkoutQty * checkoutUnitPrice;

  int get checkoutTotal => checkoutQty == 0
      ? 0
      : checkoutSubtotal - checkoutDiscount + checkoutAddons;

  int quantityForItem(int index) => index == 0 ? croissantQty : shoesQty;

  CartQuantityState copyWith({
    int? croissantQty,
    int? shoesQty,
    int? checkoutQty,
  }) {
    return CartQuantityState(
      croissantQty: croissantQty ?? this.croissantQty,
      shoesQty: shoesQty ?? this.shoesQty,
      checkoutQty: checkoutQty ?? this.checkoutQty,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CartQuantityState &&
        other.croissantQty == croissantQty &&
        other.shoesQty == shoesQty &&
        other.checkoutQty == checkoutQty;
  }

  @override
  int get hashCode => Object.hash(croissantQty, shoesQty, checkoutQty);
}
