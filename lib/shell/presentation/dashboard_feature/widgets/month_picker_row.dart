import 'package:flutter/material.dart';

import '../../../utils/app_util.dart';
import '../../../utils/helpers/ui_helpers.dart';

/// A row displaying a calendar icon, the selected month/year label,
/// and a dropdown chevron.
class MonthPickerRow extends StatelessWidget {
  const MonthPickerRow({
    super.key,
    required this.monthYearLabel,
  });

  /// The formatted month/year string to display (e.g. "July 2026").
  final String monthYearLabel;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppUtil.sp(16),
        vertical: AppUtil.sp(14),
      ),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppUtil.radius(14)),
        border: Border.all(color: colorScheme.outline.withAlpha(80)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.calendar_month_outlined,
            color: colorScheme.onSurfaceVariant,
            size: AppUtil.sp(20),
          ),
          UiHelpers.horizontalSpace(0.025),
          Expanded(
            child: Text(
              monthYearLabel,
              style: textTheme.titleMedium,
            ),
          ),
          Icon(
            Icons.keyboard_arrow_down_rounded,
            color: colorScheme.onSurfaceVariant,
            size: AppUtil.sp(24),
          ),
        ],
      ),
    );
  }
}
