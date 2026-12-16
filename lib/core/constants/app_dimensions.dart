import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Centralized responsive spacing, radius, and component size tokens.
abstract final class AppDimensions {
  // Spacing
  static double get pagePaddingHorizontal => 32.w;
  static double get onboardingPaddingHorizontal => 28.w;
  static double get mapPaddingHorizontal => 20.w;
  static double get formPaddingHorizontal => 40.w;
  static double get spacingXxs => 6.h;
  static double get spacingTiny => 8.w;
  static double get spacingXs => 10.h;
  static double get spacingSm => 12.w;
  static double get spacingMd => 14.h;
  static double get spacing18 => 18.h;
  static double get spacingFieldGap => 20.h;
  static double get spacingLg => 24.h;
  static double get spacing26 => 26.h;
  static double get spacingDividerGap => 28.h;
  static double get spacingFormGap => 30.h;
  static double get spacingActionGap => 32.h;
  static double get spacing36 => 36.h;
  static double get spacingXl => 40.h;
  static double get spacingSectionSm => 44.h;
  static double get spacingTopAuth => 54.h;
  static double get spacingOtpTitle => 64.h;
  static double get spacingSection => 80.h;

  // Radius
  static double get radiusXs => 4.r;
  static double get radiusMd => 12.r;
  static double get radiusLg => 14.r;
  static double get radiusXl => 16.r;
  static double get radiusSheet => 24.r;

  // Component sizes
  static double get buttonHeight => 58.h;
  static double get buttonHeightCompact => 48.h;
  static double get buttonHeightMedium => 52.h;
  static double get optionCardMinHeight => 58.h;
  static double get inputHeight => 58.h;
  static double get inputPaddingHorizontal => 16.w;
  static double get inputPaddingVertical => 16.h;
  static double get inputCompactPadding => 14.w;
  static double get cardPaddingHorizontal => 20.w;
  static double get cardPaddingVertical => 16.h;
  static double get headerIconContainer => 40.w;
  static double get headerIconSize => 17.w;
  static double get plusIconSize => 14.w;
  static double get googleIconSize => 16.w;
  static double get authAvatarSize => 68.w;
  static double get checkboxSize => 17.w;
  static double get checkboxIconSize => 12.w;
  static double get otpBoxSizeWidth => 54.w;
  static double get otpBoxSizeHeight => 60.w;
  static double get onboardingActionWidth => 154.w;
  static double get dotActiveSize => 10.w;
  static double get dotInactiveSize => 8.w;
  static double get dotSpacing => 6.w;
  static double get permissionHaloSize => 96.w;
  static double get permissionCircleSize => 72.w;
  static double get permissionCardIconSize => 44.w;
  static double get mapSearchHeight => 56.h;
  static double get mapGpsButtonSize => 48.w;
  static double get mapCenterHaloSize => 70.w;
  static double get mapCenterDotOuter => 22.w;
  static double get mapCenterDotInner => 14.w;
  static double get phoneBadgeWidth => 48.w;
  static double get phoneGlyphWidth => 16.w;
  static double get phoneGlyphHeight => 20.h;
  static double get phoneGlyphDotSize => 3.w;
  static double get radioOuterSize => 20.w;
  static double get radioInnerSize => 8.w;

  // Home & bottom navigation tokens
  static double get homePaddingHorizontal => 20.w;
  static double get homeSearchHeight => 50.h;
  static double get homeBannerHeight => 118.h;
  static double get homeBannerRadius => 20.r;
  static double get homeCardRadius => 16.r;
  static double get homeCategoriesContentWidth => 266.w;
  static double get homeCategoryCardHeight => 96.h;
  static double get homeCategoryImageSize => 44.r;
  static double get homeCustomOrderHeight => 92.h;
  static double get homeStoreCardHeight => 108.h;
  static double get homeStoreLogoSize => 50.r;
  static double get homeProductImageHeight => 66.h;
  static double get homeProductCardHeight => 132.h;
  static double get navBarHeight => 74.h;
  static double get navCenterButtonSize => 52.r;
  static double get navCenterIconSize => 24.r;
  static double get navIconSize => 20.r;
  static double get navActivePillWidth => 52.w;
  static double get navActivePillHeight => 34.h;

  // Products list tokens
  static double get productsChipHeight => 40.h;
  static double get productsCardRadius => 18.r;
  static double get productsImageWidth => 78.w;
  static double get productsImageHeight => 94.h;
  static double get productsAddButtonSize => 36.r;

  // Restaurants page tokens
  static double get restaurantsAdHeight => 108.h;
  static double get restaurantsFeaturedImageHeight => 58.h;
  static double get restaurantsOfferImageWidth => 90.w;
  static double get restaurantsOfferImageHeight => 66.h;
  static double get restaurantsItemImageWidth => 62.w;
  static double get restaurantsItemImageHeight => 52.h;
  static double get restaurantsDashboardIconSize => 24.r;

