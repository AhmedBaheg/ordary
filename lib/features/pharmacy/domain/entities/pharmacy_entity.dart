/// Domain entities for Pharmacy overview offers, pharmacies, and medicines.
class PharmacyEntity {
  const PharmacyEntity({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.rating,
    required this.isFavorite,
  });

  final String id;
  final String nameAr;
  final String nameEn;
  final String rating;
  final bool isFavorite;

  String localizedName(String lang) => lang == 'ar' ? nameAr : nameEn;
}

class PharmacyOfferEntity {
  const PharmacyOfferEntity({
    required this.id,
    required this.discountAr,
    required this.discountEn,
    required this.isFavorite,
  });

  final String id;
  final String discountAr;
  final String discountEn;
  final bool isFavorite;

  String localizedDiscount(String lang) =>
      lang == 'ar' ? discountAr : discountEn;
}

class PharmacyMedicineEntity {
  const PharmacyMedicineEntity({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.rating,
    required this.priceAmount,
    required this.isFavorite,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final String rating;
  final int priceAmount;
  final bool isFavorite;

  String localizedTitle(String lang) => lang == 'ar' ? titleAr : titleEn;
}

class PharmacyOverviewEntity {
  const PharmacyOverviewEntity({
    required this.offers,
    required this.pharmacies,
    required this.medicines,
  });

  final List<PharmacyOfferEntity> offers;
  final List<PharmacyEntity> pharmacies;
  final List<PharmacyMedicineEntity> medicines;
}
