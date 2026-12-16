import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Contact Us and Photo Prescription dual action buttons on [PharmacyDetailsInfoCard].
class PharmacyActionButtons extends StatelessWidget {
  const PharmacyActionButtons({
    super.key,
    this.onContactTap,
    this.onPrescriptionTap,
  });

  final VoidCallback? onContactTap;
  final VoidCallback? onPrescriptionTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: AppDimensions.pharmacyActionHeight,
            child: ElevatedButton(
              onPressed: onContactTap ?? () {},
              child: Text(
                l10n.pharmacyContactUs,
                style: AppTextStyles.buttonCompact,
              ),
            ),
          ),
        ),
        SizedBox(width: AppDimensions.spacingSm),
        Expanded(
          child: GestureDetector(
            onTap: onPrescriptionTap ?? () {},
            child: Container(
              height: AppDimensions.pharmacyActionHeight,
              decoration: BoxDecoration(
                color: AppColors.secondaryLight,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              ),
              alignment: Alignment.center,
              child: Text(
                l10n.pharmacyUploadPrescription,
                style: AppTextStyles.homeBannerCta,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
