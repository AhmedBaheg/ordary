/// Category filter tabs on the Favorites screen.
enum FavoritesTab { products, stores }

/// Core domain entity representing a favorited product or store card.
class FavoriteItemEntity {
  const FavoriteItemEntity({
    required this.id,
    required this.tab,
    required this.titleAr,
    required this.titleEn,
    required this.subtitleAr,
    required this.subtitleEn,
    required this.accentTextAr,
    required this.accentTextEn,
  });

  final String id;
  final FavoritesTab tab;
  final String titleAr;
  final String titleEn;
  final String subtitleAr;
  final String subtitleEn;
  final String accentTextAr;
  final String accentTextEn;

  String localizedTitle(String languageCode) =>
      languageCode == 'ar' ? titleAr : titleEn;

  String localizedSubtitle(String languageCode) =>
      languageCode == 'ar' ? subtitleAr : subtitleEn;

  String localizedAccent(String languageCode) =>
      languageCode == 'ar' ? accentTextAr : accentTextEn;
}
