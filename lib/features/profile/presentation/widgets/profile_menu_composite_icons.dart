import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_search_icon.dart';

const profileMenuIconFilter = ColorFilter.mode(
  AppColors.textMuted,
  BlendMode.srcIn,
);

Widget profileMenuIconBox(Widget child) =>
    SizedBox(width: 20.r, height: 20.r, child: child);

Widget profileMenuSvg(String path, double w, double h) => SvgPicture.asset(
  path,
  width: w.r,
  height: h.r,
  colorFilter: profileMenuIconFilter,
);

Widget buildProfileUserIcon() => profileMenuIconBox(
  Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      profileMenuSvg(AppAssets.avatarHead, 9, 9),
      SizedBox(height: 2.h),
      profileMenuSvg(AppAssets.userBodyIcon, 14, 6),
    ],
  ),
);

Widget buildProfileBagIcon() => profileMenuIconBox(
  Stack(
    alignment: Alignment.center,
    children: [
      Positioned(
        top: 0,
        child: profileMenuSvg(AppAssets.menuBagHandleIcon, 10, 7),
      ),
      Positioned(
        bottom: 0.5.r,
        child: profileMenuSvg(AppAssets.menuBagIcon, 16, 15),
      ),
    ],
  ),
);

Widget buildProfileCouponIcon() => profileMenuIconBox(
  Stack(
    alignment: Alignment.center,
    children: [
      profileMenuSvg(AppAssets.menuCouponIcon, 18, 18),
      Positioned(
        left: 4.r,
        top: 4.r,
        child: profileMenuSvg(AppAssets.menuCouponDotIcon, 3.5, 3.5),
      ),
    ],
  ),
);

Widget buildProfileWalletIcon() => profileMenuIconBox(
  Stack(
    clipBehavior: Clip.none,
    alignment: Alignment.center,
    children: [
      profileMenuSvg(AppAssets.menuWalletIcon, 20, 15),
      Positioned(
        right: -2,
        top: 7.r,
        child: profileMenuSvg(AppAssets.menuWalletClaspIcon, 10, 8),
      ),
    ],
  ),
);

Widget buildProfilePrivacyIcon() => profileMenuIconBox(
  Stack(
    children: [
      Positioned(
        left: 1.r,
        top: 0.5.r,
        child: profileMenuSvg(AppAssets.menuPrivacyIcon, 14, 19),
      ),
      Positioned(
        right: 0,
        bottom: 0,
        child: SizedBox(
          width: 11.r,
          height: 11.r,
          child: const FittedBox(
            child: AppSearchIcon(colorFilter: profileMenuIconFilter),
          ),
        ),
      ),
    ],
  ),
);
