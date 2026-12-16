import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_bottom_navigation_bar.dart';
import '../../../cart/presentation/views/cart_items_view.dart';
import '../../../favorites/presentation/views/favorites_view.dart';
import '../../../orders/presentation/views/orders_view.dart';
import '../../../profile/presentation/views/profile_menu_view.dart';
import '../manager/home_nav_cubit.dart';
import '../widgets/home_tab_body.dart';

/// Root Home shell view managing bottom navigation tabs via [HomeNavCubit].
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final navCubit = context.read<HomeNavCubit>();
    final pages = [
      const HomeTabBody(),
      FavoritesView(
        onBackTap: () => navCubit.selectTab(HomeNavCubit.homeIndex),
      ),
      CartItemsView(
        onBackTap: () => navCubit.selectTab(HomeNavCubit.homeIndex),
      ),
      OrdersView(onBackTap: () => navCubit.selectTab(HomeNavCubit.homeIndex)),
      const ProfileMenuView(),
    ];

    return BlocBuilder<HomeNavCubit, int>(
      builder: (context, currentIndex) {
        return Scaffold(
          backgroundColor: AppColors.surface,
          bottomNavigationBar: AppBottomNavigationBar(
            currentIndex: currentIndex,
            onTap: navCubit.selectTab,
          ),
          body: pages.elementAt(currentIndex),
        );
      },
    );
  }
}
