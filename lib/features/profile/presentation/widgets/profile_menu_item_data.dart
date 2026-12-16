import 'package:flutter/material.dart';

import 'profile_menu_icon.dart';

/// Immutable row descriptor for [ProfileMenuSection].
class ProfileMenuItemData {
  const ProfileMenuItemData({
    required this.title,
    required this.icon,
    required this.onTap,
    this.trailingBadge,
  });

  final String title;
  final ProfileMenuIcon icon;
  final VoidCallback onTap;
  final String? trailingBadge;
}
