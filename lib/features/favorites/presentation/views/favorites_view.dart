import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_page_header.dart';
import '../../../auth/presentation/manager/auth_bloc.dart';
import '../../../auth/presentation/manager/auth_state.dart';
import '../manager/favorites_bloc.dart';
import '../manager/favorites_event.dart';
import '../manager/favorites_state.dart';
import '../widgets/favorites_guest_prompt.dart';
import '../widgets/favorites_items_list.dart';
import '../widgets/favorites_segmented_tabs.dart';

/// Favorites screen handling guest login prompt and saved products/stores.
class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key, this.onBackTap});

  final VoidCallback? onBackTap;

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthBloc>().state;
    final authLoggedIn =
        authState is AuthAuthenticated ||
        authState is AuthAccountCreated ||
        authState is AuthOtpVerified;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<FavoritesBloc, FavoritesState>(
          builder: (context, state) {
            final bloc = context.read<FavoritesBloc>();
            final isLoggedIn = state.authOverride ?? authLoggedIn;
            return Column(
              children: [
                AppPageHeader(
                  title: AppLocalizations.of(context).favoritesTitle,
                  onBackTap:
                      onBackTap ??
                      () => context.canPop()
                          ? context.pop()
                          : context.go(Routes.home),
                ),
                Padding(
                  padding: EdgeInsets.all(AppDimensions.homePaddingHorizontal),
                  child: FavoritesSegmentedTabs(
                    selectedTab: state.selectedTab,
                    isGuest: !isLoggedIn,
                    onTabSelected: (t) => bloc.add(SelectFavoritesTab(t)),
                  ),
                ),
                Expanded(
                  child: isLoggedIn
                      ? FavoritesItemsList(
                          items: state.filteredItems,
                          selectedTab: state.selectedTab,
                          onRemoveTap: (id) => bloc.add(RemoveFavoriteItem(id)),
                        )
                      : FavoritesGuestPrompt(
                          onLoginTap: () => context.push(Routes.login),
                          onCreateAccountTap: () =>
                              context.push(Routes.createAccount),
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
