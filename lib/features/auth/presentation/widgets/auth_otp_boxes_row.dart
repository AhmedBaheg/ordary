import 'package:flutter/material.dart';

import 'auth_otp_box.dart';

/// Fixed LTR 4-digit OTP box row inside [AuthOtpForm].
class AuthOtpBoxesRow extends StatelessWidget {
  const AuthOtpBoxesRow({
    super.key,
    required this.controllers,
    required this.focusNodes,
    required this.onDigitChanged,
  });

  final List<TextEditingController> controllers;
  final List<FocusNode> focusNodes;
  final void Function(int index, String value) onDigitChanged;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(controllers.length, (index) {
          return AuthOtpBox(
            controller: controllers[index],
            focusNode: focusNodes[index],
            onChanged: (value) => onDigitChanged(index, value),
          );
        }),
      ),
    );
  }
}
