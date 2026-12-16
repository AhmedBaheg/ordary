import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/custom_order_entity.dart';
import 'custom_order_radio_option.dart';

/// Radio selector card allowing user to pick Person vs Restaurant/Store.
class CustomOrderDestinationSelector extends StatelessWidget {
  const CustomOrderDestinationSelector({
    super.key,
    required this.selectedType,
    required this.onChanged,
  });

  final CustomOrderDestinationType selectedType;
  final ValueChanged<CustomOrderDestinationType> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.customOrderSelectDestination,
          style: AppTextStyles.homeStoreTitle,
        ),
        SizedBox(height: AppDimensions.spacingXs),
        Container(
          constraints: BoxConstraints(
            minHeight: AppDimensions.customOrderDestinationCardHeight,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.spacingLg,
            vertical: AppDimensions.spacingMd,
          ),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Expanded(
                child: CustomOrderRadioOption(
                  label: l10n.customOrderPersonOption,
                  isSelected: selectedType == CustomOrderDestinationType.person,
                  onTap: () => onChanged(CustomOrderDestinationType.person),
                ),
              ),
              Expanded(
                child: CustomOrderRadioOption(
                  label: l10n.customOrderStoreOption,
                  isSelected: selectedType == CustomOrderDestinationType.store,
                  onTap: () => onChanged(CustomOrderDestinationType.store),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
