import '../../models/pharmacy_model.dart';

/// Mock local data source supplying Pharmacy offers, stores, and medicines.
abstract interface class MockPharmacyLocalDataSource {
  Future<List<PharmacyOfferModel>> getOffers();
  Future<List<PharmacyModel>> getPharmacies();
  Future<List<PharmacyMedicineModel>> getMedicines();
}

class MockPharmacyLocalDataSourceImpl implements MockPharmacyLocalDataSource {
  const MockPharmacyLocalDataSourceImpl();

  @override
  Future<List<PharmacyOfferModel>> getOffers() async {
    return const [
      PharmacyOfferModel(
        id: 'offer_15',
        discountAr: 'خصم 15%',
        discountEn: '15% Off',
        isFavorite: false,
      ),
      PharmacyOfferModel(
        id: 'offer_20',
        discountAr: 'خصم 20%',
        discountEn: '20% Off',
        isFavorite: false,
      ),
    ];
  }

  @override
  Future<List<PharmacyModel>> getPharmacies() async {
    return const [
      PharmacyModel(
        id: 'el_ezaby',
        nameAr: 'صيدلية العزبي',
        nameEn: 'El Ezaby Pharmacy',
        rating: '4.5',
        isFavorite: true,
      ),
      PharmacyModel(
        id: '19011',
        nameAr: 'صيدلية 19011',
        nameEn: '19011 Pharmacy',
        rating: '4.5',
        isFavorite: false,
      ),
    ];
  }

  @override
  Future<List<PharmacyMedicineModel>> getMedicines() async {
    return const [
      PharmacyMedicineModel(
        id: 'med_1',
        titleAr: 'دواء',
        titleEn: 'Medicine',
        rating: '4.5',
        priceAmount: 500,
        isFavorite: true,
      ),
      PharmacyMedicineModel(
        id: 'med_2',
        titleAr: 'دواء',
        titleEn: 'Medicine',
        rating: '4.5',
        priceAmount: 500,
        isFavorite: false,
      ),
    ];
  }
}
