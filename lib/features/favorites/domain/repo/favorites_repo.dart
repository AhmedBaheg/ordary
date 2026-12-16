import '../../../../core/errors/result.dart';
import '../entities/favorite_entity.dart';

/// Repository contract for loading user favorite products and stores.
abstract interface class FavoritesRepo {
  Future<Result<List<FavoriteItemEntity>>> getFavorites();
}
