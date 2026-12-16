// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Ordary';

  @override
  String get languageBrandTitle => 'KOTTY';

  @override
  String get chooseYourLanguage => 'Choose your language';

  @override
  String get chooseLanguageSubtitle =>
      'Choose the language you want to continue with';

  @override
  String get languageEnglishOption => '🇬🇧 English';

  @override
  String get languageArabicOption => '🇪🇬 عربي';

  @override
  String get next => 'Next';

  @override
  String get authLoginTitle => 'Sign In';

  @override
  String get authPhoneNumberLabel => 'Phone Number';

  @override
  String get authPhoneHint => '01XXXXXXXXX';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authRememberMe => 'Remember me';

  @override
  String get authForgotPasswordLink => 'Forgot password?';

  @override
  String get authLoginButton => 'Sign In';

  @override
  String get authOrDivider => 'Or';

  @override
  String get authGoogleSignIn => 'Continue with Google';

  @override
  String get authNoAccount => 'Don\'t have an account?';

  @override
  String get authCreateAccountAction => 'Create Account';

  @override
  String get authCreateAccountTitle => 'Create New Account';

  @override
  String get authCreateAccountSubtitle =>
      'Enter your details to create your account and start shopping';

  @override
  String get authFullNameLabel => 'Full Name';

  @override
  String get authFullNameHint => 'Enter your full name';

  @override
  String get authGovernorateLabel => 'Governorate *';

  @override
  String get authGovernorateHint => 'Governorate';

  @override
  String get authRegionLabel => 'Region *';

  @override
  String get authRegionHint => 'Region';

  @override
  String get authStrongPasswordHint => 'Enter a strong password';

  @override
  String get authConfirmPasswordLabel => 'Confirm Password';

  @override
  String get authCreateAccountSubmit => 'Create Account & Start';

  @override
  String get authPrevious => 'Back';

  @override
  String get authAlreadyHaveAccount => 'Already have an account? ';

  @override
  String get authPhoneVerificationTitle => 'Verify Phone Number';

  @override
  String authOtpSentToPhone(String phone) {
    return 'We sent a verification code to $phone';
  }

  @override
  String get authOtpSentGeneric =>
      'We sent a verification code to your phone number';

  @override
  String get authResendIn => 'Resend in :';

  @override
  String get authResendCode => 'Resend';

  @override
  String get authForgotPasswordTitle => 'Forgot Password';

  @override
  String get authForgotPasswordSubtitle => 'Please enter your phone number';

  @override
  String get authSendVerificationCode => 'Send Verification Code';

  @override
  String get authNewPasswordTitle => 'New Password';

  @override
  String get authNewPasswordLabel => 'New Password';

  @override
  String get authConfirmNewPasswordLabel => 'Confirm New Password';

  @override
  String get authConfirmButton => 'Confirm';

  @override
  String get authFullNameRequired => 'Please enter your name';

  @override
  String authFieldRequired(String field) {
    return '$field is required';
  }

  @override
  String get authPhoneRequired => 'Please enter your phone number';

  @override
  String get authPhoneInvalid => 'Please enter a valid phone number';

  @override
  String get authPasswordRequired => 'Please enter a password';

  @override
  String get authPasswordTooShort =>
      'Password must be at least 6 characters long';

  @override
  String get authPasswordsDoNotMatch => 'Passwords do not match';

  @override
  String get authOtpRequired => 'Required';

  @override
  String get authOtpDigitOnly => 'Enter a valid digit';

  @override
  String get authOtpIncomplete => 'Please enter the 4-digit verification code';

  @override
  String get onboardingDeliveryTitle => 'Fast Delivery';

  @override
  String get onboardingDeliverySubtitle =>
      'Your orders arrive as fast as possible';

  @override
  String get onboardingPaymentTitle => 'Pay Easily';

  @override
  String get onboardingPaymentSubtitle =>
      'Pay cash or online with complete ease';

  @override
  String get onboardingFoodTitle => 'Order Your Favorite Food';

  @override
  String get onboardingFoodSubtitle =>
      'Choose all the food you need from the nearest restaurants';

  @override
  String get skip => 'Skip';

  @override
  String get locationPermissionTitle => 'Allow Location';

  @override
  String get locationPermissionSubtitle =>
      'We need your location to show nearby places and set your delivery address accurately';

  @override
  String get locationCurrentTitle => 'Your Current Location';

  @override
  String get locationCurrentSubtitle => 'Helps us suggest the closest options';

  @override
  String get locationAllowButton => 'Allow Location Access';

  @override
  String get locationNotNow => 'Not now';

  @override
  String get locationSearchHint => 'Search for a location';

  @override
  String get locationSelectedLabel => 'Selected Location';

  @override
  String get locationDefaultCairo => 'Cairo, Egypt';

  @override
  String get locationPickButton => 'Select Location';

  @override
  String get locationServiceDisabled =>
      'Location services are disabled. Please enable GPS.';

  @override
  String get locationPermissionDenied => 'Location permission was denied.';

  @override
  String get locationLookupFailed =>
      'Could not load address details. Please try again.';

  @override
  String get homeYourLocation => 'Your location';

  @override
  String get homeDefaultAddress => 'Nasr City, Cairo';

  @override
  String get homeSearchHint => 'Search for a product or store';

  @override
  String get homeBannerTitle => 'KOTTY Offers';

  @override
  String get homeBannerHeadline => 'All Your Needs';

  @override
  String get homeBannerSubtitle => 'In one place with ease';

  @override
  String get homeShopNow => 'Shop Now';

  @override
  String get homeChooseCategory => 'Choose Category';

  @override
  String get homeCategoryRestaurants => 'Restaurants';

  @override
  String get homeCategoryPharmacy => 'Pharmacy';

  @override
  String get homeCategorySupermarket => 'Supermarket';

  @override
  String get homeCustomOrder => 'Custom Order';

  @override
  String get homeFeaturedStores => 'Featured Stores';

  @override
  String get homeViewAll => 'View All';

  @override
  String get homeStoreMetro => 'Metro Market';

  @override
  String get homeStoreCarrefour => 'Carrefour';

  @override
  String get homeStoreRating => '4.5';

  @override
  String get homeSpecialOffers => 'Special Offers';

  @override
  String get homeProductNesquik => 'Nesquik';

  @override
  String get homePriceNesquik => '65 EGP';

  @override
  String get homeProductDetergent => 'Laundry Detergent';

  @override
  String get homePriceDetergent => '120 EGP';

  @override
  String get homeProductPasta => 'Pasta';

  @override
  String get homePricePasta => '85 EGP';

  @override
  String get homeNavHome => 'Home';

  @override
  String get homeNavFavorites => 'Favorites';

  @override
  String get homeNavCart => 'Cart';

  @override
  String get homeNavOrders => 'Orders';

  @override
  String get homeNavMenu => 'Menu';

  @override
  String get homePlaceholderSubtitle => 'This section will be available soon';

  @override
  String get productsTitle => 'Products';

  @override
  String get productsSearchHint => 'Search in products';

  @override
  String get productsFilterAll => 'All';

  @override
  String get productsFilterBread => 'Bread';

  @override
  String get productsFilterFlour => 'Flour';

  @override
  String get productsTideAutoTitle => 'Tide Automatic Lavender 2.5 kg';

  @override
  String get productsTideAutoSubtitle => 'Automatic laundry detergent';

  @override
  String get productsTideAutoPrice => '180 EGP';

  @override
  String get productsWashingPowderTitle => 'Laundry Washing Powder';

  @override
  String get productsWashingPowderSubtitle => '2.5 kg pack';

  @override
  String get productsWashingPowderPrice => '160 EGP';

  @override
  String get productsTideMachineTitle => 'Tide for Automatic Machines';

  @override
  String get productsTideMachineSubtitle => 'Lavender scent';

  @override
  String get productsTideMachinePrice => '195 EGP';

  @override
  String get productsConcentratedTitle => 'Concentrated Laundry Detergent';

  @override
  String get productsConcentratedSubtitle => 'Economy pack';

  @override
  String get productsConcentratedPrice => '145 EGP';

  @override
  String get productsEmptyResult => 'No matching products found';

  @override
  String get productsAddLabel => 'Add product';

  @override
  String get restaurantsSearchHint => 'Search for a restaurant or meal';

  @override
  String get restaurantsAdBanner => 'Ad Banner';

  @override
  String get restaurantsFeaturedTitle => 'Featured Restaurants';

  @override
  String get restaurantsImagePlaceholder => 'Restaurant Image';

  @override
  String get restaurantsKottyKitchen => 'KOTTY Kitchen';

  @override
  String get restaurantsAlBaraka => 'Al Baraka Restaurant';

  @override
  String get restaurantsSpecialOffersTitle => 'Special Offers';

  @override
  String get restaurantsOfferTitle => '30% Off on Meals';

  @override
  String get restaurantsOfferSubtitle => 'Order now and enjoy the offer';

  @override
  String get restaurantsOfferImagePlaceholder => 'Offer Image';

  @override
  String get restaurantsSectionTitle => 'Restaurants';

  @override
  String get restaurantsShortImagePlaceholder => 'Image';

  @override
  String get restaurantsMcDonalds => 'McDonald\'s';

  @override
  String get restaurantsBazooka => 'Bazooka';

  @override
  String get restaurantsDeliveryTimeMcd => '30 - 45 mins';

  @override
  String get restaurantsDeliveryTimeBazooka => '25 - 40 mins';

  @override
  String get restaurantsEmptyResult => 'No matching restaurants found';

  @override
  String get restaurantsDashboardLabel => 'Back to home categories';

  @override
  String get restaurantDetailsCategory => 'Restaurant • Fast Food';

  @override
  String get restaurantDetailsReviewsLabel => 'Reviews';

  @override
  String get restaurantDetailsLocationLabel => 'Location';

  @override
  String get restaurantDetailsLocationValue => 'Nasr City';

  @override
  String get restaurantDetailsDeliveryLabel => 'Delivery Time';

  @override
  String get restaurantDetailsAllProducts => 'All Products';

  @override
  String get restaurantFilterBurgers => 'Burgers';

  @override
  String get restaurantFilterMeals => 'Meals';

  @override
  String get restaurantFilterDrinks => 'Drinks';

  @override
  String get restaurantMealBigMac => 'Big Mac';

  @override
  String get restaurantMealMcChicken => 'McChicken';

  @override
  String get restaurantMealHappyMeal => 'Happy Meal';

  @override
  String get restaurantMealPrice180 => '180 EGP';

  @override
  String get restaurantMealPrice165 => '165 EGP';

  @override
  String get restaurantMealPrice150 => '150 EGP';

  @override
  String get productDetailsTitle => 'Item Details';

  @override
  String get productDetailsBurgerTitle => 'Burger Sandwich';

  @override
  String get productDetailsCategory => 'Restaurant';

  @override
  String get productDetailsBasePrice => '200 EGP';

  @override
  String get productDetailsBasicBadge => 'Basic';

  @override
  String get productDetailsSizesTitle => 'Sizes';

  @override
  String get productDetailsSize100 => '100 g';

  @override
  String get productDetailsSize200 => '200 g';

  @override
  String get productDetailsSize300 => '300 g';

  @override
  String get productDetailsAddonsTitle => 'Add-ons';

  @override
  String get productDetailsAddonKetchup => 'Ketchup';

  @override
  String get productDetailsAddonMayo => 'Mayonnaise';

  @override
  String get productDetailsAddonCheese => 'Cheese';

  @override
  String get productDetailsTotalPriceLabel => 'Total Price';

  @override
  String get productDetailsCurrency => 'EGP';

  @override
  String get productDetailsAddToCart => 'Add to Cart';

  @override
  String get productDetailsFavoriteLabel => 'Toggle favorite';

  @override
  String get pharmacySearchHint => 'Search for a medicine or pharmacy';

  @override
  String get pharmacyDiscount15 => '15% Off';

  @override
  String get pharmacyDiscount20 => '20% Off';

  @override
  String get pharmacySectionTitle => 'Pharmacies';

  @override
  String get pharmacyLogoPlaceholder => 'Logo';

  @override
  String get pharmacyElEzaby => 'El Ezaby Pharmacy';

  @override
  String get pharmacy19011 => '19011 Pharmacy';

  @override
  String get pharmacyEmptyResult => 'No matching pharmacies found';

  @override
  String get pharmacyCoverPlaceholder => 'Pharmacy cover photo';

  @override
  String get pharmacyBadgeWord => 'PHARMACY';

  @override
  String get pharmacyDetailsName => 'Pharmacy';

  @override
  String get pharmacyDetailsSubtitle => 'Pharmacy & health products';

  @override
  String get pharmacyDeliveryTime => '30 - 60 mins';

  @override
  String get pharmacyContactUs => 'Contact Us';

  @override
  String get pharmacyUploadPrescription => 'Photo Prescription';

  @override
  String get pharmacyFilterPainkiller => 'Painkiller';

  @override
  String get pharmacyFilterVitamin => 'Vitamin';

  @override
  String get pharmacyFilterCare => 'Care';

  @override
  String get pharmacyMedicineImagePlaceholder => 'Medicine Image';

  @override
  String get pharmacyMedicineName => 'Medicine';

  @override
  String get pharmacyMedicinePrice => '500 EGP';

  @override
  String get pharmacyShareLabel => 'Share pharmacy';

  @override
  String get supermarketSearchHint =>
      'Search for any product in the supermarket';

  @override
  String get supermarketPromoTitle => 'Promo Banner Image';

  @override
  String get supermarketPromoSubtitle => 'PROMO BANNER IMAGE';

  @override
  String get supermarketShopByCategory => 'Shop by Category';

  @override
  String get supermarketDairy => 'Dairy';

  @override
  String get supermarketSnacks => 'Snacks';

  @override
  String get supermarketMarket => 'Market';

  @override
  String get supermarketProductPlaceholder => 'Product Image';

  @override
  String get supermarketProductPlaceholderEn => 'PRODUCT IMAGE';

  @override
  String get supermarketOfferProduct => 'Supermarket Product';

  @override
  String get supermarketMostPopular => 'Most Popular';

  @override
  String get supermarketPopularProduct => 'Popular Product';

  @override
  String get storeCoverWord => 'METRO';

  @override
  String get storeCoverPlaceholder => 'Store cover photo';

  @override
  String get storeNameMetro => 'Metro';

  @override
  String get storeSubtitleMetro => 'metro store';

  @override
  String get storeMinOrder => 'Minimum order';

  @override
  String get storeZeroPrice => '0 EGP';

  @override
  String get storeDeliveryTime => '30-60 min';

  @override
  String get storeFilterDetergents => 'Detergents';

  @override
  String get storeProductHarpic => 'Harpic Toilet Cleaner (Bottle)';

  @override
  String get storePrice138 => '138 EGP';

  @override
  String get storeProductClorox => 'Clorox Colors 4L (Bottle)';

  @override
  String get storePrice155 => '155 EGP';

  @override
  String storeItemsCount(int count) {
    return 'Items: $count';
  }

  @override
  String storeTotalAmount(int amount) {
    return 'Total: $amount EGP';
  }

  @override
  String get storeViewCart => 'View Cart';

  @override
  String get storeSearchLabel => 'Search store products';

  @override
  String get cartTitle => 'My Cart';

  @override
  String get cartItemCroissant => 'Chocolate Croissant';

  @override
  String get cartItemCroissantWeight => '200 g';

  @override
  String get cartItemShoes => 'Adidas Shoes';

  @override
  String get cartItemShoesSize => 'Size 40';

  @override
  String get cartAddMoreItems => 'Add more items';

  @override
  String get cartItemsPriceLabel => 'Items price';

  @override
  String get cartDeliveryLabel => 'Delivery';

  @override
  String get cartTotalLabel => 'Total';

  @override
  String get cartConfirmOrders => 'Confirm Orders';

  @override
  String get cartEmptyMessage => 'Your cart is empty';

  @override
  String get cartCloseLabel => 'Close';

  @override
  String get cartDescriptionLabel => 'Description';

  @override
  String get cartDescriptionBody =>
      'Product details and specifications appear clearly here\nwith all information needed before adding.';

  @override
  String get cartItemTotalLabel => 'Item Total';

  @override
  String get cartConfirmAction => 'Confirm';

  @override
  String get cartClearAll => 'Clear all';

  @override
  String get checkoutStoreName => 'Kotty Store';

  @override
  String get checkoutItemFries => 'Spicy Fries Sandwich';

  @override
  String get checkoutAddMoreProducts => 'Add more products';

  @override
  String get checkoutOrderSummary => 'Order Summary';

  @override
  String get checkoutProductPriceLabel => 'Product price';

  @override
  String get checkoutDiscountLabel => 'Discount';

  @override
  String get checkoutAddonsLabel => 'Add-ons';

  @override
  String get checkoutContinueToPayment => 'Continue to Payment';

  @override
  String get checkoutImageWord => 'Image';

  @override
  String get paymentTitle => 'Payment';

  @override
  String get paymentDeliveryType => 'Delivery Type';

  @override
  String get paymentHomeDelivery => 'Home Delivery';

  @override
  String get paymentStorePickup => 'Store Pickup';

  @override
  String get paymentFree => 'Free';

  @override
  String get paymentAddressLabel => 'Address';

  @override
  String get paymentStreetHint => 'Street number';

  @override
  String get paymentBuildingHint => 'Building';

  @override
  String get paymentApartmentHint => 'Apartment';

  @override
  String get paymentCouponTitle => 'Discount Coupon';

  @override
  String get paymentCouponHint => 'Enter coupon code';

  @override
  String get paymentApply => 'Apply';

  @override
  String get paymentMethodTitle => 'Payment Method';

  @override
  String get paymentCash => 'Cash';

  @override
  String get paymentCardWallet => 'Visa or Wallet';

  @override
  String get paymentVatLabel => 'Value Added Tax';

  @override
  String get paymentDeliveryFeeLabel => 'Delivery Fee';

  @override
  String get paymentServiceFeeLabel => 'Service Fee';

  @override
  String get paymentTotalAmountLabel => 'Total Amount';

  @override
  String get paymentConfirmNow => 'Confirm Order';

  @override
  String get paymentScheduleOrder => 'Schedule Order';

  @override
  String get paymentOrderConfirmed => 'Your order has been confirmed';

  @override
  String get paymentOrderScheduled => 'Your order has been scheduled';

  @override
  String get paymentCouponApplied => 'Coupon applied';

  @override
  String get customOrderTitle => 'Custom Order';

  @override
  String get customOrderSenderTab => 'Sender / Requester Info';

  @override
  String get customOrderReceiverTab => 'Recipient / Place Info';

  @override
  String get customOrderSenderNameLabel => 'Sender Name';

  @override
  String get customOrderSenderPhoneLabel => 'Sender Phone Number';

  @override
  String get customOrderPickupLocationTitle => 'Pickup Location';

  @override
  String get customOrderPickupLocationHint => 'Select order pickup location';

  @override
  String get customOrderNext => 'Next';

  @override
  String get customOrderSelectDestination => 'Select Destination';

  @override
  String get customOrderPersonOption => 'Person';

  @override
  String get customOrderStoreOption => 'Restaurant / Store';

  @override
  String get customOrderPersonInfoTitle => 'Person Info';

  @override
  String get customOrderPersonNameHint => 'Recipient Name';

  @override
  String get customOrderPhoneHint => 'Phone Number';

  @override
  String get customOrderPhoneCode => '+20';

  @override
  String get customOrderExactNeedsTitle => 'Write exactly what you need';

  @override
  String get customOrderExactNeedsHint =>
      'Example: Pick up the order and check item count...';

  @override
  String get customOrderPlaceInfoTitle => 'Place Info';

  @override
  String get customOrderPlaceNameHint => 'Restaurant or Store Name';

  @override
  String get customOrderPlaceLocationTitle => 'Place Location';

  @override
  String get customOrderPlaceLocationHint =>
      'Select restaurant or store location';

  @override
  String get customOrderWhatNeededTitle => 'What do you need?';

  @override
  String get customOrderWhatNeededHint =>
      'Example: Buy the specified item and ask for alternatives...';

  @override
  String get customOrderSaveAndContinue => 'Save & Continue';

  @override
  String get customOrderPickupRequired => 'Please select pickup location';

  @override
  String get customOrderPlaceLocationRequired => 'Please select place location';

  @override
  String get customOrderSubmitted => 'Your custom order has been saved';

  @override
  String get ordersTitle => 'My Orders';

  @override
  String get ordersTabCurrent => 'Current';

  @override
  String get ordersTabCompleted => 'Completed';

  @override
  String get ordersTabCancelled => 'Cancelled';

  @override
  String ordersNumberLabel(String number) {
    return 'Order #$number';
  }

  @override
  String get ordersStatusCurrentBadge => 'Ongoing';

  @override
  String get ordersStatusCompletedBadge => 'Completed';

  @override
  String get ordersStatusCancelledBadge => 'Cancelled';

  @override
  String get ordersViewDetails => 'View Details';

  @override
  String get ordersEmptyMessage => 'No orders in this section';

  @override
  String get ordersDetailsTitle => 'Order Details';

  @override
  String get ordersDetailsStatusLabel => 'Status';

  @override
  String get ordersDetailsDateLabel => 'Date';

  @override
  String get ordersDetailsTotalLabel => 'Total';

  @override
  String get ordersCloseAction => 'Close';

  @override
  String get ordersImageEnWord => 'IMAGE';

  @override
  String get emptyCartSubtitleLine1 =>
      'You haven\'t added any products to your cart yet';

  @override
  String get emptyCartSubtitleLine2 => 'Start shopping and add what you need';

  @override
  String get emptyCartStartShopping => 'Start Shopping';

  @override
  String get emptyCartHelperBanner => 'Products you add will appear here';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get favoritesTabProducts => 'Products';

  @override
  String get favoritesTabStores => 'Stores';

  @override
  String get favoritesLoginFirstTitle => 'Sign in first';

  @override
  String get favoritesLoginFirstSubtitle =>
      'Sign in to save your favorite products and stores\nand access them easily anytime';

  @override
  String get favoritesCreateNewAccount => 'Create new account';

  @override
  String get favoritesEmptyProducts => 'No favorite products yet';

  @override
  String get favoritesEmptyStores => 'No favorite stores yet';

  @override
  String get profileSectionGeneral => 'General';

  @override
  String get profileItemAccount => 'Profile';

  @override
  String get profileItemInterests => 'Interests';

  @override
  String get profileItemAddresses => 'Addresses';

  @override
  String get profileItemLanguage => 'Language';

  @override
  String get profileSectionPromo => 'Promotional Activity';

  @override
  String get profileItemCoupons => 'Discount Coupons';

  @override
  String get profileItemPoints => 'Instant Points';

  @override
  String profilePointsValue(int count) {
    return '$count Points';
  }

  @override
  String get profileItemWallet => 'Wallet';

  @override
  String profileWalletValue(int amount) {
    return '$amount EGP';
  }

  @override
  String get profileSectionPrograms => 'Programs';

  @override
  String get profileItemInvite => 'Invite & Earn';

  @override
  String get profileItemDeliveryJoin => 'Join Delivery Team';

  @override
  String get profileItemMerchantJoin => 'Join as Merchant';

  @override
  String get profileSectionSupport => 'Help & Support';

  @override
  String get profileItemLiveChat => 'Live Chat';

  @override
  String get profileItemAbout => 'About Us';

  @override
  String get profileItemTerms => 'Terms & Conditions';

  @override
  String get profileItemPrivacy => 'Privacy Policy';

  @override
  String get profileItemReturnPolicy => 'Return Policy';

  @override
  String get profileLogout => 'Log Out';

  @override
  String get profileDeleteAccount => 'Delete Account Permanently';

  @override
  String get profileDarkMode => 'Dark Mode';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profileChangePassword => 'Change Password';

  @override
  String get profileDeleteConfirmMessage =>
      'Are you sure you want to permanently delete your account?';

  @override
  String get profileCancel => 'Cancel';

  @override
  String get profileConfirmDelete => 'Confirm Delete';

  @override
  String get profileDeletedFeedback => 'Account deleted successfully';

  @override
  String get pointsConvertibleLabel => 'Convertible Points';

  @override
  String get pointsHistoryTitle => 'Points History';

  @override
  String pointsPlusEntry(int count) {
    return '+$count Points';
  }

  @override
  String get pointsCreditBadge => 'Credit';

  @override
  String get pointsConvertToWallet => 'Convert to Wallet Balance';

  @override
  String get pointsConvertedFeedback => 'Points converted to wallet balance';

  @override
  String get pointsEmptyConvertFeedback => 'No points available to convert';

  @override
  String get walletBalanceLabel => 'Wallet Balance';

  @override
  String get walletHistoryTitle => 'Wallet History';

  @override
  String get walletFilterButton => 'Filter';

  @override
  String get walletFilterAll => 'All';

  @override
  String get walletFilterCredits => 'Credits';

  @override
  String get walletFilterDebits => 'Debits';

  @override
  String get walletNoDataTitle => 'No Data';

  @override
  String get walletNoDataSubtitle => 'Wallet transactions will appear here';

  @override
  String get walletConvertedFromPointsTitle => 'Instant Points Conversion';

  @override
  String get couponsHeroTitle => 'Save more with KOTTY';

  @override
  String get couponsHeroSubtitle =>
      'Use available discount coupons\non your upcoming orders';

  @override
  String get couponsAvailableTitle => 'Available Coupons';

  @override
  String get couponsDiscountWord => 'OFF';

  @override
  String get couponsCurrencyOff => 'EGP OFF';

  @override
  String get couponsCopyCode => 'Copy Code';

  @override
  String couponsCopiedFeedback(String code) {
    return 'Copied code $code';
  }

  @override
  String get couponsHaveCodeTitle => 'Have a promo code?';

  @override
  String get couponsEnterCodeHint => 'Enter promo code';

  @override
  String get couponsInvalidCode => 'Please enter a valid promo code';

  @override
  String get languageSheetSubtitle => 'Select your language to continue';

  @override
  String get languageArabicLabel => 'عربي';

  @override
  String get languageEnglishLabel => 'English';

  @override
  String get languageUpdateAction => 'Update';

  @override
  String get referralEarnCaption => 'Earn money for every invite';

  @override
  String referralRateHeadline(int amount) {
    return '1 Invite = $amount EGP';
  }

  @override
  String get referralInviteHeadline => 'Invite your friends now';

  @override
  String get referralInviteSubtitle =>
      'Copy your code and share it with your friends';

  @override
  String get referralPersonalCodeLabel => 'Your personal code';

  @override
  String get referralCopyAction => 'Copy';

  @override
  String referralCopiedFeedback(String code) {
    return 'Copied referral code $code';
  }

  @override
  String referralShareMessage(String code) {
    return 'Use referral code $code on your first KOTTY order';
  }

  @override
  String get referralHowItWorksTitle => 'How it works?';

  @override
  String referralHowItWorksBody(int amount) {
    return 'Share your personal code with friends. When a friend completes their first order, you earn $amount EGP in your wallet.';
  }

  @override
  String get addressesEmptyTitle => 'No saved address';

  @override
  String get addressesEmptySubtitle =>
      'Add your address for a faster and easier delivery experience';

  @override
  String get addressesAddAction => 'Add Address';

  @override
  String get addressesSavedTitle => 'Saved Address';

  @override
  String get addressesChangeAction => 'Change Address';

  @override
  String get conversationsTitle => 'Conversations';

  @override
  String get conversationsSearchHint => 'Search...';

  @override
  String get conversationsPhotoLabel => 'Photo';

  @override
  String get conversationsEmptySearch => 'No matching conversations';

  @override
  String get conversationsChatWithKotty => 'Chat with KOTTY';

  @override
  String get conversationsSupportStarted => 'Started support chat with KOTTY';
}
