import 'package:flutter/material.dart';
import 'package:pocket_wallet/shell/utils/helpers/currency_formatter.dart';

import '../../../utils/app_util.dart';
import '../../../utils/helpers/ui_helpers.dart';

/// A purple gradient card displaying the financial summary (balance,
/// net-positive indicator, IN / OUT / ITEMS stats).
///
/// Used for both Monthly Expenses and Cash Reserve views.
/// Optionally shows a transfer button when [onTransferPressed] is provided.
class BalanceSummaryCard extends StatelessWidget {
  const BalanceSummaryCard({
    super.key,
    required this.label,
    required this.balance,
    required this.isNetPositive,
    required this.inAmount,
    required this.outAmount,
    required this.itemCount,
    this.onTransferPressed,
  });

  /// The descriptive label (e.g. "BALANCE · JULY 2026" or "CASH RESERVE · ALL TIME").
  final String label;

  /// The main balance amount to display.
  final double balance;

  /// Whether the balance is net positive.
  final bool isNetPositive;

  /// The total incoming amount.
  final double inAmount;

  /// The total outgoing amount.
  final double outAmount;

  /// The total number of items/transactions.
  final int itemCount;

  /// Optional callback for a transfer-to-reserve action button.
  /// When provided, a small transfer button is shown on the card.
  final VoidCallback? onTransferPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppUtil.sp(20)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppUtil.radius(20)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.secondary,
            colorScheme.primary.withAlpha(200),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  label,
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onPrimary.withAlpha(180),
                  ),
                ),
              ),
              if (onTransferPressed != null) _TransferButton(onPressed: onTransferPressed!),
            ],
          ),
          UiHelpers.verticalSpace(0.01),
          Text(
            balance.toCurrency(),
            style: textTheme.headlineMedium?.copyWith(
              color: colorScheme.onPrimary,
            ),
          ),
          UiHelpers.verticalSpace(0.005),
          _NetIndicator(isPositive: isNetPositive),
          UiHelpers.verticalSpace(0.025),
          _StatsRow(
            inAmount: inAmount,
            outAmount: outAmount,
            itemCount: itemCount,
          ),
        ],
      ),
    );
  }
}

class _TransferButton extends StatelessWidget {
  const _TransferButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: colorScheme.onPrimary.withAlpha(25),
      borderRadius: BorderRadius.circular(AppUtil.radius(8)),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppUtil.radius(8)),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppUtil.sp(10),
            vertical: AppUtil.sp(6),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.swap_horiz_rounded,
                color: colorScheme.onPrimary.withAlpha(220),
                size: AppUtil.sp(16),
              ),
              UiHelpers.horizontalSpace(0.01),
              Text(
                'To Reserve',
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onPrimary.withAlpha(220),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NetIndicator extends StatelessWidget {
  const _NetIndicator({required this.isPositive});

  final bool isPositive;

  @override
  Widget build(BuildContext context) {
    final color = isPositive
        ? Theme.of(context).colorScheme.tertiary
        : Theme.of(context).colorScheme.error;

    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Text(
          isPositive ? '▲' : '▼',
          style: textTheme.labelMedium?.copyWith(
            color: color,
          ),
        ),
        UiHelpers.horizontalSpace(0.01),
        Text(
          isPositive ? 'Net positive' : 'Net negative',
          style: textTheme.labelMedium?.copyWith(
            color: color,
          ),
        ),
      ],
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({
    required this.inAmount,
    required this.outAmount,
    required this.itemCount,
  });

  final double inAmount;
  final double outAmount;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        _StatItem(
          label: 'IN',
          value: inAmount.toSignedCurrency(),
          color: colorScheme.tertiary,
        ),
        UiHelpers.horizontalSpace(0.06),
        _StatItem(
          label: 'OUT',
          value: '-${outAmount.toCurrency()}',
          color: colorScheme.error,
        ),
        UiHelpers.horizontalSpace(0.06),
        _StatItem(
          label: 'ITEMS',
          value: itemCount.toString(),
          color: colorScheme.onPrimary,
        ),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.onPrimary.withAlpha(130),
          ),
        ),
        UiHelpers.verticalSpace(0.003),
        Text(
          value,
          style: textTheme.labelLarge?.copyWith(
            color: color,
          ),
        ),
      ],
    );
  }
}
