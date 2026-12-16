import '../../domain/entities/favorite_entity.dart';

/// Base event for [FavoritesBloc].
sealed class FavoritesEvent {
  const FavoritesEvent();
}

/// Loads saved favorite products and stores.
final class LoadFavorites extends FavoritesEvent {
  const LoadFavorites();
}

/// Switches active Favorites tab between Products and Stores.
final class SelectFavoritesTab extends FavoritesEvent {
  const SelectFavoritesTab(this.tab);

  final FavoritesTab tab;
}

/// Removes an item from the favorites list when unfavorited.
final class RemoveFavoriteItem extends FavoritesEvent {
  const RemoveFavoriteItem(this.id);

  final String id;
}

/// Optional override used to preview/test authenticated vs guest states.
final class SetFavoritesAuthOverride extends FavoritesEvent {
  const SetFavoritesAuthOverride(this.isAuthenticated);

  final bool? isAuthenticated;
}
