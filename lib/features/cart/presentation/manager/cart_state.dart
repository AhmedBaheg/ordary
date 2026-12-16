import '../../domain/entities/cart_entity.dart';

/// Immutable state for [CartBloc] (catalog, delivery/payment choices & submit).
final class CartState {
  const CartState({
    this.cartItems = const [],
    this.checkoutItem,
    this.payment = const PaymentBreakdownEntity(
      vatAmount: 14,
      discountAmount: 10,
      homeDeliveryFee: 20,
      serviceFee: 5,
      baseAmount: 65,
    ),
    this.isHomeDelivery = true,
    this.isCashSelected = true,
    this.lastOrderScheduled,
  });

  final List<CartCatalogItemEntity> cartItems;
  final CheckoutStoreItemEntity? checkoutItem;
  final PaymentBreakdownEntity payment;
  final bool isHomeDelivery;
  final bool isCashSelected;
  final bool? lastOrderScheduled;

  int get paymentTotal => payment.totalFor(isHomeDelivery: isHomeDelivery);

  CartState copyWith({
    List<CartCatalogItemEntity>? cartItems,
    CheckoutStoreItemEntity? checkoutItem,
    PaymentBreakdownEntity? payment,
    bool? isHomeDelivery,
    bool? isCashSelected,
    bool? lastOrderScheduled,
  }) {
    return CartState(
      cartItems: cartItems ?? this.cartItems,
      checkoutItem: checkoutItem ?? this.checkoutItem,
      payment: payment ?? this.payment,
      isHomeDelivery: isHomeDelivery ?? this.isHomeDelivery,
      isCashSelected: isCashSelected ?? this.isCashSelected,
      lastOrderScheduled: lastOrderScheduled,
    );
  }
}
