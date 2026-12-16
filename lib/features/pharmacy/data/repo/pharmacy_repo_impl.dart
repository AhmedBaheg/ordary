import '../../../../core/errors/result.dart';
import '../../domain/entities/pharmacy_entity.dart';
import '../../domain/repo/pharmacy_repo.dart';
import '../data_sources/local/mock_pharmacy_local_data_source.dart';

/// Repository implementation reading mock pharmacy records locally.
class PharmacyRepoImpl implements PharmacyRepo {
  const PharmacyRepoImpl(this._localDataSource);

  final MockPharmacyLocalDataSource _localDataSource;

  @override
  Future<Result<PharmacyOverviewEntity>> getPharmacyOverview() async {
    return Success(
      PharmacyOverviewEntity(
        offers: await _localDataSource.getOffers(),
        pharmacies: await _localDataSource.getPharmacies(),
        medicines: await _localDataSource.getMedicines(),
      ),
    );
  }
}
