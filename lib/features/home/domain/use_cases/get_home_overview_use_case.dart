import '../../../../core/errors/result.dart';
import '../entities/home_overview_entity.dart';
import '../repo/home_repo.dart';

/// Use case returning the Home featured stores and special offers overview.
class GetHomeOverviewUseCase {
  const GetHomeOverviewUseCase(this._repository);

  final HomeRepo _repository;

  Future<Result<HomeOverviewEntity>> call() {
    return _repository.getHomeOverview();
  }
}
