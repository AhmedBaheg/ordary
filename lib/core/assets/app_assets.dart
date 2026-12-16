/// Centralized asset path constants for the application.
abstract final class AppAssets {
  static const String _imagesPath = 'assets/images';
  static const String _iconsPath = 'assets/icons';
  static const String _brandingPath = 'assets/branding';

  static const String brandingDirectory = '$_brandingPath/';
  static const String logoBackground = '$_brandingPath/default_splash_bg.png';
  static const String happyNewYearBg = '$_brandingPath/happy_new_year_bg.png';
  static const String defaultIcon = '$_brandingPath/default_icon.png';
  static const String defaultIconForeground =
      '$_brandingPath/default_icon_foreground.png';
  static const String happyNewYearIcon =
      '$_brandingPath/happy_new_year_icon.png';

  static const String defaultIconKey = 'default';
  static const String happyNewYearIconKey = 'happy_new_year';

  /// Centralized mapping of bundled seasonal keys to splash background assets.
  static const Map<String, String> seasonalBackgrounds = {
    'new_year': happyNewYearBg,
    'happy_new_year': happyNewYearBg,
  };

  /// Centralized mapping of seasonal keys to native launcher icon keys.
  static const Map<String, String> seasonalIconKeys = {
    'new_year': happyNewYearIconKey,
    'happy_new_year': happyNewYearIconKey,
  };
  static const String logo = '$_imagesPath/ordary_logo.png';
  static const String languageIcon = '$_iconsPath/language_icon.svg';
  static const String plusIcon = '$_iconsPath/plus_icon.svg';
  static const String eyeIcon = '$_iconsPath/eye_icon.svg';
  static const String googleIcon = '$_iconsPath/google_icon.svg';
  static const String phoneIcon = '$_iconsPath/phone_icon.svg';
  static const String locationIcon = '$_iconsPath/location_icon.svg';
  static const String gpsCrosshairTicks = '$_iconsPath/gps_crosshair_ticks.svg';
  static const String gpsTargetRing = '$_iconsPath/gps_target_ring.svg';
  static const String gpsTargetDot = '$_iconsPath/gps_target_dot.svg';
  static const String searchCircleIcon = '$_iconsPath/search_circle_icon.svg';
  static const String searchHandleIcon = '$_iconsPath/search_handle_icon.svg';
  static const String userBodyIcon = '$_iconsPath/user_body_icon.svg';
  static const String ringIcon = '$_iconsPath/ring_icon.svg';
  static const String ringSmallIcon = '$_iconsPath/ring_small_icon.svg';
  static const String avatarBodyCompact = '$_iconsPath/avatar_body_compact.svg';
  static const String avatarBodyTall = '$_iconsPath/avatar_body_tall.svg';
  static const String avatarHead = '$_iconsPath/avatar_head.svg';

  // Home navigation & content assets
  static const String navHomeIcon = '$_iconsPath/nav_home_icon.svg';
  static const String navFavoritesIcon = '$_iconsPath/nav_favorites_icon.svg';
  static const String navCartIcon = '$_iconsPath/nav_cart_icon.svg';
  static const String navOrdersIcon = '$_iconsPath/nav_orders_icon.svg';
  static const String navMenuIcon = '$_iconsPath/nav_menu_icon.svg';
  static const String backArrowIcon = '$_iconsPath/back_arrow_icon.svg';
  static const String cartOutlineIcon = '$_iconsPath/cart_outline_icon.svg';
  static const String emptyCartBagIcon = '$_iconsPath/empty_cart_bag_icon.svg';
  static const String cartDetailsIcon = '$_iconsPath/cart_details_icon.svg';
  static const String dashboardIcon = '$_iconsPath/dashboard_icon.svg';
  static const String shareIcon = '$_iconsPath/share_icon.svg';
  static const String closeIcon = '$_iconsPath/close_icon.svg';
  static const String supermarketDairyIcon =
      '$_iconsPath/supermarket_dairy_icon.svg';
  static const String supermarketSnacksIcon =
      '$_iconsPath/supermarket_snacks_icon.svg';
  static const String supermarketMarketIcon =
      '$_iconsPath/supermarket_market_icon.svg';
  static const String menuBagIcon = '$_iconsPath/menu_bag_icon.svg';
  static const String menuBagHandleIcon =
      '$_iconsPath/menu_bag_handle_icon.svg';
  static const String menuGlobeIcon = '$_iconsPath/menu_globe_icon.svg';
  static const String menuCircleIcon = '$_iconsPath/menu_circle_icon.svg';
  static const String menuCouponIcon = '$_iconsPath/menu_coupon_icon.svg';
  static const String menuCouponDotIcon =
      '$_iconsPath/menu_coupon_dot_icon.svg';
  static const String menuPointsIcon = '$_iconsPath/menu_points_icon.svg';
  static const String menuWalletIcon = '$_iconsPath/menu_wallet_icon.svg';
  static const String menuWalletClaspIcon =
      '$_iconsPath/menu_wallet_clasp_icon.svg';
  static const String menuMerchantIcon = '$_iconsPath/menu_merchant_icon.svg';
  static const String menuChatIcon = '$_iconsPath/menu_chat_icon.svg';
  static const String menuQuestionMark = '$_iconsPath/menu_question_mark.svg';
  static const String menuInfoMark = '$_iconsPath/menu_info_mark.svg';
  static const String menuTermsIcon = '$_iconsPath/menu_terms_icon.svg';
  static const String menuPrivacyIcon = '$_iconsPath/menu_privacy_icon.svg';
  static const String menuRefundIcon = '$_iconsPath/menu_refund_icon.svg';
  static const String walletEmptyBoxIcon =
      '$_iconsPath/wallet_empty_box_icon.svg';
  static const String couponsBannerTagIcon =
      '$_iconsPath/coupons_banner_tag_icon.svg';
  static const String checkWhiteIcon = '$_iconsPath/check_white_icon.svg';
  static const String flagEgIcon = '$_iconsPath/flag_eg_icon.svg';
  static const String flagUkIcon = '$_iconsPath/flag_uk_icon.svg';

  static const String categoryRestaurants =
      '$_imagesPath/category_restaurants.png';
  static const String categoryPharmacy = '$_imagesPath/category_pharmacy.png';
  static const String categorySupermarket =
      '$_imagesPath/category_supermarket.png';
  static const String storeMetro = '$_imagesPath/store_metro.png';
  static const String storeCarrefour = '$_imagesPath/store_carrefour.jpg';
  static const String nesquikCereal = '$_imagesPath/nesquik_cereal.jpg';
  static const String tideDetergent = '$_imagesPath/tide_detergent.jpg';
  static const String elmalekaPasta = '$_imagesPath/elmaleka_pasta.jpg';
  static const String mcdonaldsCover = '$_imagesPath/mcdonalds_cover.jpg';
  static const String mcdonaldsLogo = '$_imagesPath/mcdonalds_logo.png';
  static const String mcdonaldsMeal = '$_imagesPath/mcdonalds_meal.jpg';
}
