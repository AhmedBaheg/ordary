import '../../domain/entities/favorite_entity.dart';

/// Immutable state exposed by [FavoritesBloc].
class FavoritesState {
  const FavoritesState({
    this.items = const [],
    this.selectedTab = FavoritesTab.products,
    this.isLoaded = false,
    this.authOverride,
  });

  final List<FavoriteItemEntity> items;
  final FavoritesTab selectedTab;
  final bool isLoaded;
  final bool? authOverride;

  List<FavoriteItemEntity> get filteredItems =>
      items.where((item) => item.tab == selectedTab).toList();

  FavoritesState copyWith({
    List<FavoriteItemEntity>? items,
    FavoritesTab? selectedTab,
    bool? isLoaded,
    bool? authOverride,
    bool clearAuthOverride = false,
  }) {
    return FavoritesState(
      items: items ?? this.items,
      selectedTab: selectedTab ?? this.selectedTab,
      isLoaded: isLoaded ?? this.isLoaded,
      authOverride: clearAuthOverride
          ? null
          : (authOverride ?? this.authOverride),
    );
  }
}
