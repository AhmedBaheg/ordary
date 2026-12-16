import '../../../domain/entities/favorite_entity.dart';
import '../../models/favorite_model.dart';

/// Mock local data source supplying favorite product & store items.
abstract interface class MockFavoritesLocalDataSource {
  Future<List<FavoriteItemModel>> getFavorites();
}

class MockFavoritesLocalDataSourceImpl implements MockFavoritesLocalDataSource {
  const MockFavoritesLocalDataSourceImpl();

  @override
  Future<List<FavoriteItemModel>> getFavorites() async {
    return const [
      FavoriteItemModel(
        id: 'fav_product_1',
        tab: FavoritesTab.products,
        titleAr: 'كروسان شوكولاتة',
        titleEn: 'Chocolate Croissant',
        subtitleAr: 'مخبوزات • 200 جرام',
        subtitleEn: 'Bakery • 200 g',
        accentTextAr: '180 ج.م',
        accentTextEn: '180 EGP',
      ),
      FavoriteItemModel(
        id: 'fav_store_1',
        tab: FavoritesTab.stores,
        titleAr: 'متجر بي إم',
        titleEn: 'BM Store',
        subtitleAr: '4.5 ★ • متجر',
        subtitleEn: '4.5 ★ • Store',
        accentTextAr: 'مفتوح الآن',
        accentTextEn: 'Open now',
      ),
    ];
  }
}
