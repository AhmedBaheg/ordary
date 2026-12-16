import '../../../../core/errors/result.dart';
import '../entities/restaurant_entity.dart';

/// Repository contract for restaurants listing and menu meals.
abstract interface class RestaurantsRepo {
  Future<Result<RestaurantsOverviewEntity>> getRestaurantsOverview();
}
