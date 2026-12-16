import '../../models/supermarket_model.dart';

/// Mock local data source returning Supermarket and Metro store products.
abstract interface class MockSupermarketLocalDataSource {
  Future<List<SupermarketProductModel>> getOffers();
  Future<List<SupermarketProductModel>> getPopular();
  Future<List<StoreProductModel>> getStoreProducts();
}

class MockSupermarketLocalDataSourceImpl
    implements MockSupermarketLocalDataSource {
  const MockSupermarketLocalDataSourceImpl();

  @override
  Future<List<SupermarketProductModel>> getOffers() async {
    return const [
      SupermarketProductModel(
        id: 'offer_65',
        titleAr: 'منتج سوبر ماركت',
        titleEn: 'Supermarket Product',
        priceAmount: 65,
      ),
      SupermarketProductModel(
        id: 'offer_120',
        titleAr: 'منتج سوبر ماركت',
        titleEn: 'Supermarket Product',
        priceAmount: 120,
      ),
      SupermarketProductModel(
        id: 'offer_85',
        titleAr: 'منتج سوبر ماركت',
        titleEn: 'Supermarket Product',
        priceAmount: 85,
      ),
    ];
  }

  @override
  Future<List<SupermarketProductModel>> getPopular() async {
    return const [
      SupermarketProductModel(
        id: 'popular_160',
        titleAr: 'منتج الأكثر طلباً',
        titleEn: 'Popular Product',
        priceAmount: 160,
      ),
      SupermarketProductModel(
        id: 'popular_180',
        titleAr: 'منتج الأكثر طلباً',
        titleEn: 'Popular Product',
        priceAmount: 180,
      ),
    ];
  }

  @override
  Future<List<StoreProductModel>> getStoreProducts() async {
    return const [
      StoreProductModel(
        id: 'harpic',
        titleAr: 'هاربيك منظف المراحيض (زجاجة)',
        titleEn: 'Harpic Toilet Cleaner (Bottle)',
        priceAmount: 138,
        isFavorite: false,
      ),
      StoreProductModel(
        id: 'clorox',
        titleAr: 'كلوركس ألوان 4 لتر (زجاجة)',
        titleEn: 'Clorox Colors 4L (Bottle)',
        priceAmount: 155,
        isFavorite: false,
      ),
    ];
  }
}
