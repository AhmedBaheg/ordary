import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:go_router/go_router.dart';

import '../services/seasonal_config_service.dart';

import '../../features/addresses/presentation/views/addresses_view.dart';
import '../../features/auth/presentation/views/create_account_view.dart';
import '../../features/auth/presentation/views/forgot_password_view.dart';
import '../../features/auth/presentation/views/login_view.dart';
import '../../features/auth/presentation/views/new_password_view.dart';
import '../../features/auth/presentation/views/phone_verification_view.dart';
import '../../features/auth/presentation/views/reset_otp_view.dart';
import '../../features/cart/presentation/views/cart_items_view.dart';
import '../../features/cart/presentation/views/checkout_summary_view.dart';
import '../../features/cart/presentation/views/payment_view.dart';
import '../../features/conversations/presentation/views/conversations_view.dart';
import '../../features/custom_order/presentation/views/custom_order_view.dart';
import '../../features/favorites/presentation/views/favorites_view.dart';
import '../../features/home/presentation/manager/home_nav_cubit.dart';
import '../../features/home/presentation/views/home_view.dart';
import '../../features/language/presentation/views/language_view.dart';
import '../../features/onboarding/presentation/views/cairo_location_picker_view.dart';
import '../../features/onboarding/presentation/views/location_permission_view.dart';
import '../../features/onboarding/presentation/views/onboarding_view.dart';
import '../../features/orders/presentation/views/orders_view.dart';
import '../../features/pharmacy/presentation/views/pharmacy_details_view.dart';
import '../../features/pharmacy/presentation/views/pharmacy_view.dart';
import '../../features/profile/presentation/views/profile_menu_view.dart';
import '../../features/profile/presentation/views/profile_settings_view.dart';
import '../../features/referral/presentation/views/referral_view.dart';
import '../../features/rewards/presentation/views/coupons_view.dart';
import '../../features/rewards/presentation/views/points_view.dart';
import '../../features/rewards/presentation/views/wallet_view.dart';
import '../../features/products/presentation/views/product_details_view.dart';
import '../../features/products/presentation/views/products_view.dart';
import '../../features/restaurants/presentation/views/restaurant_details_view.dart';
import '../../features/restaurants/presentation/views/restaurants_view.dart';
import '../../features/splash/presentation/views/splash_view.dart';
import '../../features/supermarket/presentation/views/store_details_view.dart';
import '../../features/supermarket/presentation/views/supermarket_view.dart';
import 'routes.dart';

/// Centralized GoRouter configuration for the application.
abstract final class AppRouter {
  static final GoRouter router = createRouter();

