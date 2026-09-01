import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pocket_wallet/shell/utils/app_colors.dart';
import 'package:pocket_wallet/shell/utils/app_util.dart';
import 'package:pocket_wallet/shell/utils/helpers/ui_helpers.dart';

class TransactionPreviewCard extends StatelessWidget {
  final bool isExpense;
  final String amountText;
  final String descriptionText;

  const TransactionPreviewCard({
    super.key,
    required this.isExpense,
    required this.amountText,
    required this.descriptionText,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = isExpense ? AppColors.expenseText : AppColors.incomeText;
    final containerColor = isExpense ? AppColors.expenseContainer : AppColors.incomeContainer;
    final sign = isExpense ? '-' : '+';
    
    return Container(
      padding: EdgeInsets.all(AppUtil.sp(16)),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppUtil.radius(16)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(AppUtil.sp(8)),
            decoration: BoxDecoration(
              color: containerColor,
              borderRadius: BorderRadius.circular(AppUtil.radius(12)),
            ),
            child: Icon(
              isExpense ? Icons.arrow_upward : Icons.arrow_downward,
              color: color,
              size: AppUtil.sp(20),
            ),
          ),
          UiHelpers.horizontalSpace(0.03),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  descriptionText,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                UiHelpers.verticalSpace(0.005),
                Text(
                  '${DateFormat('MMM dd').format(DateTime.now())} - ${isExpense ? 'Expense' : 'Income'}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          UiHelpers.horizontalSpace(0.02),
          Text(
            '$sign\$$amountText',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
