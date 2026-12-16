import '../../domain/entities/favorite_entity.dart';

/// Data model mapping local/mock favorites records to [FavoriteItemEntity].
class FavoriteItemModel extends FavoriteItemEntity {
  const FavoriteItemModel({
    required super.id,
    required super.tab,
    required super.titleAr,
    required super.titleEn,
    required super.subtitleAr,
    required super.subtitleEn,
    required super.accentTextAr,
    required super.accentTextEn,
  });
}
