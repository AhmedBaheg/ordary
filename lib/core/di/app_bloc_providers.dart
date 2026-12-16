import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/auth/data/data_sources/local/mock_auth_local_data_source.dart';
import '../../features/auth/data/repo/auth_repo_impl.dart';
import '../../features/auth/domain/use_cases/create_account_use_case.dart';
import '../../features/auth/domain/use_cases/login_use_case.dart';
import '../../features/auth/domain/use_cases/reset_password_use_case.dart';
import '../../features/auth/domain/use_cases/verify_otp_use_case.dart';
import '../../features/auth/presentation/manager/auth_bloc.dart';
import '../../features/cart/data/data_sources/local/mock_cart_local_data_source.dart';
import '../../features/cart/data/repo/cart_repo_impl.dart';
import '../../features/cart/domain/use_cases/get_cart_overview_use_case.dart';
import '../../features/cart/presentation/manager/cart_bloc.dart';
import '../../features/cart/presentation/manager/cart_event.dart';
import '../../features/cart/presentation/manager/cart_quantity_cubit.dart';
import '../../features/conversations/data/data_sources/local/mock_conversations_local_data_source.dart';
import '../../features/conversations/data/repo/conversations_repo_impl.dart';
import '../../features/conversations/domain/use_cases/get_conversations_use_case.dart';
import '../../features/conversations/presentation/manager/conversations_bloc.dart';
import '../../features/conversations/presentation/manager/conversations_event.dart';
import '../../features/custom_order/data/data_sources/local/mock_custom_order_local_data_source.dart';
import '../../features/custom_order/data/repo/custom_order_repo_impl.dart';
import '../../features/custom_order/domain/use_cases/custom_order_use_cases.dart';
import '../../features/custom_order/presentation/manager/custom_order_bloc.dart';
import '../../features/custom_order/presentation/manager/custom_order_event.dart';
import '../../features/favorites/data/data_sources/local/mock_favorites_local_data_source.dart';
import '../../features/favorites/data/repo/favorites_repo_impl.dart';
import '../../features/favorites/domain/use_cases/get_favorites_use_case.dart';
import '../../features/favorites/presentation/manager/favorites_bloc.dart';
import '../../features/favorites/presentation/manager/favorites_event.dart';
import '../../features/home/data/data_sources/local/mock_home_local_data_source.dart';
import '../../features/home/data/repo/home_repo_impl.dart';
import '../../features/home/domain/use_cases/get_home_overview_use_case.dart';
import '../../features/home/presentation/manager/home_bloc.dart';
import '../../features/home/presentation/manager/home_event.dart';
import '../../features/home/presentation/manager/home_nav_cubit.dart';
import '../../features/language/data/data_sources/local/language_local_data_source.dart';
import '../../features/language/data/repositories/language_repository_impl.dart';
import '../../features/language/domain/use_cases/change_language_use_case.dart';
import '../../features/language/domain/use_cases/get_language_use_case.dart';
import '../../features/language/presentation/manager/language_cubit.dart';
import '../../features/onboarding/data/data_sources/local/location_local_data_source.dart';
import '../../features/onboarding/data/data_sources/remote/location_remote_data_source.dart';
import '../../features/onboarding/data/repositories/location_repository_impl.dart';
import '../../features/onboarding/domain/repositories/location_repository.dart';
import '../../features/onboarding/domain/use_cases/get_current_location_use_case.dart';
import '../../features/onboarding/domain/use_cases/get_saved_location_use_case.dart';
import '../../features/onboarding/domain/use_cases/reverse_geocode_use_case.dart';
import '../../features/onboarding/domain/use_cases/search_location_use_case.dart';
import '../../features/onboarding/domain/use_cases/save_selected_location_use_case.dart';
import '../../features/onboarding/presentation/manager/location_bloc.dart';
import '../../features/orders/data/data_sources/local/mock_orders_local_data_source.dart';
import '../../features/orders/data/repo/orders_repo_impl.dart';
import '../../features/orders/domain/use_cases/get_orders_use_case.dart';
import '../../features/orders/presentation/manager/orders_bloc.dart';
import '../../features/orders/presentation/manager/orders_event.dart';
import '../../features/pharmacy/data/data_sources/local/mock_pharmacy_local_data_source.dart';
import '../../features/pharmacy/data/repo/pharmacy_repo_impl.dart';
import '../../features/pharmacy/domain/use_cases/get_pharmacy_overview_use_case.dart';
import '../../features/pharmacy/presentation/manager/pharmacy_bloc.dart';
import '../../features/pharmacy/presentation/manager/pharmacy_event.dart';
import '../../features/profile/data/data_sources/local/mock_profile_local_data_source.dart';
import '../../features/profile/data/repo/profile_repo_impl.dart';
import '../../features/profile/domain/use_cases/profile_use_cases.dart';
import '../../features/profile/presentation/manager/profile_cubit.dart';
import '../../features/referral/data/data_sources/local/mock_referral_local_data_source.dart';
import '../../features/referral/data/repo/referral_repo_impl.dart';
import '../../features/referral/domain/use_cases/get_referral_info_use_case.dart';
import '../../features/referral/presentation/manager/referral_bloc.dart';
import '../../features/referral/presentation/manager/referral_event.dart';
import '../../features/rewards/data/data_sources/local/mock_rewards_local_data_source.dart';
import '../../features/rewards/data/repo/rewards_repo_impl.dart';
import '../../features/rewards/domain/use_cases/rewards_use_cases.dart';
import '../../features/rewards/presentation/manager/rewards_bloc.dart';
import '../../features/rewards/presentation/manager/rewards_event.dart';
import '../../features/products/data/data_sources/local/mock_products_local_data_source.dart';
import '../../features/products/data/repo/products_repo_impl.dart';
import '../../features/products/domain/use_cases/get_products_use_case.dart';
import '../../features/products/presentation/manager/products_bloc.dart';
import '../../features/products/presentation/manager/products_event.dart';
import '../../features/restaurants/data/data_sources/local/mock_restaurants_local_data_source.dart';
import '../../features/restaurants/data/repo/restaurants_repo_impl.dart';
import '../../features/restaurants/domain/use_cases/get_restaurants_overview_use_case.dart';
import '../../features/restaurants/presentation/manager/restaurants_bloc.dart';
import '../../features/restaurants/presentation/manager/restaurants_event.dart';
import '../../features/supermarket/data/data_sources/local/mock_supermarket_local_data_source.dart';
import '../../features/supermarket/data/repo/supermarket_repo_impl.dart';
import '../../features/supermarket/domain/use_cases/get_supermarket_overview_use_case.dart';
import '../../features/supermarket/presentation/manager/supermarket_bloc.dart';
import '../../features/supermarket/presentation/manager/supermarket_event.dart';
import '../localization/locale_storage.dart';

