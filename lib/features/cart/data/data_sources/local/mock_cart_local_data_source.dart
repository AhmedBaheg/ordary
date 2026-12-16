import '../../models/cart_model.dart';

/// Mock local data source supplying cart items, checkout store item, & fees.
abstract interface class MockCartLocalDataSource {
  Future<List<CartCatalogItemModel>> getCartItems();
  Future<CheckoutStoreItemModel> getCheckoutItem();
  Future<PaymentBreakdownModel> getPaymentBreakdown();
  Future<void> submitOrder({required bool isScheduled});
}

class MockCartLocalDataSourceImpl implements MockCartLocalDataSource {
  const MockCartLocalDataSourceImpl();

  @override
  Future<List<CartCatalogItemModel>> getCartItems() async {
    return const [
      CartCatalogItemModel(
        id: 'croissant',
        titleAr: 'كروسان بالشوكولاتة',
        titleEn: 'Chocolate Croissant',
        subtitleAr: '200 جرام',
        subtitleEn: '200 g',
        unitPrice: 225,
      ),
      CartCatalogItemModel(
        id: 'adidas_shoes',
        titleAr: 'حذاء أديداس',
        titleEn: 'Adidas Shoes',
        subtitleAr: 'المقاس 40',
        subtitleEn: 'Size 40',
        unitPrice: 500,
      ),
    ];
  }

  @override
  Future<CheckoutStoreItemModel> getCheckoutItem() async {
    return const CheckoutStoreItemModel(
      storeNameAr: 'متجر كوتي',
      storeNameEn: 'Kotty Store',
      itemNameAr: 'ساندوتش بطاطس سبايسي',
      itemNameEn: 'Spicy Fries Sandwich',
      unitPrice: 50,
      discount: 5,
      addons: 5,
    );
  }

  @override
  Future<PaymentBreakdownModel> getPaymentBreakdown() async {
    return const PaymentBreakdownModel(
      baseAmount: 65,
      vatAmount: 14,
      discountAmount: 10,
      homeDeliveryFee: 20,
      serviceFee: 5,
    );
  }

  @override
  Future<void> submitOrder({required bool isScheduled}) async {}
}
