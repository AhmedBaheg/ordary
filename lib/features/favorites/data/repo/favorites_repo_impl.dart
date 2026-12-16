import '../../../../core/errors/result.dart';
import '../../domain/entities/favorite_entity.dart';
import '../../domain/repo/favorites_repo.dart';
import '../data_sources/local/mock_favorites_local_data_source.dart';

/// Repository implementation backed by [MockFavoritesLocalDataSource].
class FavoritesRepoImpl implements FavoritesRepo {
  const FavoritesRepoImpl(this._localDataSource);

  final MockFavoritesLocalDataSource _localDataSource;

  @override
  Future<Result<List<FavoriteItemEntity>>> getFavorites() async {
    return Success(await _localDataSource.getFavorites());
  }
}
