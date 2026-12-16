// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'أورداري';

  @override
  String get languageBrandTitle => 'KOTTY';

  @override
  String get chooseYourLanguage => 'اختر لغتك';

  @override
  String get chooseLanguageSubtitle => 'اختر اللغة التي تود الاستمرار بها';

  @override
  String get languageEnglishOption => '🇬🇧 English';

  @override
  String get languageArabicOption => '🇪🇬 عربي';

  @override
  String get next => 'التالي';

  @override
  String get authLoginTitle => 'تسجيل الدخول';

  @override
  String get authPhoneNumberLabel => 'رقم الهاتف';

  @override
  String get authPhoneHint => '01XXXXXXXXX';

  @override
  String get authPasswordLabel => 'كلمة المرور';

  @override
  String get authRememberMe => 'تذكرني';

  @override
  String get authForgotPasswordLink => 'هل نسيت كلمة المرور؟';

  @override
  String get authLoginButton => 'تسجيل الدخول';

  @override
  String get authOrDivider => 'أو';

  @override
  String get authGoogleSignIn => 'سجل باستخدام جوجل';

  @override
  String get authNoAccount => 'ليس لديك حساب؟';

  @override
  String get authCreateAccountAction => 'إنشاء حساب';

  @override
  String get authCreateAccountTitle => 'إنشاء حساب جديد';

  @override
  String get authCreateAccountSubtitle =>
      'أدخل بياناتك لإنشاء حسابك والبدء في التسوق';

  @override
  String get authFullNameLabel => 'الاسم بالكامل';

  @override
  String get authFullNameHint => 'أدخل اسمك الكامل';

  @override
  String get authGovernorateLabel => 'المحافظة *';

  @override
  String get authGovernorateHint => 'المحافظة';

  @override
  String get authRegionLabel => 'المنطقة *';

  @override
  String get authRegionHint => 'المنطقة';

  @override
  String get authStrongPasswordHint => 'أدخل كلمة مرور قوية';

  @override
  String get authConfirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get authCreateAccountSubmit => 'إنشاء الحساب والبدء';

  @override
  String get authPrevious => 'السابق';

  @override
  String get authAlreadyHaveAccount => 'لديك حساب بالفعل؟ ';

  @override
  String get authPhoneVerificationTitle => 'تأكيد رقم الهاتف';

  @override
  String authOtpSentToPhone(String phone) {
    return 'لقد أرسلنا رمز تأكيد للرقم $phone';
  }

  @override
  String get authOtpSentGeneric => 'لقد أرسلنا رمز تأكيد إلى رقم هاتفك';

  @override
  String get authResendIn => 'Resend in :';

  @override
  String get authResendCode => 'إعادة إرسال';

  @override
  String get authForgotPasswordTitle => 'نسيت كلمة المرور';

  @override
  String get authForgotPasswordSubtitle => 'يرجى إدخال رقم الهاتف';

  @override
  String get authSendVerificationCode => 'إرسال رمز التحقق';

  @override
  String get authNewPasswordTitle => 'كلمة المرور الجديدة';

  @override
  String get authNewPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get authConfirmNewPasswordLabel => 'تأكيد كلمة المرور الجديدة';

  @override
  String get authConfirmButton => 'تأكيد';

  @override
  String get authFullNameRequired => 'يرجى إدخال الاسم بالكامل';

  @override
  String authFieldRequired(String field) {
    return 'يرجى إدخال $field';
  }

  @override
  String get authPhoneRequired => 'يرجى إدخال رقم الهاتف';

  @override
  String get authPhoneInvalid => 'يرجى إدخال رقم هاتف صحيح';

  @override
  String get authPasswordRequired => 'يرجى إدخال كلمة المرور';

  @override
  String get authPasswordTooShort => 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';

  @override
  String get authPasswordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get authOtpRequired => 'مطلوب';

  @override
  String get authOtpDigitOnly => 'أدخل رقماً صحيحاً';

  @override
  String get authOtpIncomplete => 'يرجى إدخال رمز التحقق المكون من 4 أرقام';

  @override
  String get onboardingDeliveryTitle => 'توصيل سريع';

  @override
  String get onboardingDeliverySubtitle => 'طلباتك توصل بأسرع وقت';

  @override
  String get onboardingPaymentTitle => 'ادفع بسهولة';

  @override
  String get onboardingPaymentSubtitle => 'ادفع كاش أو أونلاين بكل سهولة';

  @override
  String get onboardingFoodTitle => 'اطلب الأكلات اللي بتحبها';

  @override
  String get onboardingFoodSubtitle =>
      'اختار من أقرب المطاعم ليك كل الأكل اللي انت محتاجه';

  @override
  String get skip => 'تخطي';

  @override
  String get locationPermissionTitle => 'السماح بالموقع';

  @override
  String get locationPermissionSubtitle =>
      'نحتاج إلى موقعك لعرض الأماكن القريبة منك وتحديد عنوان التوصيل بشكل أدق';

  @override
  String get locationCurrentTitle => 'موقعك الحالي';

  @override
  String get locationCurrentSubtitle => 'يساعدنا في اقتراح أقرب الخيارات';

  @override
  String get locationAllowButton => 'السماح بالوصول للموقع';

  @override
  String get locationNotNow => 'ليس الآن';

  @override
  String get locationSearchHint => 'ابحث عن موقع';

  @override
  String get locationSelectedLabel => 'الموقع المحدد';

  @override
  String get locationDefaultCairo => 'القاهرة، مصر';

  @override
  String get locationPickButton => 'اختار الموقع';

  @override
  String get locationServiceDisabled =>
      'خدمات الموقع غير مفعّلة. يرجى تفعيل الـ GPS.';

  @override
  String get locationPermissionDenied => 'تم رفض إذن الوصول للموقع.';

  @override
  String get locationLookupFailed =>
      'تعذر جلب تفاصيل العنوان. يرجى المحاولة مرة أخرى.';

  @override
  String get homeYourLocation => 'موقعك';

  @override
  String get homeDefaultAddress => 'مدينة نصر، القاهرة';

  @override
  String get homeSearchHint => 'ابحث عن منتج أو متجر';

  @override
  String get homeBannerTitle => 'عروض KOTTY';

  @override
  String get homeBannerHeadline => 'كل احتياجاتك';

  @override
  String get homeBannerSubtitle => 'من مكان واحد وبسهولة';

  @override
  String get homeShopNow => 'تسوق الآن';

  @override
  String get homeChooseCategory => 'اختار القسم';

  @override
  String get homeCategoryRestaurants => 'المطاعم';

  @override
  String get homeCategoryPharmacy => 'الصيدلية';

  @override
  String get homeCategorySupermarket => 'سوبر ماركت';

  @override
  String get homeCustomOrder => 'طلب مخصوص';

  @override
  String get homeFeaturedStores => 'المتاجر المميزة';

  @override
  String get homeViewAll => 'عرض الكل';

  @override
  String get homeStoreMetro => 'مترو ماركت';

  @override
  String get homeStoreCarrefour => 'كارفور';

  @override
  String get homeStoreRating => '4.5';

  @override
  String get homeSpecialOffers => 'العروض الخاصة';

  @override
  String get homeProductNesquik => 'نسكويك';

  @override
  String get homePriceNesquik => '65 ج.م';

  @override
  String get homeProductDetergent => 'مسحوق غسيل';

  @override
  String get homePriceDetergent => '120 ج.م';

  @override
  String get homeProductPasta => 'مكرونة';

  @override
  String get homePricePasta => '85 ج.م';

  @override
  String get homeNavHome => 'الرئيسية';

  @override
  String get homeNavFavorites => 'المفضلة';

  @override
  String get homeNavCart => 'السلة';

  @override
  String get homeNavOrders => 'طلباتي';

  @override
  String get homeNavMenu => 'القائمة';

  @override
  String get homePlaceholderSubtitle => 'سيكون هذا القسم متاحاً قريباً';

  @override
  String get productsTitle => 'المنتجات';

  @override
  String get productsSearchHint => 'ابحث في المنتجات';

  @override
  String get productsFilterAll => 'الكل';

  @override
  String get productsFilterBread => 'الخبز';

  @override
  String get productsFilterFlour => 'الدقيق';

  @override
  String get productsTideAutoTitle => 'تايد أوتوماتيك لافندر 2.5 كجم';

  @override
  String get productsTideAutoSubtitle => 'مسحوق غسيل أوتوماتيك';

  @override
  String get productsTideAutoPrice => '180 ج.م';

  @override
  String get productsWashingPowderTitle => 'مسحوق غسيل للملابس';

  @override
  String get productsWashingPowderSubtitle => 'عبوة 2.5 كجم';

  @override
  String get productsWashingPowderPrice => '160 ج.م';

  @override
  String get productsTideMachineTitle => 'تايد للغسالات الأوتوماتيك';

  @override
  String get productsTideMachineSubtitle => 'رائحة لافندر';

  @override
  String get productsTideMachinePrice => '195 ج.م';

  @override
  String get productsConcentratedTitle => 'منظف ملابس مركز';

  @override
  String get productsConcentratedSubtitle => 'عبوة اقتصادية';

  @override
  String get productsConcentratedPrice => '145 ج.م';

  @override
  String get productsEmptyResult => 'لا توجد منتجات مطابقة';

  @override
  String get productsAddLabel => 'إضافة المنتج';

  @override
  String get restaurantsSearchHint => 'ابحث عن مطعم أو وجبة';

  @override
  String get restaurantsAdBanner => 'بانر إعلاني';

  @override
  String get restaurantsFeaturedTitle => 'المطاعم المميزة';

  @override
  String get restaurantsImagePlaceholder => 'صورة المطعم';

  @override
  String get restaurantsKottyKitchen => 'KOTTY Kitchen';

  @override
  String get restaurantsAlBaraka => 'مطعم البركة';

  @override
  String get restaurantsSpecialOffersTitle => 'العروض الخاصة';

  @override
  String get restaurantsOfferTitle => 'خصم 30% على الوجبات';

  @override
  String get restaurantsOfferSubtitle => 'اطلب الآن واستمتع بالعرض';

  @override
  String get restaurantsOfferImagePlaceholder => 'صورة العرض';

  @override
  String get restaurantsSectionTitle => 'المطاعم';

  @override
  String get restaurantsShortImagePlaceholder => 'صورة';

  @override
  String get restaurantsMcDonalds => 'ماكدونالدز';

  @override
  String get restaurantsBazooka => 'بازوكا';

  @override
  String get restaurantsDeliveryTimeMcd => '30 - 45 دقيقة';

  @override
  String get restaurantsDeliveryTimeBazooka => '25 - 40 دقيقة';

  @override
  String get restaurantsEmptyResult => 'لا توجد مطاعم مطابقة';

  @override
  String get restaurantsDashboardLabel => 'العودة للأقسام';

  @override
  String get restaurantDetailsCategory => 'مطعم • وجبات سريعة';

  @override
  String get restaurantDetailsReviewsLabel => 'التقييمات';

  @override
  String get restaurantDetailsLocationLabel => 'الموقع';

  @override
  String get restaurantDetailsLocationValue => 'مدينة نصر';

  @override
  String get restaurantDetailsDeliveryLabel => 'وقت التسليم';

  @override
  String get restaurantDetailsAllProducts => 'جميع المنتجات';

  @override
  String get restaurantFilterBurgers => 'برجر';

  @override
  String get restaurantFilterMeals => 'وجبات';

  @override
  String get restaurantFilterDrinks => 'مشروبات';

  @override
  String get restaurantMealBigMac => 'بيج ماك';

  @override
  String get restaurantMealMcChicken => 'ماك تشيكن';

  @override
  String get restaurantMealHappyMeal => 'هابي ميل';

  @override
  String get restaurantMealPrice180 => '180 ج.م';

  @override
  String get restaurantMealPrice165 => '165 ج.م';

  @override
  String get restaurantMealPrice150 => '150 ج.م';

  @override
  String get productDetailsTitle => 'تفاصيل العنصر';

  @override
  String get productDetailsBurgerTitle => 'ساندوتش برجر';

  @override
  String get productDetailsCategory => 'مطعم';

  @override
  String get productDetailsBasePrice => '200 ج.م';

  @override
  String get productDetailsBasicBadge => 'أساسي';

  @override
  String get productDetailsSizesTitle => 'الأحجام';

  @override
  String get productDetailsSize100 => '100 جم';

  @override
  String get productDetailsSize200 => '200 جم';

  @override
  String get productDetailsSize300 => '300 جم';

  @override
  String get productDetailsAddonsTitle => 'الإضافات';

  @override
  String get productDetailsAddonKetchup => 'كاتشب';

  @override
  String get productDetailsAddonMayo => 'مايونيز';

  @override
  String get productDetailsAddonCheese => 'جبن';

  @override
  String get productDetailsTotalPriceLabel => 'السعر الإجمالي';

  @override
  String get productDetailsCurrency => 'ج.م';

  @override
  String get productDetailsAddToCart => 'أضف إلى سلة التسوق';

  @override
  String get productDetailsFavoriteLabel => 'المفضلة';

  @override
  String get pharmacySearchHint => 'ابحث عن دواء أو صيدلية';

  @override
  String get pharmacyDiscount15 => 'خصم 15%';

  @override
  String get pharmacyDiscount20 => 'خصم 20%';

  @override
  String get pharmacySectionTitle => 'الصيدليات';

  @override
  String get pharmacyLogoPlaceholder => 'لوجو';

  @override
  String get pharmacyElEzaby => 'صيدلية العزبي';

  @override
  String get pharmacy19011 => 'صيدلية 19011';

  @override
  String get pharmacyEmptyResult => 'لا توجد صيدليات مطابقة';

  @override
  String get pharmacyCoverPlaceholder => 'صورة غلاف الصيدلية';

  @override
  String get pharmacyBadgeWord => 'PHARMACY';

  @override
  String get pharmacyDetailsName => 'صيدلية';

  @override
  String get pharmacyDetailsSubtitle => 'صيدلية ومنتجات صحية';

  @override
  String get pharmacyDeliveryTime => '30 - 60 دقيقة';

  @override
  String get pharmacyContactUs => 'تواصل معنا';

  @override
  String get pharmacyUploadPrescription => 'صور الروشتة';

  @override
  String get pharmacyFilterPainkiller => 'مسكن';

  @override
  String get pharmacyFilterVitamin => 'فيتامين';

  @override
  String get pharmacyFilterCare => 'عناية';

  @override
  String get pharmacyMedicineImagePlaceholder => 'صورة الدواء';

  @override
  String get pharmacyMedicineName => 'دواء';

  @override
  String get pharmacyMedicinePrice => '500 ج.م';

  @override
  String get pharmacyShareLabel => 'مشاركة';

  @override
  String get supermarketSearchHint => 'ابحث عن أي منتج في السوبر ماركت';

  @override
  String get supermarketPromoTitle => 'صورة بانر العروض';

  @override
  String get supermarketPromoSubtitle => 'PROMO BANNER IMAGE';

  @override
  String get supermarketShopByCategory => 'تسوق حسب القسم';

  @override
  String get supermarketDairy => 'منتجات الألبان';

  @override
  String get supermarketSnacks => 'التسالي';

  @override
  String get supermarketMarket => 'الماركت';

  @override
  String get supermarketProductPlaceholder => 'صورة المنتج';

  @override
  String get supermarketProductPlaceholderEn => 'PRODUCT IMAGE';

  @override
  String get supermarketOfferProduct => 'منتج سوبر ماركت';

  @override
  String get supermarketMostPopular => 'الأكثر طلباً';

  @override
  String get supermarketPopularProduct => 'منتج الأكثر طلباً';

  @override
  String get storeCoverWord => 'METRO';

  @override
  String get storeCoverPlaceholder => 'صورة غلاف المتجر';

  @override
  String get storeNameMetro => 'Metro';

  @override
  String get storeSubtitleMetro => 'metro store';

  @override
  String get storeMinOrder => 'الحد الأدنى للطلب';

  @override
  String get storeZeroPrice => '0 E£';

  @override
  String get storeDeliveryTime => '30-60 min';

  @override
  String get storeFilterDetergents => 'منظفات';

  @override
  String get storeProductHarpic => 'هاربيك منظف المراحيض (زجاجة)';

  @override
  String get storePrice138 => '138 E£';

  @override
  String get storeProductClorox => 'كلوركس ألوان 4 لتر (زجاجة)';

  @override
  String get storePrice155 => '155 E£';

  @override
  String storeItemsCount(int count) {
    return 'العناصر: $count';
  }

  @override
  String storeTotalAmount(int amount) {
    return 'الإجمالي: $amount E£';
  }

  @override
  String get storeViewCart => 'عرض السلة';

  @override
  String get storeSearchLabel => 'ابحث في منتجات المتجر';

  @override
  String get cartTitle => 'عربة التسوق الخاصة بي';

  @override
  String get cartItemCroissant => 'كروسان بالشوكولاتة';

  @override
  String get cartItemCroissantWeight => '200 جرام';

  @override
  String get cartItemShoes => 'حذاء أديداس';

  @override
  String get cartItemShoesSize => 'المقاس 40';

  @override
  String get cartAddMoreItems => 'أضف المزيد من العناصر';

  @override
  String get cartItemsPriceLabel => 'سعر السلع';

  @override
  String get cartDeliveryLabel => 'التوصيل';

  @override
  String get cartTotalLabel => 'المجموع';

  @override
  String get cartConfirmOrders => 'تأكيد الطلبات';

  @override
  String get cartEmptyMessage => 'سلة التسوق فارغة';

  @override
  String get cartCloseLabel => 'إغلاق';

  @override
  String get cartDescriptionLabel => 'الوصف';

  @override
  String get cartDescriptionBody =>
      'تفاصيل المنتج والمواصفات تظهر هنا بشكل واضح\nمع المعلومات التي يحتاجها العميل قبل الإضافة.';

  @override
  String get cartItemTotalLabel => 'المنتج الإجمالي';

  @override
  String get cartConfirmAction => 'تأكيد';

  @override
  String get cartClearAll => 'امسح الكل';

  @override
  String get checkoutStoreName => 'متجر كوتي';

  @override
  String get checkoutItemFries => 'ساندوتش بطاطس سبايسي';

  @override
  String get checkoutAddMoreProducts => 'أضف المزيد من المنتجات';

  @override
  String get checkoutOrderSummary => 'ملخص الطلب';

  @override
  String get checkoutProductPriceLabel => 'سعر المنتج';

  @override
  String get checkoutDiscountLabel => 'خصم';

  @override
  String get checkoutAddonsLabel => 'الإضافات';

  @override
  String get checkoutContinueToPayment => 'استمر للدفع';

  @override
  String get checkoutImageWord => 'صورة';

  @override
  String get paymentTitle => 'الدفع';

  @override
  String get paymentDeliveryType => 'نوع التوصيل';

  @override
  String get paymentHomeDelivery => 'توصيل للمنزل';

  @override
  String get paymentStorePickup => 'استلام من المطعم';

  @override
  String get paymentFree => 'مجانا';

  @override
  String get paymentAddressLabel => 'العنوان';

  @override
  String get paymentStreetHint => 'رقم الشارع';

  @override
  String get paymentBuildingHint => 'المنزل';

  @override
  String get paymentApartmentHint => 'رقم الشقة';

  @override
  String get paymentCouponTitle => 'كوبون خصم';

  @override
  String get paymentCouponHint => 'ادخل كوبون الخصم';

  @override
  String get paymentApply => 'تطبيق';

  @override
  String get paymentMethodTitle => 'طريقة الدفع';

  @override
  String get paymentCash => 'كاش';

  @override
  String get paymentCardWallet => 'فيزا أو محفظة';

  @override
  String get paymentVatLabel => 'ضريبة القيمة المضافة';

  @override
  String get paymentDeliveryFeeLabel => 'رسوم التوصيل';

  @override
  String get paymentServiceFeeLabel => 'رسوم الخدمة';

  @override
  String get paymentTotalAmountLabel => 'المبلغ الإجمالي';

  @override
  String get paymentConfirmNow => 'أكد الطلب الان';

  @override
  String get paymentScheduleOrder => 'جدولة الطلب';

  @override
  String get paymentOrderConfirmed => 'تم تأكيد طلبك بنجاح';

  @override
  String get paymentOrderScheduled => 'تمت جدولة طلبك بنجاح';

  @override
  String get paymentCouponApplied => 'تم تطبيق كوبون الخصم';

  @override
  String get customOrderTitle => 'اطلب';

  @override
  String get customOrderSenderTab => 'معلومات المرسل / اللي هيطلب';

  @override
  String get customOrderReceiverTab => 'معلومات المستلم / المكان';

  @override
  String get customOrderSenderNameLabel => 'اسم المرسل';

  @override
  String get customOrderSenderPhoneLabel => 'رقم هاتف المرسل';

  @override
  String get customOrderPickupLocationTitle => 'موقع الاستلام';

  @override
  String get customOrderPickupLocationHint => 'حدد مكان استلام الطلب';

  @override
  String get customOrderNext => 'التالي';

  @override
  String get customOrderSelectDestination => 'اختر الوجهة المقصودة';

  @override
  String get customOrderPersonOption => 'شخص';

  @override
  String get customOrderStoreOption => 'مطعم / متجر';

  @override
  String get customOrderPersonInfoTitle => 'معلومات الشخص';

  @override
  String get customOrderPersonNameHint => 'اسم الشخص المقصود';

  @override
  String get customOrderPhoneHint => 'رقم التليفون';

  @override
  String get customOrderPhoneCode => '+20';

  @override
  String get customOrderExactNeedsTitle => 'اكتب اللي محتاجه بالضبط';

  @override
  String get customOrderExactNeedsHint =>
      'مثال: استلم الأوردر وراجع عدد القطع...';

  @override
  String get customOrderPlaceInfoTitle => 'معلومات المكان';

  @override
  String get customOrderPlaceNameHint => 'اسم المطعم أو المتجر';

  @override
  String get customOrderPlaceLocationTitle => 'موقع المكان';

  @override
  String get customOrderPlaceLocationHint => 'حدد موقع المطعم أو المتجر';

  @override
  String get customOrderWhatNeededTitle => 'محتاج ايه؟';

  @override
  String get customOrderWhatNeededHint =>
      'مثال: اشتري المنتج المحدد واسأل عن البدائل...';

  @override
  String get customOrderSaveAndContinue => 'حفظ ومتابعة';

  @override
  String get customOrderPickupRequired => 'يرجى تحديد موقع الاستلام';

  @override
  String get customOrderPlaceLocationRequired => 'يرجى تحديد موقع المكان';

  @override
  String get customOrderSubmitted => 'تم حفظ طلبك المخصوص بنجاح';

  @override
  String get ordersTitle => 'طلباتي';

  @override
  String get ordersTabCurrent => 'جارية';

  @override
  String get ordersTabCompleted => 'مكتملة';

  @override
  String get ordersTabCancelled => 'ملغاة';

  @override
  String ordersNumberLabel(String number) {
    return 'رقم الطلب #$number';
  }

  @override
  String get ordersStatusCurrentBadge => 'جاري';

  @override
  String get ordersStatusCompletedBadge => 'مكتمل';

  @override
  String get ordersStatusCancelledBadge => 'ملغي';

  @override
  String get ordersViewDetails => 'عرض التفاصيل';

  @override
  String get ordersEmptyMessage => 'لا توجد طلبات في هذا القسم';

  @override
  String get ordersDetailsTitle => 'تفاصيل الطلب';

  @override
  String get ordersDetailsStatusLabel => 'الحالة';

  @override
  String get ordersDetailsDateLabel => 'التاريخ';

  @override
  String get ordersDetailsTotalLabel => 'الإجمالي';

  @override
  String get ordersCloseAction => 'إغلاق';

  @override
  String get ordersImageEnWord => 'IMAGE';

  @override
  String get emptyCartSubtitleLine1 => 'لم تضف أي منتجات إلى السلة حتى الآن';

  @override
  String get emptyCartSubtitleLine2 => 'ابدأ التسوق وأضف ما تحتاجه';

  @override
  String get emptyCartStartShopping => 'ابدأ التسوق';

  @override
  String get emptyCartHelperBanner => 'ستظهر المنتجات التي تضيفها هنا';

  @override
  String get favoritesTitle => 'المفضلة';

  @override
  String get favoritesTabProducts => 'المنتجات';

  @override
  String get favoritesTabStores => 'المتاجر';

  @override
  String get favoritesLoginFirstTitle => 'سجل دخولك أولاً';

  @override
  String get favoritesLoginFirstSubtitle =>
      'سجل الدخول لحفظ المنتجات والمتاجر المفضلة\nوالوصول إليها بسهولة في أي وقت';

  @override
  String get favoritesCreateNewAccount => 'إنشاء حساب جديد';

  @override
  String get favoritesEmptyProducts => 'لا توجد منتجات مفضلة حالياً';

  @override
  String get favoritesEmptyStores => 'لا توجد متاجر مفضلة حالياً';

  @override
  String get profileSectionGeneral => 'عام';

  @override
  String get profileItemAccount => 'الملف الشخصي';

  @override
  String get profileItemInterests => 'الاهتمامات';

  @override
  String get profileItemAddresses => 'العناوين';

  @override
  String get profileItemLanguage => 'اللغة';

  @override
  String get profileSectionPromo => 'النشاط الترويجي';

  @override
  String get profileItemCoupons => 'كوبونات الخصم';

  @override
  String get profileItemPoints => 'نقاط فورية';

  @override
  String profilePointsValue(int count) {
    return '$count نقاط';
  }

  @override
  String get profileItemWallet => 'المحفظة';

  @override
  String profileWalletValue(int amount) {
    return '$amount ج.م';
  }

  @override
  String get profileSectionPrograms => 'البرامج';

  @override
  String get profileItemInvite => 'الدعوة والربح';

  @override
  String get profileItemDeliveryJoin => 'انضم لفريق توصيل';

  @override
  String get profileItemMerchantJoin => 'انضم كتاجر';

  @override
  String get profileSectionSupport => 'المساعدة والدعم';

  @override
  String get profileItemLiveChat => 'دردشة مباشرة';

  @override
  String get profileItemAbout => 'معلومات عنا';

  @override
  String get profileItemTerms => 'الشروط والأحكام';

  @override
  String get profileItemPrivacy => 'سياسة الخصوصية';

  @override
  String get profileItemReturnPolicy => 'سياسة الاسترجاع';

  @override
  String get profileLogout => 'تسجيل الخروج';

  @override
  String get profileDeleteAccount => 'حذف الحساب نهائياً';

  @override
  String get profileDarkMode => 'الوضع الداكن';

  @override
  String get profileNotifications => 'الإشعارات';

  @override
  String get profileChangePassword => 'تغيير كلمة المرور';

  @override
  String get profileDeleteConfirmMessage =>
      'هل أنت متأكد من رغبتك في حذف الحساب نهائياً؟';

  @override
  String get profileCancel => 'إلغاء';

  @override
  String get profileConfirmDelete => 'تأكيد الحذف';

  @override
  String get profileDeletedFeedback => 'تم حذف الحساب بنجاح';

  @override
  String get pointsConvertibleLabel => 'النقاط القابلة للتحويل';

  @override
  String get pointsHistoryTitle => 'سجل النقاط';

  @override
  String pointsPlusEntry(int count) {
    return '+$count نقاط';
  }

  @override
  String get pointsCreditBadge => 'ائتمان';

  @override
  String get pointsConvertToWallet => 'تحويل إلى رصيد المحفظة';

  @override
  String get pointsConvertedFeedback => 'تم تحويل النقاط إلى المحفظة بنجاح';

  @override
  String get pointsEmptyConvertFeedback => 'لا توجد نقاط متاحة للتحويل';

  @override
  String get walletBalanceLabel => 'رصيد المحفظة';

  @override
  String get walletHistoryTitle => 'سجل المحفظة';

  @override
  String get walletFilterButton => 'تصفية';

  @override
  String get walletFilterAll => 'الكل';

  @override
  String get walletFilterCredits => 'إيداع';

  @override
  String get walletFilterDebits => 'خصم';

  @override
  String get walletNoDataTitle => 'لا توجد بيانات';

  @override
  String get walletNoDataSubtitle => 'ستظهر معاملات المحفظة هنا';

  @override
  String get walletConvertedFromPointsTitle => 'تحويل نقاط فورية';

  @override
  String get couponsHeroTitle => 'وفر أكثر مع KOTTY';

  @override
  String get couponsHeroSubtitle =>
      'استخدم كوبونات الخصم المتاحة\nعلى طلباتك القادمة';

  @override
  String get couponsAvailableTitle => 'الكوبونات المتاحة';

  @override
  String get couponsDiscountWord => 'خصم';

  @override
  String get couponsCurrencyOff => 'ج.م خصم';

  @override
  String get couponsCopyCode => 'نسخ الكود';

  @override
  String couponsCopiedFeedback(String code) {
    return 'تم نسخ الكود $code';
  }

  @override
  String get couponsHaveCodeTitle => 'لديك كود خصم؟';

  @override
  String get couponsEnterCodeHint => 'أدخل كود الخصم';

  @override
  String get couponsInvalidCode => 'يرجى إدخال كود خصم صحيح';

  @override
  String get languageSheetSubtitle => 'اختر لغتك للمتابعة';

  @override
  String get languageArabicLabel => 'عربي';

  @override
  String get languageEnglishLabel => 'English';

  @override
  String get languageUpdateAction => 'تحديث';

  @override
  String get referralEarnCaption => 'اكسب المال عن كل دعوة';

  @override
  String referralRateHeadline(int amount) {
    return 'دعوة واحدة = $amount ج.م';
  }

  @override
  String get referralInviteHeadline => 'قم بدعوة أصدقائك الآن';

  @override
  String get referralInviteSubtitle => 'انسخ الرمز الخاص بك وشاركه مع أصدقائك';

  @override
  String get referralPersonalCodeLabel => 'رمزك الشخصي';

  @override
  String get referralCopyAction => 'نسخ';

  @override
  String referralCopiedFeedback(String code) {
    return 'تم نسخ رمز الدعوة $code';
  }

  @override
  String referralShareMessage(String code) {
    return 'استخدم رمز الدعوة $code للحصول على خصم في طلبك الأول مع KOTTY';
  }

  @override
  String get referralHowItWorksTitle => 'كيف تعمل؟';

  @override
  String referralHowItWorksBody(int amount) {
    return 'شارك رمزك الشخصي مع أصدقائك، وعند إتمام أول طلب لكل صديق ستحصل على $amount ج.م في محفظتك.';
  }

  @override
  String get addressesEmptyTitle => 'لا يوجد عنوان محفوظ';

  @override
  String get addressesEmptySubtitle => 'أضف عنوانك لتجربة توصيل أسرع وأسهل';

  @override
  String get addressesAddAction => 'إضافة عنوان';

  @override
  String get addressesSavedTitle => 'العنوان المحفوظ';

  @override
  String get addressesChangeAction => 'تغيير العنوان';

  @override
  String get conversationsTitle => 'قائمة المحادثات';

  @override
  String get conversationsSearchHint => 'بحث...';

  @override
  String get conversationsPhotoLabel => 'صورة';

  @override
  String get conversationsEmptySearch => 'لا توجد محادثات مطابقة';

  @override
  String get conversationsChatWithKotty => 'الدردشة مع KOTTY';

  @override
  String get conversationsSupportStarted =>
      'تم بدء المحادثة مع خدمة عملاء KOTTY';
}
