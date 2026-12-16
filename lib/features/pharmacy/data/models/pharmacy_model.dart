import '../../domain/entities/pharmacy_entity.dart';

/// Data models mapping mock pharmacy records to domain entities.
class PharmacyModel extends PharmacyEntity {
  const PharmacyModel({
    required super.id,
    required super.nameAr,
    required super.nameEn,
    required super.rating,
    required super.isFavorite,
  });
}

class PharmacyOfferModel extends PharmacyOfferEntity {
  const PharmacyOfferModel({
    required super.id,
    required super.discountAr,
    required super.discountEn,
    required super.isFavorite,
  });
}

class PharmacyMedicineModel extends PharmacyMedicineEntity {
  const PharmacyMedicineModel({
    required super.id,
    required super.titleAr,
    required super.titleEn,
    required super.rating,
    required super.priceAmount,
    required super.isFavorite,
  });
}
