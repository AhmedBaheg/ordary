import '../../../../../core/assets/app_assets.dart';
import '../../models/home_overview_model.dart';

/// Mock local data source providing featured stores and offers for Home.
abstract interface class MockHomeLocalDataSource {
  Future<List<HomeStoreModel>> getFeaturedStores();
  Future<List<HomeOfferModel>> getSpecialOffers();
}

class MockHomeLocalDataSourceImpl implements MockHomeLocalDataSource {
  const MockHomeLocalDataSourceImpl();

  @override
  Future<List<HomeStoreModel>> getFeaturedStores() async {
    return const [
      HomeStoreModel(
        id: 'metro',
        nameAr: 'مترو ماركت',
        nameEn: 'Metro Market',
        categoryAr: 'سوبر ماركت',
        categoryEn: 'Supermarket',
        rating: '4.5',
        logoPath: AppAssets.storeMetro,
      ),
      HomeStoreModel(
        id: 'carrefour',
        nameAr: 'كارفور',
        nameEn: 'Carrefour',
        categoryAr: 'سوبر ماركت',
        categoryEn: 'Supermarket',
        rating: '4.5',
        logoPath: AppAssets.storeCarrefour,
      ),
    ];
  }

  @override
  Future<List<HomeOfferModel>> getSpecialOffers() async {
    return const [
      HomeOfferModel(
        id: 'nesquik',
        titleAr: 'نسكويك',
        titleEn: 'Nesquik',
        priceAmount: 65,
        imagePath: AppAssets.nesquikCereal,
      ),
      HomeOfferModel(
        id: 'detergent',
        titleAr: 'مسحوق غسيل',
        titleEn: 'Laundry Detergent',
        priceAmount: 120,
        imagePath: AppAssets.tideDetergent,
      ),
      HomeOfferModel(
        id: 'pasta',
        titleAr: 'مكرونة',
        titleEn: 'Pasta',
        priceAmount: 85,
        imagePath: AppAssets.elmalekaPasta,
      ),
    ];
  }
}
