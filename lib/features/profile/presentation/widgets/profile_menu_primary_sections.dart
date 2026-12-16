import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../language/presentation/widgets/language_bottom_sheet.dart';
import '../../domain/entities/profile_entity.dart';
import 'profile_menu_icon.dart';
import 'profile_menu_item_data.dart';
import 'profile_menu_section.dart';

/// Builds General and Promotional Activity menu sections for [ProfileMenuView].
List<Widget> buildPrimaryProfileSections(
  BuildContext context,
  AppLocalizations l10n,
  ProfileEntity? profile,
  VoidCallback onInfoTap,
) {
  final points = profile?.points ?? 0;
  final wallet = profile?.walletBalance ?? 54;

  return [
    ProfileMenuSection(
      title: l10n.profileSectionGeneral,
      items: [
        ProfileMenuItemData(
          title: l10n.profileItemAccount,
          icon: const ProfileMenuIcon(kind: ProfileMenuIconKind.user),
          onTap: () => context.push(Routes.profileSettings),
        ),
        ProfileMenuItemData(
          title: l10n.profileItemInterests,
          icon: const ProfileMenuIcon(kind: ProfileMenuIconKind.bag),
          onTap: onInfoTap,
        ),
        ProfileMenuItemData(
          title: l10n.profileItemAddresses,
          icon: const ProfileMenuIcon(svgPath: AppAssets.locationIcon),
          onTap: () => context.push(Routes.addresses),
        ),
        ProfileMenuItemData(
          title: l10n.profileItemLanguage,
          icon: const ProfileMenuIcon(
            svgPath: AppAssets.menuCircleIcon,
            innerSvgPath: AppAssets.menuGlobeIcon,
            innerSize: 18,
          ),
          onTap: () => LanguageBottomSheet.show(context),
        ),
      ],
    ),
    ProfileMenuSection(
      title: l10n.profileSectionPromo,
      items: [
        ProfileMenuItemData(
          title: l10n.profileItemCoupons,
          icon: const ProfileMenuIcon(kind: ProfileMenuIconKind.coupon),
          onTap: () => context.push(Routes.coupons),
        ),
        ProfileMenuItemData(
          title: l10n.profileItemPoints,
          icon: const ProfileMenuIcon(svgPath: AppAssets.menuPointsIcon),
          trailingBadge: l10n.profilePointsValue(points),
          onTap: () => context.push(Routes.points),
        ),
        ProfileMenuItemData(
          title: l10n.profileItemWallet,
          icon: const ProfileMenuIcon(kind: ProfileMenuIconKind.wallet),
          trailingBadge: l10n.profileWalletValue(wallet),
          onTap: () => context.push(Routes.wallet),
        ),
      ],
    ),
  ];
}
