import 'package:flutter/material.dart';
import 'package:pocket_wallet/core/presentation/dashboard_feature/dashboard_feature_state.dart';

import '../../../utils/app_util.dart';
import '../../../utils/helpers/ui_helpers.dart';

/// A segmented toggle with icons that switches between the Monthly
/// Expenses and Cash Reserve views.
class DashboardTabToggle extends StatelessWidget {
  const DashboardTabToggle({
    super.key,
    required this.selectedTab,
    required this.onChanged,
  });

  /// The currently selected dashboard tab.
  final DashboardTab selectedTab;

  /// Callback invoked when the user taps a tab.
  final ValueChanged<DashboardTab> onChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppUtil.radius(16)),
        border: Border.all(color: colorScheme.outline),
      ),
      padding: EdgeInsets.all(AppUtil.sp(4)),
      child: Row(
        children: [
          _TabSegment(
            icon: Icons.calendar_month_outlined,
            label: 'Monthly',
            isSelected: selectedTab == DashboardTab.monthly,
            onTap: () => onChanged(DashboardTab.monthly),
          ),
          _TabSegment(
            icon: Icons.savings_outlined,
            label: 'Reserve',
            isSelected: selectedTab == DashboardTab.reserve,
            onTap: () => onChanged(DashboardTab.reserve),
          ),
        ],
      ),
    );
  }
}

class _TabSegment extends StatelessWidget {
  const _TabSegment({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          padding: EdgeInsets.symmetric(vertical: AppUtil.sp(14)),
          decoration: BoxDecoration(
            color: isSelected ? colorScheme.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(AppUtil.radius(12)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: AppUtil.sp(18),
                color: isSelected
                    ? colorScheme.onPrimary
                    : colorScheme.onSurfaceVariant,
              ),
              UiHelpers.horizontalSpace(0.015),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: (isSelected
                        ? textTheme.titleSmall
                        : textTheme.bodyMedium)!
                    .copyWith(
                  color: isSelected
                      ? colorScheme.onPrimary
                      : colorScheme.onSurfaceVariant,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
                child: Text(label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
