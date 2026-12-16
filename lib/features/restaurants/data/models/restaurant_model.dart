import '../../domain/entities/restaurant_entity.dart';

/// Data models mapping mock restaurant records to domain entities.
class FeaturedRestaurantModel extends FeaturedRestaurantEntity {
  const FeaturedRestaurantModel({
    required super.id,
    required super.nameAr,
    required super.nameEn,
    required super.rating,
  });
}

class RestaurantItemModel extends RestaurantItemEntity {
  const RestaurantItemModel({
    required super.id,
    required super.nameAr,
    required super.nameEn,
    required super.rating,
    required super.etaAr,
    required super.etaEn,
  });
}

class RestaurantMealModel extends RestaurantMealEntity {
  const RestaurantMealModel({
    required super.id,
    required super.titleAr,
    required super.titleEn,
    required super.rating,
    required super.priceAmount,
  });
}
