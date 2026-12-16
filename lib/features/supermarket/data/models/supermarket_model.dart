import '../../domain/entities/supermarket_entity.dart';

/// Data models mapping mock supermarket and Metro records to entities.
class SupermarketProductModel extends SupermarketProductEntity {
  const SupermarketProductModel({
    required super.id,
    required super.titleAr,
    required super.titleEn,
    required super.priceAmount,
  });
}

class StoreProductModel extends StoreProductEntity {
  const StoreProductModel({
    required super.id,
    required super.titleAr,
    required super.titleEn,
    required super.priceAmount,
    required super.isFavorite,
  });
}
