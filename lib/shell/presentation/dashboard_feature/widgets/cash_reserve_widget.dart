import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/dashboard_feature/dashboard_feature_bloc.dart';
import 'package:pocket_wallet/core/presentation/dashboard_feature/dashboard_feature_state.dart';

import '../../../utils/app_util.dart';
import '../../../utils/helpers/ui_helpers.dart';
import '../../widgets/common/empty_transaction_list_widget.dart';
import 'balance_summary_card.dart';
import 'transaction_item_card.dart';

/// The Cash Reserve content widget displaying the balance summary card,
/// an "ALL TRANSACTIONS" section header, and the transaction list.
class CashReserveWidget extends StatelessWidget {
  const CashReserveWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<DashboardFeatureBloc, DashboardFeatureState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: AppUtil.w(0.05)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BalanceSummaryCard(
                label: 'CASH RESERVE \u00b7 ALL TIME',
                balance: state.reserveBalance,
                isNetPositive: state.isReserveNetPositive,
                inAmount: state.reserveIn,
                outAmount: state.reserveOut,
                itemCount: state.reserveItemCount,
              ),
              UiHelpers.verticalSpace(0.025),
              Text(
                'ALL TRANSACTIONS',
                style: textTheme.labelLarge,
              ),
              UiHelpers.verticalSpace(0.015),
              Expanded(
                child: state.reserveTransactions.isEmpty
                    ? const EmptyTransactionListWidget(
                        message: 'No transactions in reserve',
                      )
                    : ListView.separated(
                        padding: EdgeInsets.only(bottom: AppUtil.h(0.1)),
                        itemCount: state.reserveTransactions.length,
                        separatorBuilder: (context, index) => UiHelpers.verticalSpace(0.01),
                        itemBuilder: (context, index) {
                          return TransactionItemCard(
                            transaction: state.reserveTransactions[index],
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
