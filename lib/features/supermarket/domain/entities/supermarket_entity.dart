/// Domain entities for Supermarket overview and Metro store details.
class SupermarketProductEntity {
  const SupermarketProductEntity({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.priceAmount,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final int priceAmount;

  String localizedTitle(String lang) => lang == 'ar' ? titleAr : titleEn;
}

class StoreProductEntity {
  const StoreProductEntity({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.priceAmount,
    required this.isFavorite,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final int priceAmount;
  final bool isFavorite;

  String localizedTitle(String lang) => lang == 'ar' ? titleAr : titleEn;
}

class SupermarketOverviewEntity {
  const SupermarketOverviewEntity({
    required this.offers,
    required this.popular,
    required this.storeProducts,
  });

  final List<SupermarketProductEntity> offers;
  final List<SupermarketProductEntity> popular;
  final List<StoreProductEntity> storeProducts;
}