  static GoRouter createRouter({
    TileProvider? mapTileProvider,
    SeasonalConfigService? seasonalConfigService,
  }) {
    return GoRouter(
      initialLocation: Routes.splash,
      routes: [
        GoRoute(
          path: Routes.splash,
          name: Routes.splashName,
          builder: (context, state) =>
              SplashView(seasonalConfigService: seasonalConfigService),
        ),
        GoRoute(
          path: Routes.language,
          name: Routes.languageName,
          builder: (context, state) => const LanguageView(),
        ),
        GoRoute(
          path: Routes.login,
          name: Routes.loginName,
          builder: (context, state) => const LoginView(),
        ),
        GoRoute(
          path: Routes.createAccount,
          name: Routes.createAccountName,
          builder: (context, state) => const CreateAccountView(),
        ),
        GoRoute(
          path: Routes.phoneVerification,
          name: Routes.phoneVerificationName,
          builder: (context, state) =>
              PhoneVerificationView(phoneNumber: _stringExtra(state.extra)),
        ),
        GoRoute(
          path: Routes.forgotPassword,
          name: Routes.forgotPasswordName,
          builder: (context, state) => const ForgotPasswordView(),
        ),
        GoRoute(
          path: Routes.resetOtp,
          name: Routes.resetOtpName,
          builder: (context, state) =>
              ResetOtpView(phoneNumber: _stringExtra(state.extra)),
        ),
        GoRoute(
          path: Routes.newPassword,
          name: Routes.newPasswordName,
          builder: (context, state) => const NewPasswordView(),
        ),
        GoRoute(
          path: Routes.onboarding,
          name: Routes.onboardingName,
          builder: (context, state) => const OnboardingView(),
        ),
        GoRoute(
          path: Routes.locationPermission,
          name: Routes.locationPermissionName,
          builder: (context, state) => const LocationPermissionView(),
        ),
        GoRoute(
          path: Routes.locationPicker,
          name: Routes.locationPickerName,
          builder: (context, state) =>
              CairoLocationPickerView(tileProvider: mapTileProvider),
        ),
        GoRoute(
          path: Routes.home,
          name: Routes.homeName,
          builder: (context, state) => BlocProvider(
            create: (_) => HomeNavCubit(),
            child: const HomeView(),
          ),
        ),
        GoRoute(
          path: Routes.products,
          name: Routes.productsName,
          builder: (context, state) => const ProductsView(),
        ),
        GoRoute(
          path: Routes.productDetails,
          name: Routes.productDetailsName,
          builder: (context, state) => const ProductDetailsView(),
        ),
        GoRoute(
          path: Routes.restaurants,
          name: Routes.restaurantsName,
          builder: (context, state) => const RestaurantsView(),
        ),
        GoRoute(
          path: Routes.restaurantDetails,
          name: Routes.restaurantDetailsName,
          builder: (context, state) => const RestaurantDetailsView(),
        ),
        GoRoute(
          path: Routes.pharmacy,
          name: Routes.pharmacyName,
          builder: (context, state) => const PharmacyView(),
        ),
        GoRoute(
          path: Routes.pharmacyDetails,
          name: Routes.pharmacyDetailsName,
          builder: (context, state) => const PharmacyDetailsView(),
        ),
        GoRoute(
          path: Routes.supermarket,
          name: Routes.supermarketName,
          builder: (context, state) => const SupermarketView(),
        ),
        GoRoute(
          path: Routes.storeDetails,
          name: Routes.storeDetailsName,
          builder: (context, state) => const StoreDetailsView(),
        ),
        GoRoute(
          path: Routes.cart,
          name: Routes.cartName,
          builder: (context, state) => const CartItemsView(),
        ),
        GoRoute(
          path: Routes.checkoutSummary,
          name: Routes.checkoutSummaryName,
          builder: (context, state) => const CheckoutSummaryView(),
        ),
        GoRoute(
          path: Routes.payment,
          name: Routes.paymentName,
          builder: (context, state) => const PaymentView(),
        ),
        GoRoute(
          path: Routes.customOrder,
          name: Routes.customOrderName,
          builder: (context, state) => const CustomOrderView(),
        ),
        GoRoute(
          path: Routes.orders,
          name: Routes.ordersName,
          builder: (context, state) => const OrdersView(),
        ),
        GoRoute(
          path: Routes.favorites,
          name: Routes.favoritesName,
          builder: (context, state) => const FavoritesView(),
        ),
        GoRoute(
          path: Routes.profileMenu,
          name: Routes.profileMenuName,
          builder: (context, state) => const ProfileMenuView(),
        ),
        GoRoute(
          path: Routes.profileSettings,
          name: Routes.profileSettingsName,
          builder: (context, state) => const ProfileSettingsView(),
        ),
        GoRoute(
          path: Routes.points,
          name: Routes.pointsName,
          builder: (context, state) => const PointsView(),
        ),
        GoRoute(
          path: Routes.wallet,
          name: Routes.walletName,
          builder: (context, state) => const WalletView(),
        ),
        GoRoute(
          path: Routes.coupons,
          name: Routes.couponsName,
          builder: (context, state) => const CouponsView(),
        ),
        GoRoute(
          path: Routes.referral,
          name: Routes.referralName,
          builder: (context, state) => const ReferralView(),
        ),
        GoRoute(
          path: Routes.addresses,
          name: Routes.addressesName,
          builder: (context, state) => const AddressesView(),
        ),
        GoRoute(
          path: Routes.conversations,
          name: Routes.conversationsName,
          builder: (context, state) => const ConversationsView(),
        ),
      ],
    );
  }

  static String? _stringExtra(Object? extra) {
    return extra is String ? extra : null;
  }
}
