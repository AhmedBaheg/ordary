/// Base event for [HomeBloc].
sealed class HomeEvent {
  const HomeEvent();
}

final class LoadHomeOverview extends HomeEvent {
  const LoadHomeOverview();
}
