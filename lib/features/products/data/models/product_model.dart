import '../../domain/entities/product_entity.dart';

/// Data models mapping mock local records to domain product entities.
class ProductItemModel extends ProductItemEntity {
  const ProductItemModel({
    required super.id,
    required super.titleAr,
    required super.titleEn,
    required super.subtitleAr,
    required super.subtitleEn,
    required super.priceAmount,
    required super.imagePath,
  });
}

class ProductDetailsModel extends ProductDetailsEntity {
  const ProductDetailsModel({
    required super.titleAr,
    required super.titleEn,
    required super.categoryAr,
    required super.categoryEn,
    required super.basePrice,
    required super.sizesAr,
    required super.sizesEn,
    required super.addonsAr,
    required super.addonsEn,
  });
}
