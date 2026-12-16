/// Domain entities for featured restaurants, nearby restaurants, and meals.
class FeaturedRestaurantEntity {
  const FeaturedRestaurantEntity({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.rating,
  });

  final String id;
  final String nameAr;
  final String nameEn;
  final String rating;

  String localizedName(String lang) => lang == 'ar' ? nameAr : nameEn;
}

class RestaurantItemEntity {
  const RestaurantItemEntity({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.rating,
    required this.etaAr,
    required this.etaEn,
  });

  final String id;
  final String nameAr;
  final String nameEn;
  final String rating;
  final String etaAr;
  final String etaEn;

  String localizedName(String lang) => lang == 'ar' ? nameAr : nameEn;
  String localizedEta(String lang) => lang == 'ar' ? etaAr : etaEn;
}

class RestaurantMealEntity {
  const RestaurantMealEntity({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.rating,
    required this.priceAmount,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final String rating;
  final int priceAmount;

  String localizedTitle(String lang) => lang == 'ar' ? titleAr : titleEn;
}

class RestaurantsOverviewEntity {
  const RestaurantsOverviewEntity({
    required this.featured,
    required this.nearby,
    required this.meals,
  });

  final List<FeaturedRestaurantEntity> featured;
  final List<RestaurantItemEntity> nearby;
  final List<RestaurantMealEntity> meals;
}
