import 'package:flutter/material.dart';

import '../../../utils/app_util.dart';
import '../../../utils/helpers/ui_helpers.dart';

class EmptyTransactionListWidget extends StatelessWidget {
  final String message;
  final IconData icon;

  const EmptyTransactionListWidget({
    super.key,
    this.message = 'No transactions yet',
    this.icon = Icons.receipt_long_outlined,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(AppUtil.w(0.06)),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: AppUtil.w(0.15),
              color: colorScheme.onSurfaceVariant.withAlpha(128),
            ),
          ),
          UiHelpers.verticalSpace(0.02),
          Text(
            message,
            style: textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
