import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Product card displaying image, title, subtitle, price, and circular add button.
class ProductsItemCard extends StatelessWidget {
  const ProductsItemCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.price,
    this.onAddTap,
  });

  final String imagePath;
  final String title;
  final String subtitle;
  final String price;
  final VoidCallback? onAddTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingMd),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.productsCardRadius),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.7)),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Image.asset(
              imagePath,
              width: AppDimensions.productsImageWidth,
              height: AppDimensions.productsImageHeight,
              fit: BoxFit.contain,
            ),
            SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.homeStoreTitle,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySmall,
                  ),
                  SizedBox(height: 10.h),
                  Text(price, style: AppTextStyles.productsPrice),
                ],
              ),
            ),
            SizedBox(width: AppDimensions.spacingTiny),
            Align(
              alignment: AlignmentDirectional.bottomEnd,
              child: Semantics(
                button: true,
                label: l10n.productsAddLabel,
                child: GestureDetector(
                  onTap: onAddTap,
                  child: Container(
                    width: AppDimensions.productsAddButtonSize,
                    height: AppDimensions.productsAddButtonSize,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: SvgPicture.asset(
                      AppAssets.plusIcon,
                      width: AppDimensions.plusIconSize,
                      height: AppDimensions.plusIconSize,
                      colorFilter: const ColorFilter.mode(
                        AppColors.onPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
