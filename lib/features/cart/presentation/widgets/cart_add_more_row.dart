import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Shared "+" badge row used to add more items in Cart and Checkout screens.
class CartAddMoreRow extends StatelessWidget {
  const CartAddMoreRow({
    super.key,
    required this.label,
    required this.labelStyle,
    required this.onTap,
  });

  final String label;
  final TextStyle labelStyle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: AppDimensions.checkoutPlusBadgeSize,
            height: AppDimensions.checkoutPlusBadgeSize,
            decoration: const BoxDecoration(
              color: AppColors.secondaryLight,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              AppAssets.plusIcon,
              width: 12.r,
              height: 12.r,
              colorFilter: const ColorFilter.mode(
                AppColors.primary,
                BlendMode.srcIn,
              ),
            ),
          ),
          SizedBox(width: AppDimensions.spacingSm),
          Expanded(child: Text(label, style: labelStyle)),
        ],
      ),
    );
  }
}
