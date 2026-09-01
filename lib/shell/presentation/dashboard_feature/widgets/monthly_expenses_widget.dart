import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/dashboard_feature/dashboard_feature_bloc.dart';
import 'package:pocket_wallet/core/presentation/dashboard_feature/dashboard_feature_event.dart';
import 'package:pocket_wallet/core/presentation/dashboard_feature/dashboard_feature_state.dart';

import '../../../utils/app_util.dart';
import '../../../utils/helpers/ui_helpers.dart';
import '../../widgets/common/empty_transaction_list_widget.dart';
import 'balance_summary_card.dart';
import 'month_picker_row.dart';
import 'transaction_item_card.dart';

/// The Monthly Expenses content widget displaying the balance summary card
/// with a transfer-to-reserve button, a month picker, and the transaction list.
class MonthlyExpensesWidget extends StatelessWidget {
  const MonthlyExpensesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardFeatureBloc, DashboardFeatureState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: AppUtil.w(0.05)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BalanceSummaryCard(
                label: 'BALANCE \u00b7 ${state.monthYearLabel.toUpperCase()}',
                balance: state.monthlyBalance,
                isNetPositive: state.isMonthlyNetPositive,
                inAmount: state.monthlyIn,
                outAmount: state.monthlyOut,
                itemCount: state.monthlyItemCount,
                onTransferPressed: () => context
                        .read<DashboardFeatureBloc>()
                        .add(TransferToReserveEvent()),
              ),
              UiHelpers.verticalSpace(0.02),
              MonthPickerRow(monthYearLabel: state.monthYearLabel),
              UiHelpers.verticalSpace(0.015),
              Expanded(
                child: state.monthlyTransactions.isEmpty
                    ? const EmptyTransactionListWidget(
                        message: 'No transactions this month',
                      )
                    : ListView.separated(
                        padding: EdgeInsets.only(bottom: AppUtil.h(0.1)),
                        itemCount: state.monthlyTransactions.length,
                        separatorBuilder: (context, index) => UiHelpers.verticalSpace(0.01),
                        itemBuilder: (context, index) {
                          return TransactionItemCard(
                            transaction: state.monthlyTransactions[index],
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}