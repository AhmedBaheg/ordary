import '../../../../core/errors/result.dart';
import '../entities/restaurant_entity.dart';
import '../repo/restaurants_repo.dart';

/// Use case retrieving featured restaurants, nearby list, and meals.
class GetRestaurantsOverviewUseCase {
  const GetRestaurantsOverviewUseCase(this._repository);

  final RestaurantsRepo _repository;

  Future<Result<RestaurantsOverviewEntity>> call() {
    return _repository.getRestaurantsOverview();
  }
}
