import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import 'auth_avatar_header.dart';

/// Shared scrollable scaffold with optional centered red avatar header.
class AuthScrollScaffold extends StatelessWidget {
  const AuthScrollScaffold({
    super.key,
    required this.child,
    this.topSpacing,
    this.avatarBottomSpacing,
    this.useTallAvatar = false,
  });

  final Widget child;
  final double? topSpacing;
  final double? avatarBottomSpacing;
  final bool useTallAvatar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.formPaddingHorizontal,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: topSpacing ?? AppDimensions.spacingTopAuth),
              AuthAvatarHeader(useTallBody: useTallAvatar),
              SizedBox(height: avatarBottomSpacing ?? AppDimensions.spacingXs),
              child,
              SizedBox(height: AppDimensions.spacingLg),
            ],
          ),
        ),
      ),
    );
  }
}
