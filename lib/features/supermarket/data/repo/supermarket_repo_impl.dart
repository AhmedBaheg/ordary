import '../../../../core/errors/result.dart';
import '../../domain/entities/supermarket_entity.dart';
import '../../domain/repo/supermarket_repo.dart';
import '../data_sources/local/mock_supermarket_local_data_source.dart';

/// Repository implementation loading mock Supermarket and Metro data locally.
class SupermarketRepoImpl implements SupermarketRepo {
  const SupermarketRepoImpl(this._localDataSource);

  final MockSupermarketLocalDataSource _localDataSource;

  @override
  Future<Result<SupermarketOverviewEntity>> getSupermarketOverview() async {
    return Success(
      SupermarketOverviewEntity(
        offers: await _localDataSource.getOffers(),
        popular: await _localDataSource.getPopular(),
        storeProducts: await _localDataSource.getStoreProducts(),
      ),
    );
  }
}