  // Restaurant & product details tokens
  static double get restaurantCoverHeight => 224.h;
  static double get restaurantCoverOverlap => 26.h;
  static double get restaurantLogoSize => 64.r;
  static double get restaurantMealImageWidth => 76.w;
  static double get restaurantMealImageHeight => 62.h;
  static double get productHeroHeight => 180.h;
  static double get productOptionHeight => 40.h;
  static double get productStepperHeight => 46.h;
  static double get productStepperButtonSize => 28.r;

  // Pharmacy pages tokens
  static double get pharmacyAdHeight => 125.h;
  static double get pharmacyOfferHeight => 128.h;
  static double get pharmacyCoverHeight => 210.h;
  static double get pharmacyItemImageWidth => 60.w;
  static double get pharmacyItemImageHeight => 54.h;
  static double get pharmacyMedicineImageHeight => 66.h;
  static double get pharmacyActionHeight => 42.h;

  // Supermarket & store details tokens
  static double get supermarketPromoOuterHeight => 113.h;
  static double get supermarketPromoInnerHeight => 85.h;
  static double get supermarketCategoryHeight => 82.h;
  static double get supermarketCategoryIconBox => 36.r;
  static double get supermarketOfferImageSize => 88.r;
  static double get supermarketPopularImageHeight => 70.h;
  static double get storeCoverHeight => 190.h;
  static double get storeLogoSize => 66.r;
  static double get storeProductImageWidth => 52.w;
  static double get storeProductImageHeight => 80.h;
  static double get storeAddButtonSize => 30.r;
  static double get storeCartButtonWidth => 142.w;
  static double get storeCartButtonHeight => 54.h;

  // Cart & checkout tokens
  static double get cartItemImageWidth => 78.w;
  static double get cartItemImageHeight => 88.h;
  static double get cartStepperWidth => 82.w;
  static double get cartStepperHeight => 30.h;
  static double get cartRedHeaderHeight => 72.h;
  static double get cartModalImageWidth => 126.w;
  static double get cartModalImageHeight => 132.h;
  static double get checkoutItemImageSize => 56.r;
  static double get checkoutPlusBadgeSize => 28.r;
  static double get paymentDeliveryCardHeight => 64.h;
  static double get paymentMethodCardHeight => 50.h;
  static double get paymentApplyButtonWidth => 76.w;
  static double get paymentApplyButtonHeight => 34.h;
  static double get paymentActionHeight => 60.h;

  // Custom order tokens
  static double get customOrderHeaderHeight => 64.h;
  static double get customOrderTabHeight => 44.h;
  static double get customOrderTabIndicatorHeight => 2.5.h;
  static double get customOrderFieldCardMinHeight => 70.h;
  static double get customOrderLocationCardHeight => 78.h;
  static double get customOrderDestinationCardHeight => 60.h;
  static double get customOrderNotesMinHeight => 164.h;
  static double get customOrderCrosshairSize => 22.r;

  // Orders tokens
  static double get ordersSegmentHeight => 54.h;
  static double get ordersPillHeight => 38.h;
  static double get ordersImageSize => 78.r;
  static double get ordersBadgeWidth => 74.w;
  static double get ordersBadgeHeight => 29.h;

  // Empty states & Favorites tokens
  static double get emptyCircleOuterSize => 104.r;
  static double get emptyCircleInnerSize => 70.r;
  static double get emptyActionWidth => 280.w;
  static double get emptyBannerHeight => 52.h;
  static double get favoritesSegmentHeight => 58.h;
  static double get favoritesCardMinHeight => 122.h;
  static double get favoritesImageWidth => 90.w;
  static double get favoritesImageHeight => 98.h;

  // Profile menu & settings tokens
  static double get profileAvatarSize => 50.r;
  static double get profileSettingsAvatarSize => 62.r;
  static double get profileMenuRowHeight => 48.h;
  static double get profileSwitchWidth => 48.w;
  static double get profileSwitchHeight => 26.h;
  static double get profileSwitchThumbSize => 20.r;
  static double get profileButtonHeight => 52.h;

  // Rewards (Points, Wallet, Coupons) tokens
  static double get rewardsHeroCardHeight => 172.h;
  static double get rewardsPointsCircleSize => 84.r;
  static double get rewardsWalletEmptySize => 124.r;
  static double get rewardsCouponsBannerHeight => 126.h;
  static double get rewardsCouponBadgeWidth => 76.w;
  static double get rewardsCouponBadgeHeight => 110.h;

  // Language sheet, Referral, Addresses, & Conversations tokens
  static double get languageFlagBoxSize => 30.r;
  static double get languageCheckCircleSize => 24.r;
  static double get referralHeroCircleSize => 156.r;
  static double get referralBadgeSize => 36.r;
  static double get referralCodeBoxHeight => 64.h;
  static double get referralCopyWidth => 90.w;
  static double get referralCopyHeight => 44.h;
  static double get referralShareButtonSize => 52.r;
  static double get referralHowItWorksHeight => 70.h;
  static double get addressesPinCircleSize => 116.r;
  static double get addressesButtonWidth => 260.w;
  static double get addressesButtonHeight => 56.h;
  static double get conversationsAvatarSize => 64.r;
  static double get conversationsUnreadBadgeSize => 26.r;
  static double get conversationsCtaWidth => 320.w;
  static double get conversationsCtaHeight => 58.h;
}
