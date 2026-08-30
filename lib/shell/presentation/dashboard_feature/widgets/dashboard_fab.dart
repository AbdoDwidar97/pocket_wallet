import 'package:flutter/material.dart';

import '../../../utils/app_util.dart';

/// A purple floating action button with a "+" icon for adding
/// new transactions.
class DashboardFab extends StatelessWidget {
  const DashboardFab({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return FloatingActionButton(
      onPressed: () {
        // TODO: Navigate to add transaction screen
      },
      backgroundColor: colorScheme.primary,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppUtil.radius(16)),
      ),
      child: Icon(
        Icons.add,
        color: colorScheme.onPrimary,
        size: AppUtil.sp(22),
      ),
    );
  }
}
