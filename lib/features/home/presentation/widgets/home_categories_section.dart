import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import 'home_category_card.dart';
import 'home_section_header.dart';

/// Displays selectable category cards and the centered custom order card.
class HomeCategoriesSection extends StatefulWidget {
  const HomeCategoriesSection({super.key, this.onCategoryChanged});

  static const int restaurantsIndex = 0;
  static const int pharmacyIndex = 1;
  static const int supermarketIndex = 2;

  final ValueChanged<int>? onCategoryChanged;

  @override
  State<HomeCategoriesSection> createState() => _HomeCategoriesSectionState();
}

class _HomeCategoriesSectionState extends State<HomeCategoriesSection> {
  static const int _customOrderIndex = 3;

  int _selectedIndex = HomeCategoriesSection.supermarketIndex;

  void _selectCategory(int index) {
    if (_selectedIndex != index) {
      setState(() => _selectedIndex = index);
    }
    widget.onCategoryChanged?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeader(title: l10n.homeChooseCategory),
        SizedBox(height: AppDimensions.spacingMd),
        Center(
          child: SizedBox(
            width: AppDimensions.homeCategoriesContentWidth,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: HomeCategoryCard(
                        imagePath: AppAssets.categoryRestaurants,
                        label: l10n.homeCategoryRestaurants,
                        isSelected:
                            _selectedIndex ==
                            HomeCategoriesSection.restaurantsIndex,
                        onTap: () => _selectCategory(
                          HomeCategoriesSection.restaurantsIndex,
                        ),
                      ),
                    ),
                    SizedBox(width: 9.w),
                    Expanded(
                      child: HomeCategoryCard(
                        imagePath: AppAssets.categoryPharmacy,
                        label: l10n.homeCategoryPharmacy,
                        isSelected:
                            _selectedIndex ==
                            HomeCategoriesSection.pharmacyIndex,
                        onTap: () => _selectCategory(
                          HomeCategoriesSection.pharmacyIndex,
                        ),
                      ),
                    ),
                    SizedBox(width: 9.w),
                    Expanded(
                      child: HomeCategoryCard(
                        imagePath: AppAssets.categorySupermarket,
                        label: l10n.homeCategorySupermarket,
                        isSelected:
                            _selectedIndex ==
                            HomeCategoriesSection.supermarketIndex,
                        onTap: () => _selectCategory(
                          HomeCategoriesSection.supermarketIndex,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppDimensions.spacingMd),
                HomeCategoryCard(
                  label: l10n.homeCustomOrder,
                  height: AppDimensions.homeCustomOrderHeight,
                  isSelected: _selectedIndex == _customOrderIndex,
                  onTap: () => _selectCategory(_customOrderIndex),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
