import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Centralized ScreenUtil configuration matching the Figma design frame.
abstract final class ScreenUtilConfig {
  static const Size designSize = Size(390, 844);

  static Widget init({
    required Widget Function(BuildContext, Widget?) builder,
  }) {
    return ScreenUtilInit(
      designSize: designSize,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: builder,
    );
  }
}
