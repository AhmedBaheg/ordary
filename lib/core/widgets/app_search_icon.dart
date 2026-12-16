import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../assets/app_assets.dart';

/// Shared composite magnifying-glass SVG icon used across search inputs.
class AppSearchIcon extends StatelessWidget {
  const AppSearchIcon({super.key, this.colorFilter});

  final ColorFilter? colorFilter;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 22.w,
      height: 22.w,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: SvgPicture.asset(
              AppAssets.searchCircleIcon,
              width: 18.w,
              height: 18.w,
              colorFilter: colorFilter,
            ),
          ),
          Positioned(
            left: 14.w,
            top: 14.w,
            child: SvgPicture.asset(
              AppAssets.searchHandleIcon,
              width: 8.w,
              height: 8.w,
              colorFilter: colorFilter,
            ),
          ),
        ],
      ),
    );
  }
}
