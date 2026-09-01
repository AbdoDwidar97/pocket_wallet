import 'package:flutter/material.dart';
import 'package:pocket_wallet/core/models/expense_model.dart';
import 'package:pocket_wallet/shell/utils/helpers/currency_formatter.dart';
import 'package:intl/intl.dart';

import '../../../utils/app_util.dart';
import '../../../utils/helpers/ui_helpers.dart';

/// A single transaction row displaying an icon, title, date/category,
/// and the transaction amount with color-coded sign.
class TransactionItemCard extends StatelessWidget {
  const TransactionItemCard({
    super.key,
    required this.transaction,
  });

  /// The transaction data to display.
  final ExpenseModel transaction;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final isExpense = transaction.amount < 0;
    final iconColor = isExpense ? colorScheme.error : colorScheme.tertiary;
    final iconBgColor =
        isExpense ? colorScheme.errorContainer : colorScheme.primaryContainer;
    final amountColor = isExpense ? colorScheme.error : colorScheme.tertiary;
    final amountText = isExpense
        ? '-${transaction.amount.abs().toCurrency()}'
        : '+${transaction.amount.abs().toCurrency()}';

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
          _TransactionIcon(
            isExpense: isExpense,
            iconColor: iconColor,
            backgroundColor: iconBgColor,
          ),
          UiHelpers.horizontalSpace(0.03),
          Expanded(
            child: _TransactionDetails(
              title: transaction.description,
              subtitle: '${DateFormat('MMM d').format(transaction.date)} · ${transaction.userName}',
            ),
          ),
          Text(
            amountText,
            style: textTheme.titleSmall?.copyWith(
              color: amountColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _TransactionIcon extends StatelessWidget {
  const _TransactionIcon({
    required this.isExpense,
    required this.iconColor,
    required this.backgroundColor,
  });

  final bool isExpense;
  final Color iconColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppUtil.sp(40),
      height: AppUtil.sp(40),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppUtil.radius(12)),
      ),
      child: Icon(
        isExpense ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
        color: iconColor,
        size: AppUtil.sp(20),
      ),
    );
  }
}

class _TransactionDetails extends StatelessWidget {
  const _TransactionDetails({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.titleSmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        UiHelpers.verticalSpace(0.003),
        Text(
          subtitle,
          style: textTheme.labelMedium,
        ),
      ],
    );
  }
}
