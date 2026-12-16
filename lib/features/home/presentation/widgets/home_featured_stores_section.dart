import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/widgets/app_section_header.dart';
import '../../domain/entities/home_overview_entity.dart';
import 'home_featured_store_card.dart';

/// Displays the horizontal list of featured stores on the Home screen.
class HomeFeaturedStoresSection extends StatelessWidget {
  const HomeFeaturedStoresSection({
    super.key,
    required this.stores,
    this.onViewAllTap,
    this.onStoreTap,
  });

  final List<HomeStoreEntity> stores;
  final VoidCallback? onViewAllTap;
  final VoidCallback? onStoreTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final languageCode = l10n.localeName;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSectionHeader(
          title: l10n.homeFeaturedStores,
          actionLabel: l10n.homeViewAll,
          onActionTap: onViewAllTap,
        ),
        SizedBox(height: AppDimensions.spacingMd),
        Row(
          children: [
            for (var i = 0; i < stores.length; i++) ...[
              if (i > 0) SizedBox(width: 10.w),
              Expanded(
                child: HomeFeaturedStoreCard(
                  name: stores[i].localizedName(languageCode),
                  category: stores[i].localizedCategory(languageCode),
                  rating: stores[i].rating,
                  logoPath: stores[i].logoPath,
                  onTap: onStoreTap,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
