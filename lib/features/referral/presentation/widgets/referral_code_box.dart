import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Dashed-border referral code container with inline copy CTA.
class ReferralCodeBox extends StatelessWidget {
  const ReferralCodeBox({
    super.key,
    required this.code,
    required this.onCopyTap,
  });

  final String code;
  final VoidCallback onCopyTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.referralPersonalCodeLabel, style: AppTextStyles.caption),
        SizedBox(height: AppDimensions.spacingXs),
        CustomPaint(
          foregroundPainter: _DashedRoundedPainter(
            color: AppColors.primary,
            radius: AppDimensions.radiusLg,
          ),
          child: Container(
            height: AppDimensions.referralCodeBoxHeight,
            padding: EdgeInsets.symmetric(horizontal: AppDimensions.spacingSm),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      code,
                      textDirection: TextDirection.ltr,
                      style: AppTextStyles.titleLarge,
                    ),
                  ),
                ),
                SizedBox(
                  width: AppDimensions.referralCopyWidth,
                  height: AppDimensions.referralCopyHeight,
                  child: ElevatedButton(
                    onPressed: onCopyTap,
                    child: Text(
                      l10n.referralCopyAction,
                      style: AppTextStyles.buttonCompact,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _DashedRoundedPainter extends CustomPainter {
  const _DashedRoundedPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);
    for (final metric in path.computeMetrics()) {
      for (double dist = 0; dist < metric.length; dist += 12) {
        final end = (dist + 6).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(dist, end), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRoundedPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}
