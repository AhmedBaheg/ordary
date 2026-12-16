/// Lifecycle category for user orders displayed on the Orders screen tabs.
enum OrderStatus { current, completed, cancelled }

/// Core domain entity representing a single customer order card.
class OrderEntity {
  const OrderEntity({
    required this.id,
    required this.orderNumber,
    required this.titleAr,
    required this.titleEn,
    required this.price,
    required this.status,
    required this.statusNoteAr,
    required this.statusNoteEn,
    required this.dateTimeAr,
    required this.dateTimeEn,
  });

  final String id;
  final String orderNumber;
  final String titleAr;
  final String titleEn;
  final int price;
  final OrderStatus status;
  final String statusNoteAr;
  final String statusNoteEn;
  final String dateTimeAr;
  final String dateTimeEn;

  String localizedTitle(String languageCode) =>
      languageCode == 'ar' ? titleAr : titleEn;

  String localizedStatusNote(String languageCode) =>
      languageCode == 'ar' ? statusNoteAr : statusNoteEn;

  String localizedDateTime(String languageCode) =>
      languageCode == 'ar' ? dateTimeAr : dateTimeEn;
}
