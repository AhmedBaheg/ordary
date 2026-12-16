import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import 'profile_menu_icon.dart';
import 'profile_menu_item_data.dart';
import 'profile_menu_section.dart';

/// Builds Programs and Help & Support menu sections for [ProfileMenuView].
List<Widget> buildSecondaryProfileSections(
  BuildContext context,
  AppLocalizations l10n,
  VoidCallback onInfoTap,
) {
  return [
    ProfileMenuSection(
      title: l10n.profileSectionPrograms,
      items: [
        ProfileMenuItemData(
          title: l10n.profileItemInvite,
          icon: const ProfileMenuIcon(fallbackIcon: Icons.group_outlined),
          onTap: () => context.push(Routes.referral),
        ),
        ProfileMenuItemData(
          title: l10n.profileItemDeliveryJoin,
          icon: const ProfileMenuIcon(
            fallbackIcon: Icons.person_add_alt_1_outlined,
          ),
          onTap: onInfoTap,
        ),
        ProfileMenuItemData(
          title: l10n.profileItemMerchantJoin,
          icon: const ProfileMenuIcon(svgPath: AppAssets.menuMerchantIcon),
          onTap: onInfoTap,
        ),
      ],
    ),
    ProfileMenuSection(
      title: l10n.profileSectionSupport,
      items: [
        ProfileMenuItemData(
          title: l10n.profileItemLiveChat,
          icon: const ProfileMenuIcon(svgPath: AppAssets.menuChatIcon),
          onTap: () => context.push(Routes.conversations),
        ),
        ProfileMenuItemData(
          title: l10n.profileSectionSupport,
          icon: const ProfileMenuIcon(
            svgPath: AppAssets.menuCircleIcon,
            innerSvgPath: AppAssets.menuQuestionMark,
          ),
          onTap: onInfoTap,
        ),
        ProfileMenuItemData(
          title: l10n.profileItemAbout,
          icon: const ProfileMenuIcon(
            svgPath: AppAssets.menuCircleIcon,
            innerSvgPath: AppAssets.menuInfoMark,
          ),
          onTap: onInfoTap,
        ),
        ProfileMenuItemData(
          title: l10n.profileItemTerms,
          icon: const ProfileMenuIcon(svgPath: AppAssets.menuTermsIcon),
          onTap: onInfoTap,
        ),
        ProfileMenuItemData(
          title: l10n.profileItemPrivacy,
          icon: const ProfileMenuIcon(kind: ProfileMenuIconKind.privacy),
          onTap: onInfoTap,
        ),
        ProfileMenuItemData(
          title: l10n.profileItemReturnPolicy,
          icon: const ProfileMenuIcon(svgPath: AppAssets.menuRefundIcon),
          onTap: onInfoTap,
        ),
      ],
    ),
  ];
}
