import '../../../../core/errors/result.dart';
import '../entities/custom_order_entity.dart';

/// Repository contract for loading custom order defaults and submitting requests.
abstract interface class CustomOrderRepo {
  Future<Result<CustomOrderDefaultsEntity>> getSenderDefaults();
  Future<Result<void>> submitCustomOrder(
    CustomOrderSubmissionEntity submission,
  );
}
