import '../../domain/entities/restaurant_entity.dart';

/// Immutable state for [RestaurantsBloc].
final class RestaurantsState {
  const RestaurantsState({
    this.featured = const [],
    this.nearby = const [],
    this.meals = const [],
    this.searchQuery = '',
    this.selectedFilterIndex = 0,
  });

  final List<FeaturedRestaurantEntity> featured;
  final List<RestaurantItemEntity> nearby;
  final List<RestaurantMealEntity> meals;
  final String searchQuery;
  final int selectedFilterIndex;

  List<RestaurantItemEntity> filteredNearby(String lang) {
    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) return nearby;
    return nearby
        .where((r) => r.localizedName(lang).toLowerCase().contains(query))
        .toList();
  }

  RestaurantsState copyWith({
    List<FeaturedRestaurantEntity>? featured,
    List<RestaurantItemEntity>? nearby,
    List<RestaurantMealEntity>? meals,
    String? searchQuery,
    int? selectedFilterIndex,
  }) {
    return RestaurantsState(
      featured: featured ?? this.featured,
      nearby: nearby ?? this.nearby,
      meals: meals ?? this.meals,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedFilterIndex: selectedFilterIndex ?? this.selectedFilterIndex,
    );
  }
}
