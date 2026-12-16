import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_text_field.dart';

/// Password input field managing local visibility toggle state.
class AuthPasswordField extends StatefulWidget {
  const AuthPasswordField({
    super.key,
    required this.controller,
    required this.labelText,
    this.hintText,
    this.labelStyle,
    this.isCompact = false,
    this.validator,
    this.textInputAction,
  });

  final TextEditingController controller;
  final String labelText;
  final String? hintText;
  final TextStyle? labelStyle;
  final bool isCompact;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;

  @override
  State<AuthPasswordField> createState() => _AuthPasswordFieldState();
}

class _AuthPasswordFieldState extends State<AuthPasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: widget.controller,
      labelText: widget.labelText,
      labelStyle: widget.labelStyle,
      hintText: widget.hintText,
      isCompact: widget.isCompact,
      obscureText: _obscureText,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      suffixIcon: IconButton(
        onPressed: () => setState(() => _obscureText = !_obscureText),
        icon: _obscureText
            ? SvgPicture.asset(AppAssets.eyeIcon, width: 22.w, height: 22.w)
            : Icon(
                Icons.visibility_off_outlined,
                size: 20.w,
                color: AppColors.textMuted,
              ),
      ),
    );
  }
}
