import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_details_cover_header.dart';
import '../../../../core/widgets/app_inline_filters.dart';
import '../manager/pharmacy_bloc.dart';
import '../manager/pharmacy_event.dart';
import '../manager/pharmacy_state.dart';
import '../widgets/pharmacy_details_info_card.dart';
import '../widgets/pharmacy_item_card.dart';

/// Pharmacy details screen backed by [PharmacyBloc] with medicines & actions.
class PharmacyDetailsView extends StatefulWidget {
  const PharmacyDetailsView({super.key});

  @override
  State<PharmacyDetailsView> createState() => _PharmacyDetailsViewState();
}

class _PharmacyDetailsViewState extends State<PharmacyDetailsView> {
  bool _isPharmacyFavorite = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currency = l10n.productDetailsCurrency;
    final filters = [
      l10n.productsFilterAll,
      l10n.pharmacyFilterPainkiller,
      l10n.pharmacyFilterVitamin,
      l10n.pharmacyFilterCare,
    ];

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: BlocBuilder<PharmacyBloc, PharmacyState>(
        builder: (context, state) {
          final bloc = context.read<PharmacyBloc>();
          return SingleChildScrollView(
            padding: EdgeInsets.only(bottom: AppDimensions.spacingLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppDetailsCoverHeader(
                  coverHeight: AppDimensions.pharmacyCoverHeight,
                  coverChild: Text(
                    l10n.pharmacyCoverPlaceholder,
                    style: AppTextStyles.bodySmall,
                  ),
                  onBackTap: () => context.canPop()
                      ? context.pop()
                      : context.go(Routes.pharmacy),
                ),
                PharmacyDetailsInfoCard(
                  isFavorite: _isPharmacyFavorite,
                  onFavoriteTap: () => setState(
                    () => _isPharmacyFavorite = !_isPharmacyFavorite,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.homePaddingHorizontal,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.restaurantDetailsAllProducts,
                        style: AppTextStyles.homeSectionTitle,
                      ),
                      SizedBox(height: AppDimensions.spacingMd),
                      AppInlineFilters(
                        labels: filters,
                        selectedIndex: state.selectedFilterIndex,
                        onSelected: (i) => bloc.add(SelectPharmacyFilter(i)),
                      ),
                      SizedBox(height: AppDimensions.spacingMd),
                      for (var i = 0; i < state.medicines.length; i++) ...[
                        if (i > 0) SizedBox(height: AppDimensions.spacingMd),
                        PharmacyItemCard(
                          title: state.medicines[i].localizedTitle(
                            l10n.localeName,
                          ),
                          rating: state.medicines[i].rating,
                          price: '${state.medicines[i].priceAmount} $currency',
                          imageLabel: l10n.pharmacyMedicineImagePlaceholder,
                          imageHeight:
                              AppDimensions.pharmacyMedicineImageHeight,
                          isFavorite:
                              i < state.medicineFavorites.length &&
                              state.medicineFavorites[i],
                          onFavoriteTap: () =>
                              bloc.add(ToggleMedicineFavorite(i)),
                          onTap: () => context.push(Routes.productDetails),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
