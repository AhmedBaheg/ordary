/// Base event for [RestaurantsBloc].
sealed class RestaurantsEvent {
  const RestaurantsEvent();
}

final class LoadRestaurantsOverview extends RestaurantsEvent {
  const LoadRestaurantsOverview();
}

final class UpdateRestaurantsSearch extends RestaurantsEvent {
  const UpdateRestaurantsSearch(this.query);

  final String query;
}

final class SelectRestaurantsFilter extends RestaurantsEvent {
  const SelectRestaurantsFilter(this.index);

  final int index;
}
