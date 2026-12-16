import '../../domain/entities/order_entity.dart';

/// Data model mapping local/mock order records to [OrderEntity].
class OrderModel extends OrderEntity {
  const OrderModel({
    required super.id,
    required super.orderNumber,
    required super.titleAr,
    required super.titleEn,
    required super.price,
    required super.status,
    required super.statusNoteAr,
    required super.statusNoteEn,
    required super.dateTimeAr,
    required super.dateTimeEn,
  });
}
