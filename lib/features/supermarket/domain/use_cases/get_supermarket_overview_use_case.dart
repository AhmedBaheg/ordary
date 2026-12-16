import '../../../../core/errors/result.dart';
import '../entities/supermarket_entity.dart';
import '../repo/supermarket_repo.dart';

/// Use case retrieving Supermarket offers, popular items, and Metro catalog.
class GetSupermarketOverviewUseCase {
  const GetSupermarketOverviewUseCase(this._repository);

  final SupermarketRepo _repository;

  Future<Result<SupermarketOverviewEntity>> call() =>
      _repository.getSupermarketOverview();
}
