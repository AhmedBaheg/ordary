import '../../domain/entities/pharmacy_entity.dart';

/// Immutable state for [PharmacyBloc].
final class PharmacyState {
  const PharmacyState({
    this.offers = const [],
    this.pharmacies = const [],
    this.medicines = const [],
    this.offerFavorites = const [],
    this.pharmacyFavorites = const [],
    this.medicineFavorites = const [],
    this.searchQuery = '',
    this.selectedFilterIndex = 0,
  });

  final List<PharmacyOfferEntity> offers;
  final List<PharmacyEntity> pharmacies;
  final List<PharmacyMedicineEntity> medicines;
  final List<bool> offerFavorites;
  final List<bool> pharmacyFavorites;
  final List<bool> medicineFavorites;
  final String searchQuery;
  final int selectedFilterIndex;

  List<({int index, PharmacyEntity item})> filteredPharmacies(String lang) {
    final query = searchQuery.trim().toLowerCase();
    final indexed = [
      for (var i = 0; i < pharmacies.length; i++)
        (index: i, item: pharmacies[i]),
    ];
    if (query.isEmpty) return indexed;
    return indexed
        .where(
          (entry) =>
              entry.item.localizedName(lang).toLowerCase().contains(query),
        )
        .toList();
  }

  PharmacyState copyWith({
    List<PharmacyOfferEntity>? offers,
    List<PharmacyEntity>? pharmacies,
    List<PharmacyMedicineEntity>? medicines,
    List<bool>? offerFavorites,
    List<bool>? pharmacyFavorites,
    List<bool>? medicineFavorites,
    String? searchQuery,
    int? selectedFilterIndex,
  }) {
    return PharmacyState(
      offers: offers ?? this.offers,
      pharmacies: pharmacies ?? this.pharmacies,
      medicines: medicines ?? this.medicines,
      offerFavorites: offerFavorites ?? this.offerFavorites,
      pharmacyFavorites: pharmacyFavorites ?? this.pharmacyFavorites,
      medicineFavorites: medicineFavorites ?? this.medicineFavorites,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedFilterIndex: selectedFilterIndex ?? this.selectedFilterIndex,
    );
  }
}
