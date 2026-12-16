import '../../../../core/errors/result.dart';
import '../entities/favorite_entity.dart';
import '../repo/favorites_repo.dart';

/// Retrieves saved favorite products and stores.
class GetFavoritesUseCase {
  const GetFavoritesUseCase(this._repo);

  final FavoritesRepo _repo;

  Future<Result<List<FavoriteItemEntity>>> call() => _repo.getFavorites();
}
