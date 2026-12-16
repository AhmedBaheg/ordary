import '../../domain/entities/cart_entity.dart';

/// Data models mapping mock local cart records to domain entities.
class CartCatalogItemModel extends CartCatalogItemEntity {
  const CartCatalogItemModel({
    required super.id,
    required super.titleAr,
    required super.titleEn,
    required super.subtitleAr,
    required super.subtitleEn,
    required super.unitPrice,
  });
}

class CheckoutStoreItemModel extends CheckoutStoreItemEntity {
  const CheckoutStoreItemModel({
    required super.storeNameAr,
    required super.storeNameEn,
    required super.itemNameAr,
    required super.itemNameEn,
    required super.unitPrice,
    required super.discount,
    required super.addons,
  });
}

class PaymentBreakdownModel extends PaymentBreakdownEntity {
  const PaymentBreakdownModel({
    required super.vatAmount,
    required super.discountAmount,
    required super.homeDeliveryFee,
    required super.serviceFee,
    required super.baseAmount,
  });
}
