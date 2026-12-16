import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'profile_menu_item_data.dart';

/// Grouped white menu card with section title and divider-separated rows.
class ProfileMenuSection extends StatelessWidget {
  const ProfileMenuSection({
    super.key,
    required this.title,
    required this.items,
  });

  final String title;
  final List<ProfileMenuItemData> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.homePaddingHorizontal,
          ),
          child: Text(title, style: AppTextStyles.homeCardTitle),
        ),
        SizedBox(height: AppDimensions.spacingXs),
        Container(
          color: AppColors.surface,
          child: Column(
            children: [
              for (final item in items) ...[
                _buildRow(context, item),
                Divider(
                  height: 1,
                  thickness: 1,
                  indent: 35.w,
                  endIndent: 35.w,
                  color: AppColors.secondaryLight,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRow(BuildContext context, ProfileMenuItemData item) {
    final isLtr = Directionality.of(context) == TextDirection.ltr;
    const arrowFilter = ColorFilter.mode(
      AppColors.textSecondary,
      BlendMode.srcIn,
    );

    return InkWell(
      onTap: item.onTap,
      child: Container(
        height: AppDimensions.profileMenuRowHeight,
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.homePaddingHorizontal + 12.w,
        ),
        child: Row(
          children: [
            SizedBox(
              width: 22.r,
              child: Center(child: item.icon),
            ),
            SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: Text(item.title, style: AppTextStyles.homeCardTitle),
            ),
            if (item.trailingBadge != null) ...[
              Text(item.trailingBadge!, style: AppTextStyles.homeBannerCta),
              SizedBox(width: AppDimensions.spacingSm),
            ],
            Transform.flip(
              flipX: isLtr,
              child: SvgPicture.asset(
                AppAssets.backArrowIcon,
                width: 6.w,
                height: 11.h,
                colorFilter: arrowFilter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
