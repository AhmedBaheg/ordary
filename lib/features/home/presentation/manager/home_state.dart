import '../../domain/entities/home_overview_entity.dart';

/// Base state for [HomeBloc].
sealed class HomeState {
  const HomeState();
}

final class HomeInitial extends HomeState {
  const HomeInitial();
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeLoaded extends HomeState {
  const HomeLoaded({required this.overview});

  final HomeOverviewEntity overview;
}

final class HomeError extends HomeState {
  const HomeError({required this.message});

  final String message;
}
