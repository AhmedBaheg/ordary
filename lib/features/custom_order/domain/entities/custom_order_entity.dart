/// Navigation tabs in the Custom Order flow.
enum CustomOrderTab { sender, receiver }

/// Target destination types in the receiver tab.
enum CustomOrderDestinationType { person, store }

/// Prefilled sender defaults loaded from mock/local profile data.
class CustomOrderDefaultsEntity {
  const CustomOrderDefaultsEntity({
    required this.senderNameAr,
    required this.senderNameEn,
    required this.senderPhone,
  });

  final String senderNameAr;
  final String senderNameEn;
  final String senderPhone;

  String senderName(String languageCode) =>
      languageCode == 'ar' ? senderNameAr : senderNameEn;
}

/// Payload representing a completed custom delivery or errand order.
class CustomOrderSubmissionEntity {
  const CustomOrderSubmissionEntity({
    required this.senderName,
    required this.senderPhone,
    required this.pickupAddress,
    required this.destinationType,
    required this.receiverOrPlaceName,
    required this.details,
    this.receiverPhone,
    this.destinationAddress,
  });

  final String senderName;
  final String senderPhone;
  final String pickupAddress;
  final CustomOrderDestinationType destinationType;
  final String receiverOrPlaceName;
  final String details;
  final String? receiverPhone;
  final String? destinationAddress;
}
