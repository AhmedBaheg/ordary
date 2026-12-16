import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_primary_button.dart';

/// Bottom summary sheet displaying the selected address and confirm CTA.
class LocationBottomSheet extends StatelessWidget {
  const LocationBottomSheet({
    super.key,
    required this.address,
    required this.isSaving,
    required this.onConfirm,
  });

  final String address;
  final bool isSaving;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final displayAddress = address.trim().isEmpty
        ? l10n.locationDefaultCairo
        : address;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        AppDimensions.mapPaddingHorizontal,
        AppDimensions.spacingLg,
        AppDimensions.mapPaddingHorizontal,
        AppDimensions.spacingLg,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusSheet),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.locationSelectedLabel, style: AppTextStyles.bodySmall),
            SizedBox(height: 4.h),
            Text(
              displayAddress,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.titleMedium,
            ),
            SizedBox(height: AppDimensions.spacing18),
            AppPrimaryButton(
              text: l10n.locationPickButton,
              height: AppDimensions.buttonHeightMedium,
              borderRadius: AppDimensions.radiusLg,
              isLoading: isSaving,
              onPressed: onConfirm,
            ),
          ],
        ),
      ),
    );
  }
}
