import '../../../../core/errors/result.dart';
import '../entities/pharmacy_entity.dart';

/// Repository contract for loading Pharmacy overview and medicines.
abstract interface class PharmacyRepo {
  Future<Result<PharmacyOverviewEntity>> getPharmacyOverview();
}
