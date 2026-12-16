import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_details_cover_header.dart';
import '../manager/supermarket_bloc.dart';
import '../manager/supermarket_state.dart';
import '../widgets/store_cart_bottom_bar.dart';
import '../widgets/store_details_info_card.dart';
import '../widgets/store_products_section.dart';

/// Metro store details screen backed by [SupermarketBloc] & mock store items.
class StoreDetailsView extends StatefulWidget {
  const StoreDetailsView({super.key});

  @override
  State<StoreDetailsView> createState() => _StoreDetailsViewState();
}

class _StoreDetailsViewState extends State<StoreDetailsView> {
  bool _isStoreFavorite = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocBuilder<SupermarketBloc, SupermarketState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.surface,
          bottomNavigationBar: StoreCartBottomBar(
            itemCount: state.cartCount,
            totalAmount: state.cartTotal,
            onViewCartTap: () => context.push(Routes.checkoutSummary),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.only(bottom: AppDimensions.spacingLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppDetailsCoverHeader(
                  coverHeight: AppDimensions.storeCoverHeight,
                  backgroundColor: AppColors.background,
                  coverChild: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.storeCoverWord,
                        style: AppTextStyles.headlineLarge.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        l10n.storeCoverPlaceholder,
                        style: AppTextStyles.caption,
                      ),
                    ],
                  ),
                  onBackTap: () => context.canPop()
                      ? context.pop()
                      : context.go(Routes.supermarket),
                ),
                StoreDetailsInfoCard(
                  isFavorite: _isStoreFavorite,
                  onFavoriteTap: () =>
                      setState(() => _isStoreFavorite = !_isStoreFavorite),
                ),
                StoreProductsSection(state: state),
              ],
            ),
          ),
        );
      },
    );
  }
}
