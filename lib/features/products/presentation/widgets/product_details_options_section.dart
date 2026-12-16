import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'product_option_tile.dart';

/// Displays selectable sizes or add-ons list on [ProductDetailsView].
class ProductDetailsOptionsSection extends StatelessWidget {
  const ProductDetailsOptionsSection({
    super.key,
    required this.title,
    required this.options,
    required this.isSelected,
    required this.onOptionTap,
    this.isAddon = false,
  });

  final String title;
  final List<String> options;
  final bool Function(int index) isSelected;
  final ValueChanged<int> onOptionTap;
  final bool isAddon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.titleSmall),
        SizedBox(height: AppDimensions.spacingXs),
        for (var i = 0; i < options.length; i++) ...[
          if (i > 0) SizedBox(height: 8.h),
          ProductOptionTile(
            label: options[i],
            isSelected: isSelected(i),
            isAddon: isAddon,
            onTap: () => onOptionTap(i),
          ),
        ],
      ],
    );
  }
}
