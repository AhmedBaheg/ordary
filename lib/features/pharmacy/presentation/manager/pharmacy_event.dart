/// Base event for [PharmacyBloc].
sealed class PharmacyEvent {
  const PharmacyEvent();
}

final class LoadPharmacyOverview extends PharmacyEvent {
  const LoadPharmacyOverview();
}

final class UpdatePharmacySearch extends PharmacyEvent {
  const UpdatePharmacySearch(this.query);

  final String query;
}

final class TogglePharmacyOfferFavorite extends PharmacyEvent {
  const TogglePharmacyOfferFavorite(this.index);

  final int index;
}

final class TogglePharmacyFavorite extends PharmacyEvent {
  const TogglePharmacyFavorite(this.index);

  final int index;
}

final class ToggleMedicineFavorite extends PharmacyEvent {
  const ToggleMedicineFavorite(this.index);

  final int index;
}

final class SelectPharmacyFilter extends PharmacyEvent {
  const SelectPharmacyFilter(this.index);

  final int index;
}
