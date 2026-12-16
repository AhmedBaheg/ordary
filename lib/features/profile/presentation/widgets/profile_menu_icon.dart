import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import 'profile_menu_composite_icons.dart';

enum ProfileMenuIconKind { standard, user, bag, coupon, wallet, privacy }

/// Leading icon renderer for profile menu rows supporting SVG & composite icons.
class ProfileMenuIcon extends StatelessWidget {
  const ProfileMenuIcon({
    super.key,
    this.kind = ProfileMenuIconKind.standard,
    this.svgPath,
    this.innerSvgPath,
    this.innerSize,
    this.fallbackIcon,
  });

  final ProfileMenuIconKind kind;
  final String? svgPath;
  final String? innerSvgPath;
  final double? innerSize;
  final IconData? fallbackIcon;

  @override
  Widget build(BuildContext context) {
    return switch (kind) {
      ProfileMenuIconKind.user => buildProfileUserIcon(),
      ProfileMenuIconKind.bag => buildProfileBagIcon(),
      ProfileMenuIconKind.coupon => buildProfileCouponIcon(),
      ProfileMenuIconKind.wallet => buildProfileWalletIcon(),
      ProfileMenuIconKind.privacy => buildProfilePrivacyIcon(),
      ProfileMenuIconKind.standard => _standardIcon(),
    };
  }

  Widget _standardIcon() {
    if (innerSvgPath != null && svgPath != null) {
      final inner = innerSize ?? 8;
      return profileMenuIconBox(
        Stack(
          alignment: Alignment.center,
          children: [
            profileMenuSvg(svgPath!, 18, 18),
            profileMenuSvg(innerSvgPath!, inner, innerSize ?? 11),
          ],
        ),
      );
    }
    if (svgPath != null) return profileMenuSvg(svgPath!, 18, 18);
    return Icon(
      fallbackIcon ?? Icons.circle,
      size: 19.r,
      color: AppColors.textMuted,
    );
  }
}
