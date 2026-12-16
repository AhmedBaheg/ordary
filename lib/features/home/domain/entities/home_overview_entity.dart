/// Domain entities for Home featured stores and special offers.
class HomeStoreEntity {
  const HomeStoreEntity({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.categoryAr,
    required this.categoryEn,
    required this.rating,
    required this.logoPath,
  });

  final String id;
  final String nameAr;
  final String nameEn;
  final String categoryAr;
  final String categoryEn;
  final String rating;
  final String logoPath;

  String localizedName(String languageCode) =>
      languageCode == 'ar' ? nameAr : nameEn;

  String localizedCategory(String languageCode) =>
      languageCode == 'ar' ? categoryAr : categoryEn;
}

class HomeOfferEntity {
  const HomeOfferEntity({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.priceAmount,
    required this.imagePath,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final int priceAmount;
  final String imagePath;

  String localizedTitle(String languageCode) =>
      languageCode == 'ar' ? titleAr : titleEn;
}

class HomeOverviewEntity {
  const HomeOverviewEntity({required this.stores, required this.offers});

  final List<HomeStoreEntity> stores;
  final List<HomeOfferEntity> offers;
}
