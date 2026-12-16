import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_location_dashboard_header.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../manager/pharmacy_bloc.dart';
import '../manager/pharmacy_event.dart';
import '../manager/pharmacy_state.dart';
import '../widgets/pharmacy_list_section.dart';
import '../widgets/pharmacy_offers_section.dart';

/// Pharmacy overview screen backed by [PharmacyBloc] and mock data.
class PharmacyView extends StatefulWidget {
  const PharmacyView({super.key});

  @override
  State<PharmacyView> createState() => _PharmacyViewState();
}

class _PharmacyViewState extends State<PharmacyView> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<PharmacyBloc, PharmacyState>(
          builder: (context, state) {
            final bloc = context.read<PharmacyBloc>();
            return ListView(
              padding: EdgeInsets.fromLTRB(
                AppDimensions.homePaddingHorizontal,
                AppDimensions.spacingMd,
                AppDimensions.homePaddingHorizontal,
                AppDimensions.spacingLg,
              ),
              children: [
                AppLocationDashboardHeader(
                  onDashboardTap: () => context.canPop()
                      ? context.pop()
                      : context.go(Routes.home),
                  onLocationTap: () => context.push(Routes.locationPicker),
                ),
                SizedBox(height: AppDimensions.spacingMd),
                AppSearchBar(
                  controller: _searchController,
                  hintText: l10n.pharmacySearchHint,
                  onChanged: (v) => bloc.add(UpdatePharmacySearch(v)),
                ),
                SizedBox(height: AppDimensions.spacingMd),
                Container(
                  height: AppDimensions.pharmacyAdHeight,
                  decoration: BoxDecoration(
                    color: AppColors.secondaryLight,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.homeCardRadius,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    l10n.restaurantsAdBanner,
                    style: AppTextStyles.bodySmall,
                  ),
                ),
                SizedBox(height: AppDimensions.spacingLg),
                PharmacyOffersSection(
                  offers: state.offers,
                  offerFavorites: state.offerFavorites,
                  onToggleFavorite: (i) =>
                      bloc.add(TogglePharmacyOfferFavorite(i)),
                  onOfferTap: () => context.push(Routes.pharmacyDetails),
                ),
                SizedBox(height: AppDimensions.spacingLg),
                PharmacyListSection(
                  pharmacies: state.filteredPharmacies(l10n.localeName),
                  favorites: state.pharmacyFavorites,
                  onToggleFavorite: (i) => bloc.add(TogglePharmacyFavorite(i)),
                  onItemTap: () => context.push(Routes.pharmacyDetails),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
