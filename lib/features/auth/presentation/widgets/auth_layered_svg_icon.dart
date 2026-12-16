import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';

/// Layered SVG prefix icon used for user-profile and region form fields.
class AuthLayeredSvgIcon extends StatelessWidget {
  const AuthLayeredSvgIcon.user({super.key}) : _isRegion = false;

  const AuthLayeredSvgIcon.region({super.key}) : _isRegion = true;

  final bool _isRegion;

  @override
  Widget build(BuildContext context) {
    if (_isRegion) {
      return SizedBox(
        width: 20.w,
        height: 20.w,
        child: Stack(
          alignment: Alignment.center,
          children: [
            SvgPicture.asset(AppAssets.ringIcon, width: 14.w, height: 14.w),
            SvgPicture.asset(AppAssets.ringSmallIcon, width: 6.w, height: 6.w),
          ],
        ),
      );
    }

    return SizedBox(
      width: 20.w,
      height: 20.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(AppAssets.ringIcon, width: 9.w, height: 9.w),
          SizedBox(height: 1.5.h),
          SvgPicture.asset(AppAssets.userBodyIcon, width: 13.w),
        ],
      ),
    );
  }
}
