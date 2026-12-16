import '../../domain/entities/custom_order_entity.dart';

/// Data model mapping sender profile defaults for custom orders.
class CustomOrderDefaultsModel extends CustomOrderDefaultsEntity {
  const CustomOrderDefaultsModel({
    required super.senderNameAr,
    required super.senderNameEn,
    required super.senderPhone,
  });
}