/// Builds root application Bloc & Cubit providers preserving clean layers.
abstract final class AppBlocProviders {
  static List<BlocProvider<dynamic>> build({
    required LocaleStorage localeStorage,
    LocationRepository? locationRepository,
  }) {
    final langRepo = LanguageRepositoryImpl(
      LanguageLocalDataSourceImpl(localeStorage),
    );
    final locRepo =
        locationRepository ??
        LocationRepositoryImpl(
          localDataSource: const LocationLocalDataSourceImpl(),
          remoteDataSource: LocationRemoteDataSourceImpl(),
        );
    const authRepo = AuthRepoImpl(MockAuthLocalDataSourceImpl());
    const productsRepo = ProductsRepoImpl(MockProductsLocalDataSourceImpl());
    const cartRepo = CartRepoImpl(MockCartLocalDataSourceImpl());
    const customOrderRepo = CustomOrderRepoImpl(
      MockCustomOrderLocalDataSourceImpl(),
    );
    const profileRepo = ProfileRepoImpl(MockProfileLocalDataSourceImpl());
    const rewardsRepo = RewardsRepoImpl(MockRewardsLocalDataSourceImpl());

    return [
      BlocProvider<LanguageCubit>(
        create: (_) => LanguageCubit(
          changeLanguageUseCase: ChangeLanguageUseCase(langRepo),
          getLanguageUseCase: GetLanguageUseCase(langRepo),
        )..getLanguage(),
      ),
      BlocProvider<LocationBloc>(
        create: (_) => LocationBloc(
          getCurrentLocationUseCase: GetCurrentLocationUseCase(locRepo),
          reverseGeocodeUseCase: ReverseGeocodeUseCase(locRepo),
          searchLocationUseCase: SearchLocationUseCase(locRepo),
          saveSelectedLocationUseCase: SaveSelectedLocationUseCase(locRepo),
          getSavedLocationUseCase: GetSavedLocationUseCase(locRepo),
        )..add(const LoadSavedLocation()),
      ),
      BlocProvider<AuthBloc>(
        create: (_) => AuthBloc(
          loginUseCase: const LoginUseCase(authRepo),
          createAccountUseCase: const CreateAccountUseCase(authRepo),
          verifyOtpUseCase: const VerifyOtpUseCase(authRepo),
          resetPasswordUseCase: const ResetPasswordUseCase(authRepo),
        ),
      ),
      BlocProvider<HomeNavCubit>(create: (_) => HomeNavCubit()),
      BlocProvider<HomeBloc>(
        create: (_) => HomeBloc(
          const GetHomeOverviewUseCase(
            HomeRepoImpl(MockHomeLocalDataSourceImpl()),
          ),
        )..add(const LoadHomeOverview()),
      ),
      BlocProvider<ProductsBloc>(
        create: (_) =>
            ProductsBloc(
                getProductsUseCase: const GetProductsUseCase(productsRepo),
                getProductDetailsUseCase: const GetProductDetailsUseCase(
                  productsRepo,
                ),
              )
              ..add(const LoadProducts())
              ..add(const LoadProductDetails()),
      ),
      BlocProvider<RestaurantsBloc>(
        create: (_) => RestaurantsBloc(
          const GetRestaurantsOverviewUseCase(
            RestaurantsRepoImpl(MockRestaurantsLocalDataSourceImpl()),
          ),
        )..add(const LoadRestaurantsOverview()),
      ),
      BlocProvider<PharmacyBloc>(
        create: (_) => PharmacyBloc(
          const GetPharmacyOverviewUseCase(
            PharmacyRepoImpl(MockPharmacyLocalDataSourceImpl()),
          ),
        )..add(const LoadPharmacyOverview()),
      ),
      BlocProvider<SupermarketBloc>(
        create: (_) => SupermarketBloc(
          const GetSupermarketOverviewUseCase(
            SupermarketRepoImpl(MockSupermarketLocalDataSourceImpl()),
          ),
        )..add(const LoadSupermarketOverview()),
      ),
      BlocProvider<CartQuantityCubit>(create: (_) => CartQuantityCubit()),
      BlocProvider<CartBloc>(
        create: (_) => CartBloc(
          getCartOverviewUseCase: const GetCartOverviewUseCase(cartRepo),
          submitOrderUseCase: const SubmitOrderUseCase(cartRepo),
        )..add(const LoadCartOverview()),
      ),
      BlocProvider<CustomOrderBloc>(
        create: (_) => CustomOrderBloc(
          getDefaultsUseCase: const GetCustomOrderDefaultsUseCase(
            customOrderRepo,
          ),
          submitUseCase: const SubmitCustomOrderUseCase(customOrderRepo),
        )..add(const LoadCustomOrderDefaults()),
      ),
      BlocProvider<OrdersBloc>(
        create: (_) => OrdersBloc(
          getOrdersUseCase: const GetOrdersUseCase(
            OrdersRepoImpl(MockOrdersLocalDataSourceImpl()),
          ),
        )..add(const LoadOrders()),
      ),
      BlocProvider<FavoritesBloc>(
        create: (_) => FavoritesBloc(
          getFavoritesUseCase: const GetFavoritesUseCase(
            FavoritesRepoImpl(MockFavoritesLocalDataSourceImpl()),
          ),
        )..add(const LoadFavorites()),
      ),
      BlocProvider<ProfileCubit>(
        create: (_) => ProfileCubit(
          getProfileUseCase: const GetProfileUseCase(profileRepo),
          preferencesUseCase: const UpdateProfilePreferencesUseCase(
            profileRepo,
          ),
          accountActionsUseCase: const ProfileAccountActionsUseCase(
            profileRepo,
          ),
        )..loadProfile(),
      ),
      BlocProvider<RewardsBloc>(
        create: (_) => RewardsBloc(
          getOverviewUseCase: const GetRewardsOverviewUseCase(rewardsRepo),
          convertPointsUseCase: const ConvertPointsUseCase(rewardsRepo),
          applyCouponUseCase: const ApplyRewardCouponUseCase(rewardsRepo),
        )..add(const LoadRewardsOverview()),
      ),
      BlocProvider<ReferralBloc>(
        create: (_) => ReferralBloc(
          const GetReferralInfoUseCase(
            ReferralRepoImpl(MockReferralLocalDataSourceImpl()),
          ),
        )..add(const LoadReferralInfo()),
      ),
      BlocProvider<ConversationsBloc>(
        create: (_) => ConversationsBloc(
          const GetConversationsUseCase(
            ConversationsRepoImpl(MockConversationsLocalDataSourceImpl()),
          ),
        )..add(const LoadConversations()),
      ),
    ];
  }
}
