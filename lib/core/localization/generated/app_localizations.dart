import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Ordary'**
  String get appName;

  /// No description provided for @languageBrandTitle.
  ///
  /// In en, this message translates to:
  /// **'KOTTY'**
  String get languageBrandTitle;

  /// No description provided for @chooseYourLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get chooseYourLanguage;

  /// No description provided for @chooseLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the language you want to continue with'**
  String get chooseLanguageSubtitle;

  /// No description provided for @languageEnglishOption.
  ///
  /// In en, this message translates to:
  /// **'🇬🇧 English'**
  String get languageEnglishOption;

  /// No description provided for @languageArabicOption.
  ///
  /// In en, this message translates to:
  /// **'🇪🇬 عربي'**
  String get languageArabicOption;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @authLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get authLoginTitle;

  /// No description provided for @authPhoneNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get authPhoneNumberLabel;

  /// No description provided for @authPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'01XXXXXXXXX'**
  String get authPhoneHint;

  /// No description provided for @authPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPasswordLabel;

  /// No description provided for @authRememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get authRememberMe;

  /// No description provided for @authForgotPasswordLink.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPasswordLink;

  /// No description provided for @authLoginButton.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get authLoginButton;

  /// No description provided for @authOrDivider.
  ///
  /// In en, this message translates to:
  /// **'Or'**
  String get authOrDivider;

  /// No description provided for @authGoogleSignIn.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authGoogleSignIn;

  /// No description provided for @authNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get authNoAccount;

  /// No description provided for @authCreateAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get authCreateAccountAction;

  /// No description provided for @authCreateAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Create New Account'**
  String get authCreateAccountTitle;

  /// No description provided for @authCreateAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your details to create your account and start shopping'**
  String get authCreateAccountSubtitle;

  /// No description provided for @authFullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get authFullNameLabel;

  /// No description provided for @authFullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get authFullNameHint;

  /// No description provided for @authGovernorateLabel.
  ///
  /// In en, this message translates to:
  /// **'Governorate *'**
  String get authGovernorateLabel;

  /// No description provided for @authGovernorateHint.
  ///
  /// In en, this message translates to:
  /// **'Governorate'**
  String get authGovernorateHint;

  /// No description provided for @authRegionLabel.
  ///
  /// In en, this message translates to:
  /// **'Region *'**
  String get authRegionLabel;

  /// No description provided for @authRegionHint.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get authRegionHint;

  /// No description provided for @authStrongPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a strong password'**
  String get authStrongPasswordHint;

  /// No description provided for @authConfirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get authConfirmPasswordLabel;

  /// No description provided for @authCreateAccountSubmit.
  ///
  /// In en, this message translates to:
  /// **'Create Account & Start'**
  String get authCreateAccountSubmit;

  /// No description provided for @authPrevious.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get authPrevious;

  /// No description provided for @authAlreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get authAlreadyHaveAccount;

  /// No description provided for @authPhoneVerificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify Phone Number'**
  String get authPhoneVerificationTitle;

  /// No description provided for @authOtpSentToPhone.
  ///
  /// In en, this message translates to:
  /// **'We sent a verification code to {phone}'**
  String authOtpSentToPhone(String phone);

  /// No description provided for @authOtpSentGeneric.
  ///
  /// In en, this message translates to:
  /// **'We sent a verification code to your phone number'**
  String get authOtpSentGeneric;

  /// No description provided for @authResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend in :'**
  String get authResendIn;

  /// No description provided for @authResendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get authResendCode;

  /// No description provided for @authForgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get authForgotPasswordTitle;

  /// No description provided for @authForgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get authForgotPasswordSubtitle;

  /// No description provided for @authSendVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Send Verification Code'**
  String get authSendVerificationCode;

  /// No description provided for @authNewPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get authNewPasswordTitle;

  /// No description provided for @authNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get authNewPasswordLabel;

  /// No description provided for @authConfirmNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get authConfirmNewPasswordLabel;

  /// No description provided for @authConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get authConfirmButton;

  /// No description provided for @authFullNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get authFullNameRequired;

  /// No description provided for @authFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'{field} is required'**
  String authFieldRequired(String field);

  /// No description provided for @authPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get authPhoneRequired;

  /// No description provided for @authPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number'**
  String get authPhoneInvalid;

  /// No description provided for @authPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a password'**
  String get authPasswordRequired;

  /// No description provided for @authPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters long'**
  String get authPasswordTooShort;

  /// No description provided for @authPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get authPasswordsDoNotMatch;

  /// No description provided for @authOtpRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get authOtpRequired;

  /// No description provided for @authOtpDigitOnly.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid digit'**
  String get authOtpDigitOnly;

  /// No description provided for @authOtpIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 4-digit verification code'**
  String get authOtpIncomplete;

  /// No description provided for @onboardingDeliveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Fast Delivery'**
  String get onboardingDeliveryTitle;

  /// No description provided for @onboardingDeliverySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your orders arrive as fast as possible'**
  String get onboardingDeliverySubtitle;

  /// No description provided for @onboardingPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Pay Easily'**
  String get onboardingPaymentTitle;

  /// No description provided for @onboardingPaymentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pay cash or online with complete ease'**
  String get onboardingPaymentSubtitle;

  /// No description provided for @onboardingFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Order Your Favorite Food'**
  String get onboardingFoodTitle;

  /// No description provided for @onboardingFoodSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose all the food you need from the nearest restaurants'**
  String get onboardingFoodSubtitle;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @locationPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow Location'**
  String get locationPermissionTitle;

  /// No description provided for @locationPermissionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We need your location to show nearby places and set your delivery address accurately'**
  String get locationPermissionSubtitle;

  /// No description provided for @locationCurrentTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Current Location'**
  String get locationCurrentTitle;

  /// No description provided for @locationCurrentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Helps us suggest the closest options'**
  String get locationCurrentSubtitle;

  /// No description provided for @locationAllowButton.
  ///
  /// In en, this message translates to:
  /// **'Allow Location Access'**
  String get locationAllowButton;

  /// No description provided for @locationNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get locationNotNow;

  /// No description provided for @locationSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a location'**
  String get locationSearchHint;

  /// No description provided for @locationSelectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Selected Location'**
  String get locationSelectedLabel;

  /// No description provided for @locationDefaultCairo.
  ///
  /// In en, this message translates to:
  /// **'Cairo, Egypt'**
  String get locationDefaultCairo;

  /// No description provided for @locationPickButton.
  ///
  /// In en, this message translates to:
  /// **'Select Location'**
  String get locationPickButton;

  /// No description provided for @locationServiceDisabled.
  ///
  /// In en, this message translates to:
  /// **'Location services are disabled. Please enable GPS.'**
  String get locationServiceDisabled;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission was denied.'**
  String get locationPermissionDenied;

  /// No description provided for @locationLookupFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load address details. Please try again.'**
  String get locationLookupFailed;

  /// No description provided for @homeYourLocation.
  ///
  /// In en, this message translates to:
  /// **'Your location'**
  String get homeYourLocation;

  /// No description provided for @homeDefaultAddress.
  ///
  /// In en, this message translates to:
  /// **'Nasr City, Cairo'**
  String get homeDefaultAddress;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a product or store'**
  String get homeSearchHint;

  /// No description provided for @homeBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'KOTTY Offers'**
  String get homeBannerTitle;

  /// No description provided for @homeBannerHeadline.
  ///
  /// In en, this message translates to:
  /// **'All Your Needs'**
  String get homeBannerHeadline;

  /// No description provided for @homeBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'In one place with ease'**
  String get homeBannerSubtitle;

  /// No description provided for @homeShopNow.
  ///
  /// In en, this message translates to:
  /// **'Shop Now'**
  String get homeShopNow;

  /// No description provided for @homeChooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose Category'**
  String get homeChooseCategory;

  /// No description provided for @homeCategoryRestaurants.
  ///
  /// In en, this message translates to:
  /// **'Restaurants'**
  String get homeCategoryRestaurants;

  /// No description provided for @homeCategoryPharmacy.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get homeCategoryPharmacy;

  /// No description provided for @homeCategorySupermarket.
  ///
  /// In en, this message translates to:
  /// **'Supermarket'**
  String get homeCategorySupermarket;

  /// No description provided for @homeCustomOrder.
  ///
  /// In en, this message translates to:
  /// **'Custom Order'**
  String get homeCustomOrder;

  /// No description provided for @homeFeaturedStores.
  ///
  /// In en, this message translates to:
  /// **'Featured Stores'**
  String get homeFeaturedStores;

  /// No description provided for @homeViewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get homeViewAll;

  /// No description provided for @homeStoreMetro.
  ///
  /// In en, this message translates to:
  /// **'Metro Market'**
  String get homeStoreMetro;

  /// No description provided for @homeStoreCarrefour.
  ///
  /// In en, this message translates to:
  /// **'Carrefour'**
  String get homeStoreCarrefour;

  /// No description provided for @homeStoreRating.
  ///
  /// In en, this message translates to:
  /// **'4.5'**
  String get homeStoreRating;

  /// No description provided for @homeSpecialOffers.
  ///
  /// In en, this message translates to:
  /// **'Special Offers'**
  String get homeSpecialOffers;

  /// No description provided for @homeProductNesquik.
  ///
  /// In en, this message translates to:
  /// **'Nesquik'**
  String get homeProductNesquik;

  /// No description provided for @homePriceNesquik.
  ///
  /// In en, this message translates to:
  /// **'65 EGP'**
  String get homePriceNesquik;

  /// No description provided for @homeProductDetergent.
  ///
  /// In en, this message translates to:
  /// **'Laundry Detergent'**
  String get homeProductDetergent;

  /// No description provided for @homePriceDetergent.
  ///
  /// In en, this message translates to:
  /// **'120 EGP'**
  String get homePriceDetergent;

  /// No description provided for @homeProductPasta.
  ///
  /// In en, this message translates to:
  /// **'Pasta'**
  String get homeProductPasta;

  /// No description provided for @homePricePasta.
  ///
  /// In en, this message translates to:
  /// **'85 EGP'**
  String get homePricePasta;

  /// No description provided for @homeNavHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeNavHome;

  /// No description provided for @homeNavFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get homeNavFavorites;

  /// No description provided for @homeNavCart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get homeNavCart;

  /// No description provided for @homeNavOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get homeNavOrders;

  /// No description provided for @homeNavMenu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get homeNavMenu;

  /// No description provided for @homePlaceholderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This section will be available soon'**
  String get homePlaceholderSubtitle;

  /// No description provided for @productsTitle.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get productsTitle;

  /// No description provided for @productsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search in products'**
  String get productsSearchHint;

  /// No description provided for @productsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get productsFilterAll;

  /// No description provided for @productsFilterBread.
  ///
  /// In en, this message translates to:
  /// **'Bread'**
  String get productsFilterBread;

  /// No description provided for @productsFilterFlour.
  ///
  /// In en, this message translates to:
  /// **'Flour'**
  String get productsFilterFlour;

  /// No description provided for @productsTideAutoTitle.
  ///
  /// In en, this message translates to:
  /// **'Tide Automatic Lavender 2.5 kg'**
  String get productsTideAutoTitle;

  /// No description provided for @productsTideAutoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatic laundry detergent'**
  String get productsTideAutoSubtitle;

  /// No description provided for @productsTideAutoPrice.
  ///
  /// In en, this message translates to:
  /// **'180 EGP'**
  String get productsTideAutoPrice;

  /// No description provided for @productsWashingPowderTitle.
  ///
  /// In en, this message translates to:
  /// **'Laundry Washing Powder'**
  String get productsWashingPowderTitle;

  /// No description provided for @productsWashingPowderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'2.5 kg pack'**
  String get productsWashingPowderSubtitle;

  /// No description provided for @productsWashingPowderPrice.
  ///
  /// In en, this message translates to:
  /// **'160 EGP'**
  String get productsWashingPowderPrice;

  /// No description provided for @productsTideMachineTitle.
  ///
  /// In en, this message translates to:
  /// **'Tide for Automatic Machines'**
  String get productsTideMachineTitle;

  /// No description provided for @productsTideMachineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Lavender scent'**
  String get productsTideMachineSubtitle;

  /// No description provided for @productsTideMachinePrice.
  ///
  /// In en, this message translates to:
  /// **'195 EGP'**
  String get productsTideMachinePrice;

  /// No description provided for @productsConcentratedTitle.
  ///
  /// In en, this message translates to:
  /// **'Concentrated Laundry Detergent'**
  String get productsConcentratedTitle;

  /// No description provided for @productsConcentratedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Economy pack'**
  String get productsConcentratedSubtitle;

  /// No description provided for @productsConcentratedPrice.
  ///
  /// In en, this message translates to:
  /// **'145 EGP'**
  String get productsConcentratedPrice;

  /// No description provided for @productsEmptyResult.
  ///
  /// In en, this message translates to:
  /// **'No matching products found'**
  String get productsEmptyResult;

  /// No description provided for @productsAddLabel.
  ///
  /// In en, this message translates to:
  /// **'Add product'**
  String get productsAddLabel;

  /// No description provided for @restaurantsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a restaurant or meal'**
  String get restaurantsSearchHint;

  /// No description provided for @restaurantsAdBanner.
  ///
  /// In en, this message translates to:
  /// **'Ad Banner'**
  String get restaurantsAdBanner;

  /// No description provided for @restaurantsFeaturedTitle.
  ///
  /// In en, this message translates to:
  /// **'Featured Restaurants'**
  String get restaurantsFeaturedTitle;

  /// No description provided for @restaurantsImagePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Restaurant Image'**
  String get restaurantsImagePlaceholder;

  /// No description provided for @restaurantsKottyKitchen.
  ///
  /// In en, this message translates to:
  /// **'KOTTY Kitchen'**
  String get restaurantsKottyKitchen;

  /// No description provided for @restaurantsAlBaraka.
  ///
  /// In en, this message translates to:
  /// **'Al Baraka Restaurant'**
  String get restaurantsAlBaraka;

  /// No description provided for @restaurantsSpecialOffersTitle.
  ///
  /// In en, this message translates to:
  /// **'Special Offers'**
  String get restaurantsSpecialOffersTitle;

  /// No description provided for @restaurantsOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'30% Off on Meals'**
  String get restaurantsOfferTitle;

  /// No description provided for @restaurantsOfferSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Order now and enjoy the offer'**
  String get restaurantsOfferSubtitle;

  /// No description provided for @restaurantsOfferImagePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Offer Image'**
  String get restaurantsOfferImagePlaceholder;

  /// No description provided for @restaurantsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Restaurants'**
  String get restaurantsSectionTitle;

  /// No description provided for @restaurantsShortImagePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get restaurantsShortImagePlaceholder;

  /// No description provided for @restaurantsMcDonalds.
  ///
  /// In en, this message translates to:
  /// **'McDonald\'s'**
  String get restaurantsMcDonalds;

  /// No description provided for @restaurantsBazooka.
  ///
  /// In en, this message translates to:
  /// **'Bazooka'**
  String get restaurantsBazooka;

  /// No description provided for @restaurantsDeliveryTimeMcd.
  ///
  /// In en, this message translates to:
  /// **'30 - 45 mins'**
  String get restaurantsDeliveryTimeMcd;

  /// No description provided for @restaurantsDeliveryTimeBazooka.
  ///
  /// In en, this message translates to:
  /// **'25 - 40 mins'**
  String get restaurantsDeliveryTimeBazooka;

  /// No description provided for @restaurantsEmptyResult.
  ///
  /// In en, this message translates to:
  /// **'No matching restaurants found'**
  String get restaurantsEmptyResult;

  /// No description provided for @restaurantsDashboardLabel.
  ///
  /// In en, this message translates to:
  /// **'Back to home categories'**
  String get restaurantsDashboardLabel;

  /// No description provided for @restaurantDetailsCategory.
  ///
  /// In en, this message translates to:
  /// **'Restaurant • Fast Food'**
  String get restaurantDetailsCategory;

  /// No description provided for @restaurantDetailsReviewsLabel.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get restaurantDetailsReviewsLabel;

  /// No description provided for @restaurantDetailsLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get restaurantDetailsLocationLabel;

  /// No description provided for @restaurantDetailsLocationValue.
  ///
  /// In en, this message translates to:
  /// **'Nasr City'**
  String get restaurantDetailsLocationValue;

  /// No description provided for @restaurantDetailsDeliveryLabel.
  ///
  /// In en, this message translates to:
  /// **'Delivery Time'**
  String get restaurantDetailsDeliveryLabel;

  /// No description provided for @restaurantDetailsAllProducts.
  ///
  /// In en, this message translates to:
  /// **'All Products'**
  String get restaurantDetailsAllProducts;

  /// No description provided for @restaurantFilterBurgers.
  ///
  /// In en, this message translates to:
  /// **'Burgers'**
  String get restaurantFilterBurgers;

  /// No description provided for @restaurantFilterMeals.
  ///
  /// In en, this message translates to:
  /// **'Meals'**
  String get restaurantFilterMeals;

  /// No description provided for @restaurantFilterDrinks.
  ///
  /// In en, this message translates to:
  /// **'Drinks'**
  String get restaurantFilterDrinks;

  /// No description provided for @restaurantMealBigMac.
  ///
  /// In en, this message translates to:
  /// **'Big Mac'**
  String get restaurantMealBigMac;

  /// No description provided for @restaurantMealMcChicken.
  ///
  /// In en, this message translates to:
  /// **'McChicken'**
  String get restaurantMealMcChicken;

  /// No description provided for @restaurantMealHappyMeal.
  ///
  /// In en, this message translates to:
  /// **'Happy Meal'**
  String get restaurantMealHappyMeal;

  /// No description provided for @restaurantMealPrice180.
  ///
  /// In en, this message translates to:
  /// **'180 EGP'**
  String get restaurantMealPrice180;

  /// No description provided for @restaurantMealPrice165.
  ///
  /// In en, this message translates to:
  /// **'165 EGP'**
  String get restaurantMealPrice165;

  /// No description provided for @restaurantMealPrice150.
  ///
  /// In en, this message translates to:
  /// **'150 EGP'**
  String get restaurantMealPrice150;

  /// No description provided for @productDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Item Details'**
  String get productDetailsTitle;

  /// No description provided for @productDetailsBurgerTitle.
  ///
  /// In en, this message translates to:
  /// **'Burger Sandwich'**
  String get productDetailsBurgerTitle;

  /// No description provided for @productDetailsCategory.
  ///
  /// In en, this message translates to:
  /// **'Restaurant'**
  String get productDetailsCategory;

  /// No description provided for @productDetailsBasePrice.
  ///
  /// In en, this message translates to:
  /// **'200 EGP'**
  String get productDetailsBasePrice;

  /// No description provided for @productDetailsBasicBadge.
  ///
  /// In en, this message translates to:
  /// **'Basic'**
  String get productDetailsBasicBadge;

  /// No description provided for @productDetailsSizesTitle.
  ///
  /// In en, this message translates to:
  /// **'Sizes'**
  String get productDetailsSizesTitle;

  /// No description provided for @productDetailsSize100.
  ///
  /// In en, this message translates to:
  /// **'100 g'**
  String get productDetailsSize100;

  /// No description provided for @productDetailsSize200.
  ///
  /// In en, this message translates to:
  /// **'200 g'**
  String get productDetailsSize200;

  /// No description provided for @productDetailsSize300.
  ///
  /// In en, this message translates to:
  /// **'300 g'**
  String get productDetailsSize300;

  /// No description provided for @productDetailsAddonsTitle.
  ///
  /// In en, this message translates to:
  /// **'Add-ons'**
  String get productDetailsAddonsTitle;

  /// No description provided for @productDetailsAddonKetchup.
  ///
  /// In en, this message translates to:
  /// **'Ketchup'**
  String get productDetailsAddonKetchup;

  /// No description provided for @productDetailsAddonMayo.
  ///
  /// In en, this message translates to:
  /// **'Mayonnaise'**
  String get productDetailsAddonMayo;

  /// No description provided for @productDetailsAddonCheese.
  ///
  /// In en, this message translates to:
  /// **'Cheese'**
  String get productDetailsAddonCheese;

  /// No description provided for @productDetailsTotalPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Price'**
  String get productDetailsTotalPriceLabel;

  /// No description provided for @productDetailsCurrency.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get productDetailsCurrency;

  /// No description provided for @productDetailsAddToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get productDetailsAddToCart;

  /// No description provided for @productDetailsFavoriteLabel.
  ///
  /// In en, this message translates to:
  /// **'Toggle favorite'**
  String get productDetailsFavoriteLabel;

  /// No description provided for @pharmacySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a medicine or pharmacy'**
  String get pharmacySearchHint;

  /// No description provided for @pharmacyDiscount15.
  ///
  /// In en, this message translates to:
  /// **'15% Off'**
  String get pharmacyDiscount15;

  /// No description provided for @pharmacyDiscount20.
  ///
  /// In en, this message translates to:
  /// **'20% Off'**
  String get pharmacyDiscount20;

  /// No description provided for @pharmacySectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Pharmacies'**
  String get pharmacySectionTitle;

  /// No description provided for @pharmacyLogoPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Logo'**
  String get pharmacyLogoPlaceholder;

  /// No description provided for @pharmacyElEzaby.
  ///
  /// In en, this message translates to:
  /// **'El Ezaby Pharmacy'**
  String get pharmacyElEzaby;

  /// No description provided for @pharmacy19011.
  ///
  /// In en, this message translates to:
  /// **'19011 Pharmacy'**
  String get pharmacy19011;

  /// No description provided for @pharmacyEmptyResult.
  ///
  /// In en, this message translates to:
  /// **'No matching pharmacies found'**
  String get pharmacyEmptyResult;

  /// No description provided for @pharmacyCoverPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy cover photo'**
  String get pharmacyCoverPlaceholder;

  /// No description provided for @pharmacyBadgeWord.
  ///
  /// In en, this message translates to:
  /// **'PHARMACY'**
  String get pharmacyBadgeWord;

  /// No description provided for @pharmacyDetailsName.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get pharmacyDetailsName;

  /// No description provided for @pharmacyDetailsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy & health products'**
  String get pharmacyDetailsSubtitle;

  /// No description provided for @pharmacyDeliveryTime.
  ///
  /// In en, this message translates to:
  /// **'30 - 60 mins'**
  String get pharmacyDeliveryTime;

  /// No description provided for @pharmacyContactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get pharmacyContactUs;

  /// No description provided for @pharmacyUploadPrescription.
  ///
  /// In en, this message translates to:
  /// **'Photo Prescription'**
  String get pharmacyUploadPrescription;

  /// No description provided for @pharmacyFilterPainkiller.
  ///
  /// In en, this message translates to:
  /// **'Painkiller'**
  String get pharmacyFilterPainkiller;

  /// No description provided for @pharmacyFilterVitamin.
  ///
  /// In en, this message translates to:
  /// **'Vitamin'**
  String get pharmacyFilterVitamin;

  /// No description provided for @pharmacyFilterCare.
  ///
  /// In en, this message translates to:
  /// **'Care'**
  String get pharmacyFilterCare;

  /// No description provided for @pharmacyMedicineImagePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Medicine Image'**
  String get pharmacyMedicineImagePlaceholder;

  /// No description provided for @pharmacyMedicineName.
  ///
  /// In en, this message translates to:
  /// **'Medicine'**
  String get pharmacyMedicineName;

  /// No description provided for @pharmacyMedicinePrice.
  ///
  /// In en, this message translates to:
  /// **'500 EGP'**
  String get pharmacyMedicinePrice;

  /// No description provided for @pharmacyShareLabel.
  ///
  /// In en, this message translates to:
  /// **'Share pharmacy'**
  String get pharmacyShareLabel;

  /// No description provided for @supermarketSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for any product in the supermarket'**
  String get supermarketSearchHint;

  /// No description provided for @supermarketPromoTitle.
  ///
  /// In en, this message translates to:
  /// **'Promo Banner Image'**
  String get supermarketPromoTitle;

  /// No description provided for @supermarketPromoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'PROMO BANNER IMAGE'**
  String get supermarketPromoSubtitle;

  /// No description provided for @supermarketShopByCategory.
  ///
  /// In en, this message translates to:
  /// **'Shop by Category'**
  String get supermarketShopByCategory;

  /// No description provided for @supermarketDairy.
  ///
  /// In en, this message translates to:
  /// **'Dairy'**
  String get supermarketDairy;

  /// No description provided for @supermarketSnacks.
  ///
  /// In en, this message translates to:
  /// **'Snacks'**
  String get supermarketSnacks;

  /// No description provided for @supermarketMarket.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get supermarketMarket;

  /// No description provided for @supermarketProductPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Product Image'**
  String get supermarketProductPlaceholder;

  /// No description provided for @supermarketProductPlaceholderEn.
  ///
  /// In en, this message translates to:
  /// **'PRODUCT IMAGE'**
  String get supermarketProductPlaceholderEn;

  /// No description provided for @supermarketOfferProduct.
  ///
  /// In en, this message translates to:
  /// **'Supermarket Product'**
  String get supermarketOfferProduct;

  /// No description provided for @supermarketMostPopular.
  ///
  /// In en, this message translates to:
  /// **'Most Popular'**
  String get supermarketMostPopular;

  /// No description provided for @supermarketPopularProduct.
  ///
  /// In en, this message translates to:
  /// **'Popular Product'**
  String get supermarketPopularProduct;

  /// No description provided for @storeCoverWord.
  ///
  /// In en, this message translates to:
  /// **'METRO'**
  String get storeCoverWord;

  /// No description provided for @storeCoverPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Store cover photo'**
  String get storeCoverPlaceholder;

  /// No description provided for @storeNameMetro.
  ///
  /// In en, this message translates to:
  /// **'Metro'**
  String get storeNameMetro;

  /// No description provided for @storeSubtitleMetro.
  ///
  /// In en, this message translates to:
  /// **'metro store'**
  String get storeSubtitleMetro;

  /// No description provided for @storeMinOrder.
  ///
  /// In en, this message translates to:
  /// **'Minimum order'**
  String get storeMinOrder;

  /// No description provided for @storeZeroPrice.
  ///
  /// In en, this message translates to:
  /// **'0 EGP'**
  String get storeZeroPrice;

  /// No description provided for @storeDeliveryTime.
  ///
  /// In en, this message translates to:
  /// **'30-60 min'**
  String get storeDeliveryTime;

  /// No description provided for @storeFilterDetergents.
  ///
  /// In en, this message translates to:
  /// **'Detergents'**
  String get storeFilterDetergents;

  /// No description provided for @storeProductHarpic.
  ///
  /// In en, this message translates to:
  /// **'Harpic Toilet Cleaner (Bottle)'**
  String get storeProductHarpic;

  /// No description provided for @storePrice138.
  ///
  /// In en, this message translates to:
  /// **'138 EGP'**
  String get storePrice138;

  /// No description provided for @storeProductClorox.
  ///
  /// In en, this message translates to:
  /// **'Clorox Colors 4L (Bottle)'**
  String get storeProductClorox;

  /// No description provided for @storePrice155.
  ///
  /// In en, this message translates to:
  /// **'155 EGP'**
  String get storePrice155;

  /// No description provided for @storeItemsCount.
  ///
  /// In en, this message translates to:
  /// **'Items: {count}'**
  String storeItemsCount(int count);

  /// No description provided for @storeTotalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total: {amount} EGP'**
  String storeTotalAmount(int amount);

  /// No description provided for @storeViewCart.
  ///
  /// In en, this message translates to:
  /// **'View Cart'**
  String get storeViewCart;

  /// No description provided for @storeSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search store products'**
  String get storeSearchLabel;

  /// No description provided for @cartTitle.
  ///
  /// In en, this message translates to:
  /// **'My Cart'**
  String get cartTitle;

  /// No description provided for @cartItemCroissant.
  ///
  /// In en, this message translates to:
  /// **'Chocolate Croissant'**
  String get cartItemCroissant;

  /// No description provided for @cartItemCroissantWeight.
  ///
  /// In en, this message translates to:
  /// **'200 g'**
  String get cartItemCroissantWeight;

  /// No description provided for @cartItemShoes.
  ///
  /// In en, this message translates to:
  /// **'Adidas Shoes'**
  String get cartItemShoes;

  /// No description provided for @cartItemShoesSize.
  ///
  /// In en, this message translates to:
  /// **'Size 40'**
  String get cartItemShoesSize;

  /// No description provided for @cartAddMoreItems.
  ///
  /// In en, this message translates to:
  /// **'Add more items'**
  String get cartAddMoreItems;

  /// No description provided for @cartItemsPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Items price'**
  String get cartItemsPriceLabel;

  /// No description provided for @cartDeliveryLabel.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get cartDeliveryLabel;

  /// No description provided for @cartTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get cartTotalLabel;

  /// No description provided for @cartConfirmOrders.
  ///
  /// In en, this message translates to:
  /// **'Confirm Orders'**
  String get cartConfirmOrders;

  /// No description provided for @cartEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get cartEmptyMessage;

  /// No description provided for @cartCloseLabel.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get cartCloseLabel;

  /// No description provided for @cartDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get cartDescriptionLabel;

  /// No description provided for @cartDescriptionBody.
  ///
  /// In en, this message translates to:
  /// **'Product details and specifications appear clearly here\nwith all information needed before adding.'**
  String get cartDescriptionBody;

  /// No description provided for @cartItemTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Item Total'**
  String get cartItemTotalLabel;

  /// No description provided for @cartConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get cartConfirmAction;

  /// No description provided for @cartClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get cartClearAll;

  /// No description provided for @checkoutStoreName.
  ///
  /// In en, this message translates to:
  /// **'Kotty Store'**
  String get checkoutStoreName;

  /// No description provided for @checkoutItemFries.
  ///
  /// In en, this message translates to:
  /// **'Spicy Fries Sandwich'**
  String get checkoutItemFries;

  /// No description provided for @checkoutAddMoreProducts.
  ///
  /// In en, this message translates to:
  /// **'Add more products'**
  String get checkoutAddMoreProducts;

  /// No description provided for @checkoutOrderSummary.
  ///
  /// In en, this message translates to:
  /// **'Order Summary'**
  String get checkoutOrderSummary;

  /// No description provided for @checkoutProductPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Product price'**
  String get checkoutProductPriceLabel;

  /// No description provided for @checkoutDiscountLabel.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get checkoutDiscountLabel;

  /// No description provided for @checkoutAddonsLabel.
  ///
  /// In en, this message translates to:
  /// **'Add-ons'**
  String get checkoutAddonsLabel;

  /// No description provided for @checkoutContinueToPayment.
  ///
  /// In en, this message translates to:
  /// **'Continue to Payment'**
  String get checkoutContinueToPayment;

  /// No description provided for @checkoutImageWord.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get checkoutImageWord;

  /// No description provided for @paymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get paymentTitle;

  /// No description provided for @paymentDeliveryType.
  ///
  /// In en, this message translates to:
  /// **'Delivery Type'**
  String get paymentDeliveryType;

  /// No description provided for @paymentHomeDelivery.
  ///
  /// In en, this message translates to:
  /// **'Home Delivery'**
  String get paymentHomeDelivery;

  /// No description provided for @paymentStorePickup.
  ///
  /// In en, this message translates to:
  /// **'Store Pickup'**
  String get paymentStorePickup;

  /// No description provided for @paymentFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get paymentFree;

  /// No description provided for @paymentAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get paymentAddressLabel;

  /// No description provided for @paymentStreetHint.
  ///
  /// In en, this message translates to:
  /// **'Street number'**
  String get paymentStreetHint;

  /// No description provided for @paymentBuildingHint.
  ///
  /// In en, this message translates to:
  /// **'Building'**
  String get paymentBuildingHint;

  /// No description provided for @paymentApartmentHint.
  ///
  /// In en, this message translates to:
  /// **'Apartment'**
  String get paymentApartmentHint;

  /// No description provided for @paymentCouponTitle.
  ///
  /// In en, this message translates to:
  /// **'Discount Coupon'**
  String get paymentCouponTitle;

  /// No description provided for @paymentCouponHint.
  ///
  /// In en, this message translates to:
  /// **'Enter coupon code'**
  String get paymentCouponHint;

  /// No description provided for @paymentApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get paymentApply;

  /// No description provided for @paymentMethodTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethodTitle;

  /// No description provided for @paymentCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get paymentCash;

  /// No description provided for @paymentCardWallet.
  ///
  /// In en, this message translates to:
  /// **'Visa or Wallet'**
  String get paymentCardWallet;

  /// No description provided for @paymentVatLabel.
  ///
  /// In en, this message translates to:
  /// **'Value Added Tax'**
  String get paymentVatLabel;

  /// No description provided for @paymentDeliveryFeeLabel.
  ///
  /// In en, this message translates to:
  /// **'Delivery Fee'**
  String get paymentDeliveryFeeLabel;

  /// No description provided for @paymentServiceFeeLabel.
  ///
  /// In en, this message translates to:
  /// **'Service Fee'**
  String get paymentServiceFeeLabel;

  /// No description provided for @paymentTotalAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get paymentTotalAmountLabel;

  /// No description provided for @paymentConfirmNow.
  ///
  /// In en, this message translates to:
  /// **'Confirm Order'**
  String get paymentConfirmNow;

  /// No description provided for @paymentScheduleOrder.
  ///
  /// In en, this message translates to:
  /// **'Schedule Order'**
  String get paymentScheduleOrder;

  /// No description provided for @paymentOrderConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Your order has been confirmed'**
  String get paymentOrderConfirmed;

  /// No description provided for @paymentOrderScheduled.
  ///
  /// In en, this message translates to:
  /// **'Your order has been scheduled'**
  String get paymentOrderScheduled;

  /// No description provided for @paymentCouponApplied.
  ///
  /// In en, this message translates to:
  /// **'Coupon applied'**
  String get paymentCouponApplied;

  /// No description provided for @customOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom Order'**
  String get customOrderTitle;

  /// No description provided for @customOrderSenderTab.
  ///
  /// In en, this message translates to:
  /// **'Sender / Requester Info'**
  String get customOrderSenderTab;

  /// No description provided for @customOrderReceiverTab.
  ///
  /// In en, this message translates to:
  /// **'Recipient / Place Info'**
  String get customOrderReceiverTab;

  /// No description provided for @customOrderSenderNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Sender Name'**
  String get customOrderSenderNameLabel;

  /// No description provided for @customOrderSenderPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Sender Phone Number'**
  String get customOrderSenderPhoneLabel;

  /// No description provided for @customOrderPickupLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Pickup Location'**
  String get customOrderPickupLocationTitle;

  /// No description provided for @customOrderPickupLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Select order pickup location'**
  String get customOrderPickupLocationHint;

  /// No description provided for @customOrderNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get customOrderNext;

  /// No description provided for @customOrderSelectDestination.
  ///
  /// In en, this message translates to:
  /// **'Select Destination'**
  String get customOrderSelectDestination;

  /// No description provided for @customOrderPersonOption.
  ///
  /// In en, this message translates to:
  /// **'Person'**
  String get customOrderPersonOption;

  /// No description provided for @customOrderStoreOption.
  ///
  /// In en, this message translates to:
  /// **'Restaurant / Store'**
  String get customOrderStoreOption;

  /// No description provided for @customOrderPersonInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Person Info'**
  String get customOrderPersonInfoTitle;

  /// No description provided for @customOrderPersonNameHint.
  ///
  /// In en, this message translates to:
  /// **'Recipient Name'**
  String get customOrderPersonNameHint;

  /// No description provided for @customOrderPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get customOrderPhoneHint;

  /// No description provided for @customOrderPhoneCode.
  ///
  /// In en, this message translates to:
  /// **'+20'**
  String get customOrderPhoneCode;

  /// No description provided for @customOrderExactNeedsTitle.
  ///
  /// In en, this message translates to:
  /// **'Write exactly what you need'**
  String get customOrderExactNeedsTitle;

  /// No description provided for @customOrderExactNeedsHint.
  ///
  /// In en, this message translates to:
  /// **'Example: Pick up the order and check item count...'**
  String get customOrderExactNeedsHint;

  /// No description provided for @customOrderPlaceInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Place Info'**
  String get customOrderPlaceInfoTitle;

  /// No description provided for @customOrderPlaceNameHint.
  ///
  /// In en, this message translates to:
  /// **'Restaurant or Store Name'**
  String get customOrderPlaceNameHint;

  /// No description provided for @customOrderPlaceLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Place Location'**
  String get customOrderPlaceLocationTitle;

  /// No description provided for @customOrderPlaceLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Select restaurant or store location'**
  String get customOrderPlaceLocationHint;

  /// No description provided for @customOrderWhatNeededTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you need?'**
  String get customOrderWhatNeededTitle;

  /// No description provided for @customOrderWhatNeededHint.
  ///
  /// In en, this message translates to:
  /// **'Example: Buy the specified item and ask for alternatives...'**
  String get customOrderWhatNeededHint;

  /// No description provided for @customOrderSaveAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Save & Continue'**
  String get customOrderSaveAndContinue;

  /// No description provided for @customOrderPickupRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select pickup location'**
  String get customOrderPickupRequired;

  /// No description provided for @customOrderPlaceLocationRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select place location'**
  String get customOrderPlaceLocationRequired;

  /// No description provided for @customOrderSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Your custom order has been saved'**
  String get customOrderSubmitted;

  /// No description provided for @ordersTitle.
  ///
  /// In en, this message translates to:
  /// **'My Orders'**
  String get ordersTitle;

  /// No description provided for @ordersTabCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get ordersTabCurrent;

  /// No description provided for @ordersTabCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get ordersTabCompleted;

  /// No description provided for @ordersTabCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get ordersTabCancelled;

  /// No description provided for @ordersNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Order #{number}'**
  String ordersNumberLabel(String number);

  /// No description provided for @ordersStatusCurrentBadge.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get ordersStatusCurrentBadge;

  /// No description provided for @ordersStatusCompletedBadge.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get ordersStatusCompletedBadge;

  /// No description provided for @ordersStatusCancelledBadge.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get ordersStatusCancelledBadge;

  /// No description provided for @ordersViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get ordersViewDetails;

  /// No description provided for @ordersEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'No orders in this section'**
  String get ordersEmptyMessage;

  /// No description provided for @ordersDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get ordersDetailsTitle;

  /// No description provided for @ordersDetailsStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get ordersDetailsStatusLabel;

  /// No description provided for @ordersDetailsDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get ordersDetailsDateLabel;

  /// No description provided for @ordersDetailsTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get ordersDetailsTotalLabel;

  /// No description provided for @ordersCloseAction.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get ordersCloseAction;

  /// No description provided for @ordersImageEnWord.
  ///
  /// In en, this message translates to:
  /// **'IMAGE'**
  String get ordersImageEnWord;

  /// No description provided for @emptyCartSubtitleLine1.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t added any products to your cart yet'**
  String get emptyCartSubtitleLine1;

  /// No description provided for @emptyCartSubtitleLine2.
  ///
  /// In en, this message translates to:
  /// **'Start shopping and add what you need'**
  String get emptyCartSubtitleLine2;

  /// No description provided for @emptyCartStartShopping.
  ///
  /// In en, this message translates to:
  /// **'Start Shopping'**
  String get emptyCartStartShopping;

  /// No description provided for @emptyCartHelperBanner.
  ///
  /// In en, this message translates to:
  /// **'Products you add will appear here'**
  String get emptyCartHelperBanner;

  /// No description provided for @favoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoritesTitle;

  /// No description provided for @favoritesTabProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get favoritesTabProducts;

  /// No description provided for @favoritesTabStores.
  ///
  /// In en, this message translates to:
  /// **'Stores'**
  String get favoritesTabStores;

  /// No description provided for @favoritesLoginFirstTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in first'**
  String get favoritesLoginFirstTitle;

  /// No description provided for @favoritesLoginFirstSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to save your favorite products and stores\nand access them easily anytime'**
  String get favoritesLoginFirstSubtitle;

  /// No description provided for @favoritesCreateNewAccount.
  ///
  /// In en, this message translates to:
  /// **'Create new account'**
  String get favoritesCreateNewAccount;

  /// No description provided for @favoritesEmptyProducts.
  ///
  /// In en, this message translates to:
  /// **'No favorite products yet'**
  String get favoritesEmptyProducts;

  /// No description provided for @favoritesEmptyStores.
  ///
  /// In en, this message translates to:
  /// **'No favorite stores yet'**
  String get favoritesEmptyStores;

  /// No description provided for @profileSectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get profileSectionGeneral;

  /// No description provided for @profileItemAccount.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileItemAccount;

  /// No description provided for @profileItemInterests.
  ///
  /// In en, this message translates to:
  /// **'Interests'**
  String get profileItemInterests;

  /// No description provided for @profileItemAddresses.
  ///
  /// In en, this message translates to:
  /// **'Addresses'**
  String get profileItemAddresses;

  /// No description provided for @profileItemLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileItemLanguage;

  /// No description provided for @profileSectionPromo.
  ///
  /// In en, this message translates to:
  /// **'Promotional Activity'**
  String get profileSectionPromo;

  /// No description provided for @profileItemCoupons.
  ///
  /// In en, this message translates to:
  /// **'Discount Coupons'**
  String get profileItemCoupons;

  /// No description provided for @profileItemPoints.
  ///
  /// In en, this message translates to:
  /// **'Instant Points'**
  String get profileItemPoints;

  /// No description provided for @profilePointsValue.
  ///
  /// In en, this message translates to:
  /// **'{count} Points'**
  String profilePointsValue(int count);

  /// No description provided for @profileItemWallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get profileItemWallet;

  /// No description provided for @profileWalletValue.
  ///
  /// In en, this message translates to:
  /// **'{amount} EGP'**
  String profileWalletValue(int amount);

  /// No description provided for @profileSectionPrograms.
  ///
  /// In en, this message translates to:
  /// **'Programs'**
  String get profileSectionPrograms;

  /// No description provided for @profileItemInvite.
  ///
  /// In en, this message translates to:
  /// **'Invite & Earn'**
  String get profileItemInvite;

  /// No description provided for @profileItemDeliveryJoin.
  ///
  /// In en, this message translates to:
  /// **'Join Delivery Team'**
  String get profileItemDeliveryJoin;

  /// No description provided for @profileItemMerchantJoin.
  ///
  /// In en, this message translates to:
  /// **'Join as Merchant'**
  String get profileItemMerchantJoin;

  /// No description provided for @profileSectionSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get profileSectionSupport;

  /// No description provided for @profileItemLiveChat.
  ///
  /// In en, this message translates to:
  /// **'Live Chat'**
  String get profileItemLiveChat;

  /// No description provided for @profileItemAbout.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get profileItemAbout;

  /// No description provided for @profileItemTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get profileItemTerms;

  /// No description provided for @profileItemPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get profileItemPrivacy;

  /// No description provided for @profileItemReturnPolicy.
  ///
  /// In en, this message translates to:
  /// **'Return Policy'**
  String get profileItemReturnPolicy;

  /// No description provided for @profileLogout.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get profileLogout;

  /// No description provided for @profileDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account Permanently'**
  String get profileDeleteAccount;

  /// No description provided for @profileDarkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get profileDarkMode;

  /// No description provided for @profileNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get profileNotifications;

  /// No description provided for @profileChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get profileChangePassword;

  /// No description provided for @profileDeleteConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete your account?'**
  String get profileDeleteConfirmMessage;

  /// No description provided for @profileCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get profileCancel;

  /// No description provided for @profileConfirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get profileConfirmDelete;

  /// No description provided for @profileDeletedFeedback.
  ///
  /// In en, this message translates to:
  /// **'Account deleted successfully'**
  String get profileDeletedFeedback;

  /// No description provided for @pointsConvertibleLabel.
  ///
  /// In en, this message translates to:
  /// **'Convertible Points'**
  String get pointsConvertibleLabel;

  /// No description provided for @pointsHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Points History'**
  String get pointsHistoryTitle;

  /// No description provided for @pointsPlusEntry.
  ///
  /// In en, this message translates to:
  /// **'+{count} Points'**
  String pointsPlusEntry(int count);

  /// No description provided for @pointsCreditBadge.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get pointsCreditBadge;

  /// No description provided for @pointsConvertToWallet.
  ///
  /// In en, this message translates to:
  /// **'Convert to Wallet Balance'**
  String get pointsConvertToWallet;

  /// No description provided for @pointsConvertedFeedback.
  ///
  /// In en, this message translates to:
  /// **'Points converted to wallet balance'**
  String get pointsConvertedFeedback;

  /// No description provided for @pointsEmptyConvertFeedback.
  ///
  /// In en, this message translates to:
  /// **'No points available to convert'**
  String get pointsEmptyConvertFeedback;

  /// No description provided for @walletBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Wallet Balance'**
  String get walletBalanceLabel;

  /// No description provided for @walletHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Wallet History'**
  String get walletHistoryTitle;

  /// No description provided for @walletFilterButton.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get walletFilterButton;

  /// No description provided for @walletFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get walletFilterAll;

  /// No description provided for @walletFilterCredits.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get walletFilterCredits;

  /// No description provided for @walletFilterDebits.
  ///
  /// In en, this message translates to:
  /// **'Debits'**
  String get walletFilterDebits;

  /// No description provided for @walletNoDataTitle.
  ///
  /// In en, this message translates to:
  /// **'No Data'**
  String get walletNoDataTitle;

  /// No description provided for @walletNoDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Wallet transactions will appear here'**
  String get walletNoDataSubtitle;

  /// No description provided for @walletConvertedFromPointsTitle.
  ///
  /// In en, this message translates to:
  /// **'Instant Points Conversion'**
  String get walletConvertedFromPointsTitle;

  /// No description provided for @couponsHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Save more with KOTTY'**
  String get couponsHeroTitle;

  /// No description provided for @couponsHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use available discount coupons\non your upcoming orders'**
  String get couponsHeroSubtitle;

  /// No description provided for @couponsAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Available Coupons'**
  String get couponsAvailableTitle;

  /// No description provided for @couponsDiscountWord.
  ///
  /// In en, this message translates to:
  /// **'OFF'**
  String get couponsDiscountWord;

  /// No description provided for @couponsCurrencyOff.
  ///
  /// In en, this message translates to:
  /// **'EGP OFF'**
  String get couponsCurrencyOff;

  /// No description provided for @couponsCopyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy Code'**
  String get couponsCopyCode;

  /// No description provided for @couponsCopiedFeedback.
  ///
  /// In en, this message translates to:
  /// **'Copied code {code}'**
  String couponsCopiedFeedback(String code);

  /// No description provided for @couponsHaveCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Have a promo code?'**
  String get couponsHaveCodeTitle;

  /// No description provided for @couponsEnterCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Enter promo code'**
  String get couponsEnterCodeHint;

  /// No description provided for @couponsInvalidCode.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid promo code'**
  String get couponsInvalidCode;

  /// No description provided for @languageSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select your language to continue'**
  String get languageSheetSubtitle;

  /// No description provided for @languageArabicLabel.
  ///
  /// In en, this message translates to:
  /// **'عربي'**
  String get languageArabicLabel;

  /// No description provided for @languageEnglishLabel.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglishLabel;

  /// No description provided for @languageUpdateAction.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get languageUpdateAction;

  /// No description provided for @referralEarnCaption.
  ///
  /// In en, this message translates to:
  /// **'Earn money for every invite'**
  String get referralEarnCaption;

  /// No description provided for @referralRateHeadline.
  ///
  /// In en, this message translates to:
  /// **'1 Invite = {amount} EGP'**
  String referralRateHeadline(int amount);

  /// No description provided for @referralInviteHeadline.
  ///
  /// In en, this message translates to:
  /// **'Invite your friends now'**
  String get referralInviteHeadline;

  /// No description provided for @referralInviteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Copy your code and share it with your friends'**
  String get referralInviteSubtitle;

  /// No description provided for @referralPersonalCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Your personal code'**
  String get referralPersonalCodeLabel;

  /// No description provided for @referralCopyAction.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get referralCopyAction;

  /// No description provided for @referralCopiedFeedback.
  ///
  /// In en, this message translates to:
  /// **'Copied referral code {code}'**
  String referralCopiedFeedback(String code);

  /// No description provided for @referralShareMessage.
  ///
  /// In en, this message translates to:
  /// **'Use referral code {code} on your first KOTTY order'**
  String referralShareMessage(String code);

  /// No description provided for @referralHowItWorksTitle.
  ///
  /// In en, this message translates to:
  /// **'How it works?'**
  String get referralHowItWorksTitle;

  /// No description provided for @referralHowItWorksBody.
  ///
  /// In en, this message translates to:
  /// **'Share your personal code with friends. When a friend completes their first order, you earn {amount} EGP in your wallet.'**
  String referralHowItWorksBody(int amount);

  /// No description provided for @addressesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved address'**
  String get addressesEmptyTitle;

  /// No description provided for @addressesEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add your address for a faster and easier delivery experience'**
  String get addressesEmptySubtitle;

  /// No description provided for @addressesAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add Address'**
  String get addressesAddAction;

  /// No description provided for @addressesSavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Address'**
  String get addressesSavedTitle;

  /// No description provided for @addressesChangeAction.
  ///
  /// In en, this message translates to:
  /// **'Change Address'**
  String get addressesChangeAction;

  /// No description provided for @conversationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Conversations'**
  String get conversationsTitle;

  /// No description provided for @conversationsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get conversationsSearchHint;

  /// No description provided for @conversationsPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get conversationsPhotoLabel;

  /// No description provided for @conversationsEmptySearch.
  ///
  /// In en, this message translates to:
  /// **'No matching conversations'**
  String get conversationsEmptySearch;

  /// No description provided for @conversationsChatWithKotty.
  ///
  /// In en, this message translates to:
  /// **'Chat with KOTTY'**
  String get conversationsChatWithKotty;

  /// No description provided for @conversationsSupportStarted.
  ///
  /// In en, this message translates to:
  /// **'Started support chat with KOTTY'**
  String get conversationsSupportStarted;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
