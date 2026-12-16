import '../../../../core/errors/result.dart';
import '../entities/pharmacy_entity.dart';
import '../repo/pharmacy_repo.dart';

/// Use case returning pharmacy offers, pharmacy list, and medicines.
class GetPharmacyOverviewUseCase {
  const GetPharmacyOverviewUseCase(this._repository);

  final PharmacyRepo _repository;

  Future<Result<PharmacyOverviewEntity>> call() =>
      _repository.getPharmacyOverview();
}
