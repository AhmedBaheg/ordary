import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_dimensions.dart';
import 'app_filter_chip_item.dart';

/// Shared horizontal row of selectable filter chips.
class AppFilterChips extends StatelessWidget {
  const AppFilterChips({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
    this.chipHeight,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final double? chipHeight;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < labels.length; i++) ...[
          if (i > 0) SizedBox(width: 8.w),
          Expanded(
            child: AppFilterChipItem(
              label: labels[i],
              isSelected: i == selectedIndex,
              height: chipHeight ?? AppDimensions.productsChipHeight,
              onTap: () => onSelected(i),
            ),
          ),
        ],
      ],
    );
  }
}
