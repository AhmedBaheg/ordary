import '../../domain/entities/home_overview_entity.dart';

/// Data model mapping JSON/local maps to [HomeStoreEntity] and [HomeOfferEntity].
class HomeStoreModel extends HomeStoreEntity {
  const HomeStoreModel({
    required super.id,
    required super.nameAr,
    required super.nameEn,
    required super.categoryAr,
    required super.categoryEn,
    required super.rating,
    required super.logoPath,
  });
}

class HomeOfferModel extends HomeOfferEntity {
  const HomeOfferModel({
    required super.id,
    required super.titleAr,
    required super.titleEn,
    required super.priceAmount,
    required super.imagePath,
  });
}
