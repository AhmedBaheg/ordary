import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/theme/app_colors.dart';

/// Shared white circular user avatar reusing existing SVG user shapes.
class ProfileAvatarBadge extends StatelessWidget {
  const ProfileAvatarBadge({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    const redFilter = ColorFilter.mode(AppColors.primary, BlendMode.srcIn);

    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            AppAssets.avatarHead,
            width: size * 0.28,
            height: size * 0.28,
            colorFilter: redFilter,
          ),
          SizedBox(height: 3.h),
          SvgPicture.asset(
            AppAssets.avatarBodyCompact,
            width: size * 0.44,
            height: size * 0.2,
            colorFilter: redFilter,
          ),
        ],
      ),
    );
  }
}
