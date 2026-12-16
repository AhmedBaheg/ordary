import '../../../../../core/assets/app_assets.dart';
import '../../models/product_model.dart';

/// Mock local data source returning catalog products and item details.
abstract interface class MockProductsLocalDataSource {
  Future<List<ProductItemModel>> getProducts();
  Future<ProductDetailsModel> getProductDetails();
}

class MockProductsLocalDataSourceImpl implements MockProductsLocalDataSource {
  const MockProductsLocalDataSourceImpl();

  @override
  Future<List<ProductItemModel>> getProducts() async {
    return const [
      ProductItemModel(
        id: 'tide_auto',
        titleAr: 'تايد أوتوماتيك لافندر 2.5 كجم',
        titleEn: 'Tide Automatic Lavender 2.5 kg',
        subtitleAr: 'مسحوق غسيل أوتوماتيك',
        subtitleEn: 'Automatic laundry detergent',
        priceAmount: 180,
        imagePath: AppAssets.tideDetergent,
      ),
      ProductItemModel(
        id: 'washing_powder',
        titleAr: 'مسحوق غسيل للملابس',
        titleEn: 'Laundry Washing Powder',
        subtitleAr: 'عبوة 2.5 كجم',
        subtitleEn: '2.5 kg pack',
        priceAmount: 160,
        imagePath: AppAssets.tideDetergent,
      ),
      ProductItemModel(
        id: 'tide_machine',
        titleAr: 'تايد للغسالات الأوتوماتيك',
        titleEn: 'Tide for Automatic Machines',
        subtitleAr: 'رائحة لافندر',
        subtitleEn: 'Lavender scent',
        priceAmount: 195,
        imagePath: AppAssets.tideDetergent,
      ),
      ProductItemModel(
        id: 'concentrated',
        titleAr: 'منظف ملابس مركز',
        titleEn: 'Concentrated Laundry Detergent',
        subtitleAr: 'عبوة اقتصادية',
        subtitleEn: 'Economy pack',
        priceAmount: 145,
        imagePath: AppAssets.tideDetergent,
      ),
    ];
  }

  @override
  Future<ProductDetailsModel> getProductDetails() async {
    return const ProductDetailsModel(
      titleAr: 'ساندوتش برجر',
      titleEn: 'Burger Sandwich',
      categoryAr: 'مطعم',
      categoryEn: 'Restaurant',
      basePrice: 200,
      sizesAr: ['100 جم', '200 جم', '300 جم'],
      sizesEn: ['100 g', '200 g', '300 g'],
      addonsAr: ['كاتشب', 'مايونيز', 'جبن'],
      addonsEn: ['Ketchup', 'Mayo', 'Cheese'],
    );
  }
}
