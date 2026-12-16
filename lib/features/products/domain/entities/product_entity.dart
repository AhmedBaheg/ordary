/// Domain entities for catalog products and detailed item options.
class ProductItemEntity {
  const ProductItemEntity({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.subtitleAr,
    required this.subtitleEn,
    required this.priceAmount,
    required this.imagePath,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final String subtitleAr;
  final String subtitleEn;
  final int priceAmount;
  final String imagePath;

  String localizedTitle(String lang) => lang == 'ar' ? titleAr : titleEn;
  String localizedSubtitle(String lang) =>
      lang == 'ar' ? subtitleAr : subtitleEn;
}

class ProductDetailsEntity {
  const ProductDetailsEntity({
    required this.titleAr,
    required this.titleEn,
    required this.categoryAr,
    required this.categoryEn,
    required this.basePrice,
    required this.sizesAr,
    required this.sizesEn,
    required this.addonsAr,
    required this.addonsEn,
  });

  final String titleAr;
  final String titleEn;
  final String categoryAr;
  final String categoryEn;
  final int basePrice;
  final List<String> sizesAr;
  final List<String> sizesEn;
  final List<String> addonsAr;
  final List<String> addonsEn;

  String localizedTitle(String lang) => lang == 'ar' ? titleAr : titleEn;
  String localizedCategory(String lang) =>
      lang == 'ar' ? categoryAr : categoryEn;
  List<String> localizedSizes(String lang) => lang == 'ar' ? sizesAr : sizesEn;
  List<String> localizedAddons(String lang) =>
      lang == 'ar' ? addonsAr : addonsEn;
}
