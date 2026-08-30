import 'package:flutter/material.dart';

import '../../../utils/app_util.dart';

/// A generic pill-shaped segmented toggle widget.
///
/// Displays a row of selectable segments where only one can be active at a time.
/// The selected segment is highlighted with the primary color, while unselected
/// segments appear transparent with muted text.
class SegmentedToggle extends StatelessWidget {
  const SegmentedToggle({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
  });

  /// The text labels for each segment.
  final List<String> labels;

  /// The index of the currently selected segment.
  final int selectedIndex;

  /// Callback invoked when a segment is tapped, providing the tapped index.
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppUtil.radius(16)),
        border: Border.all(color: colorScheme.outline),
      ),
      padding: EdgeInsets.all(AppUtil.sp(4)),
      child: Row(
        children: List.generate(labels.length, (index) {
          final isSelected = index == selectedIndex;

          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                padding: EdgeInsets.symmetric(vertical: AppUtil.sp(14)),
                decoration: BoxDecoration(
                  color:
                      isSelected ? colorScheme.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppUtil.radius(12)),
                ),
                child: Center(
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: (isSelected
                            ? textTheme.titleSmall
                            : textTheme.bodyMedium)!
                        .copyWith(
                      color: isSelected
                          ? colorScheme.onPrimary
                          : colorScheme.onSurfaceVariant,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                    child: Text(labels[index]),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
