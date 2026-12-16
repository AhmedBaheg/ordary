/// Domain entities for Cart items, Checkout summary item, and Payment fees.
class CartCatalogItemEntity {
  const CartCatalogItemEntity({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.subtitleAr,
    required this.subtitleEn,
    required this.unitPrice,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final String subtitleAr;
  final String subtitleEn;
  final int unitPrice;

  String localizedTitle(String lang) => lang == 'ar' ? titleAr : titleEn;
  String localizedSubtitle(String lang) =>
      lang == 'ar' ? subtitleAr : subtitleEn;
}

class CheckoutStoreItemEntity {
  const CheckoutStoreItemEntity({
    required this.storeNameAr,
    required this.storeNameEn,
    required this.itemNameAr,
    required this.itemNameEn,
    required this.unitPrice,
    required this.discount,
    required this.addons,
  });

  final String storeNameAr;
  final String storeNameEn;
  final String itemNameAr;
  final String itemNameEn;
  final int unitPrice;
  final int discount;
  final int addons;

  String localizedStoreName(String lang) =>
      lang == 'ar' ? storeNameAr : storeNameEn;
  String localizedItemName(String lang) =>
      lang == 'ar' ? itemNameAr : itemNameEn;
}

class PaymentBreakdownEntity {
  const PaymentBreakdownEntity({
    required this.vatAmount,
    required this.discountAmount,
    required this.homeDeliveryFee,
    required this.serviceFee,
    required this.baseAmount,
  });

  final int vatAmount;
  final int discountAmount;
  final int homeDeliveryFee;
  final int serviceFee;
  final int baseAmount;

  int totalFor({required bool isHomeDelivery}) =>
      baseAmount +
      vatAmount -
      discountAmount +
      (isHomeDelivery ? homeDeliveryFee : 0) +
      serviceFee;
}

class CartOverviewEntity {
  const CartOverviewEntity({
    required this.cartItems,
    required this.checkoutItem,
    required this.payment,
  });

  final List<CartCatalogItemEntity> cartItems;
  final CheckoutStoreItemEntity checkoutItem;
  final PaymentBreakdownEntity payment;
}
