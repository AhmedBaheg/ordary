import '../../../../core/errors/result.dart';
import '../../domain/entities/home_overview_entity.dart';
import '../../domain/repo/home_repo.dart';
import '../data_sources/local/mock_home_local_data_source.dart';

/// Repository implementation fetching Home mock stores and offers locally.
class HomeRepoImpl implements HomeRepo {
  const HomeRepoImpl(this._localDataSource);

  final MockHomeLocalDataSource _localDataSource;

  @override
  Future<Result<HomeOverviewEntity>> getHomeOverview() async {
    final stores = await _localDataSource.getFeaturedStores();
    final offers = await _localDataSource.getSpecialOffers();
    return Success(HomeOverviewEntity(stores: stores, offers: offers));
  }
}
