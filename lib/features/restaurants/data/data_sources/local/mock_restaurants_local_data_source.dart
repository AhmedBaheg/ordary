import '../../models/restaurant_model.dart';

/// Mock local data source returning restaurants, featured spots, and meals.
abstract interface class MockRestaurantsLocalDataSource {
  Future<List<FeaturedRestaurantModel>> getFeaturedRestaurants();
  Future<List<RestaurantItemModel>> getNearbyRestaurants();
  Future<List<RestaurantMealModel>> getRestaurantMeals();
}

class MockRestaurantsLocalDataSourceImpl
    implements MockRestaurantsLocalDataSource {
  const MockRestaurantsLocalDataSourceImpl();

  @override
  Future<List<FeaturedRestaurantModel>> getFeaturedRestaurants() async {
    return const [
      FeaturedRestaurantModel(
        id: 'kotty_kitchen',
        nameAr: 'KOTTY Kitchen',
        nameEn: 'KOTTY Kitchen',
        rating: '4.6',
      ),
      FeaturedRestaurantModel(
        id: 'al_baraka',
        nameAr: 'مطعم البركة',
        nameEn: 'Al Baraka Restaurant',
        rating: '4.8',
      ),
    ];
  }

  @override
  Future<List<RestaurantItemModel>> getNearbyRestaurants() async {
    return const [
      RestaurantItemModel(
        id: 'mcdonalds',
        nameAr: 'ماكدونالدز',
        nameEn: "McDonald's",
        rating: '4.5',
        etaAr: '30 - 45 دقيقة',
        etaEn: '30 - 45 mins',
      ),
      RestaurantItemModel(
        id: 'bazooka',
        nameAr: 'بازوكا',
        nameEn: 'Bazooka',
        rating: '4.7',
        etaAr: '25 - 40 دقيقة',
        etaEn: '25 - 40 mins',
      ),
    ];
  }

  @override
  Future<List<RestaurantMealModel>> getRestaurantMeals() async {
    return const [
      RestaurantMealModel(
        id: 'big_mac',
        titleAr: 'بيج ماك',
        titleEn: 'Big Mac',
        rating: '4.7',
        priceAmount: 180,
      ),
      RestaurantMealModel(
        id: 'mc_chicken',
        titleAr: 'ماك تشيكن',
        titleEn: 'McChicken',
        rating: '4.7',
        priceAmount: 165,
      ),
      RestaurantMealModel(
        id: 'happy_meal',
        titleAr: 'هابي ميل',
        titleEn: 'Happy Meal',
        rating: '4.7',
        priceAmount: 150,
      ),
    ];
  }
}
