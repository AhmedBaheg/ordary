import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Displays item title, category, base price, 5-star row, and basic badge.
class ProductDetailsSummary extends StatelessWidget {
  const ProductDetailsSummary({
    super.key,
    required this.title,
    required this.category,
    required this.priceLabel,
  });

  final String title;
  final String category;
  final String priceLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.titleLarge),
              SizedBox(height: 2.h),
              Text(category, style: AppTextStyles.caption),
              SizedBox(height: 6.h),
              Text(priceLabel, style: AppTextStyles.titleMedium),
              SizedBox(height: 4.h),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < 5; i++)
                    Icon(
                      Icons.star_rounded,
                      size: 14.r,
                      color: AppColors.primary,
                    ),
                  SizedBox(width: 4.w),
                  Text('(5)', style: AppTextStyles.caption),
                ],
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: AppColors.containerBG,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          ),
          child: Text(
            l10n.productDetailsBasicBadge,
            style: AppTextStyles.homeBannerCta,
          ),
        ),
      ],
    );
  }
}
