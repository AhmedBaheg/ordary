import '../../../../core/errors/result.dart';
import '../../domain/entities/restaurant_entity.dart';
import '../../domain/repo/restaurants_repo.dart';
import '../data_sources/local/mock_restaurants_local_data_source.dart';

/// Repository implementation loading mock restaurant data locally.
class RestaurantsRepoImpl implements RestaurantsRepo {
  const RestaurantsRepoImpl(this._localDataSource);

  final MockRestaurantsLocalDataSource _localDataSource;

  @override
  Future<Result<RestaurantsOverviewEntity>> getRestaurantsOverview() async {
    final featured = await _localDataSource.getFeaturedRestaurants();
    final nearby = await _localDataSource.getNearbyRestaurants();
    final meals = await _localDataSource.getRestaurantMeals();
    return Success(
      RestaurantsOverviewEntity(
        featured: featured,
        nearby: nearby,
        meals: meals,
      ),
    );
  }
}
