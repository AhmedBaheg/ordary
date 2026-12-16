import '../../../domain/entities/custom_order_entity.dart';
import '../../models/custom_order_model.dart';

/// Mock local data source supplying sender defaults & simulating order submit.
abstract interface class MockCustomOrderLocalDataSource {
  Future<CustomOrderDefaultsModel> getSenderDefaults();
  Future<void> submitCustomOrder(CustomOrderSubmissionEntity submission);
}

class MockCustomOrderLocalDataSourceImpl
    implements MockCustomOrderLocalDataSource {
  const MockCustomOrderLocalDataSourceImpl();

  @override
  Future<CustomOrderDefaultsModel> getSenderDefaults() async {
    return const CustomOrderDefaultsModel(
      senderNameAr: 'محمد احمد',
      senderNameEn: 'Mohamed Ahmed',
      senderPhone: '+20 10644555423',
    );
  }

  @override
  Future<void> submitCustomOrder(
    CustomOrderSubmissionEntity submission,
  ) async {}
}
