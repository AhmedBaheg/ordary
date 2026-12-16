import '../../../../core/errors/result.dart';
import '../entities/home_overview_entity.dart';

/// Repository contract for loading Home screen stores and special offers.
abstract interface class HomeRepo {
  Future<Result<HomeOverviewEntity>> getHomeOverview();
}
