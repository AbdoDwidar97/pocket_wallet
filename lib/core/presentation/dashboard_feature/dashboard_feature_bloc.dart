import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/models/user_model.dart';
import 'package:pocket_wallet/core/navigation/arguments/info_and_error_popup_args.dart';
import 'package:pocket_wallet/core/navigation/enums/app_popup_enum.dart';
import 'package:pocket_wallet/core/navigation/enums/app_route_enum.dart';
import 'package:pocket_wallet/core/navigation/arguments/add_expense_screen_args.dart';
import 'package:pocket_wallet/core/models/expense_type.dart';
import 'package:pocket_wallet/core/presentation/base_bloc/base_bloc.dart';
import 'package:pocket_wallet/core/auth_manager/auth_manager.dart';
import '../../../main.dart';
import 'dashboard_feature_event.dart';
import 'dashboard_feature_state.dart';

class DashboardFeatureBloc
    extends BaseBloc<DashboardFeatureEvent, DashboardFeatureState> {
  DashboardFeatureBloc() : super(const DashboardFeatureState()) {
    on<InitDashboardEvent>(_onInit);
    on<SwitchDashboardTabEvent>(_onSwitchTab);
    on<TransferToReserveEvent>(_onTransferToReserve);
    on<AddExpenseClickedEvent>(_onAddExpenseClicked);
  }

  void _onInit(
    InitDashboardEvent event,
    Emitter<DashboardFeatureState> emit,
  ) {
    final authManager = sLocator.get<AuthManager>();
    
    final defaultTab = event.permissions.contains(Permission.monthlyExpenses)
        ? DashboardTab.monthly
        : DashboardTab.reserve;

    emit(state.copyWith(
      userFirstName: authManager.authenticatedUser.firstName,
      permissions: event.permissions,
      selectedTab: defaultTab,
      monthlyBalance: 2793.51,
      monthlyIn: 3350.00,
      monthlyOut: 556.49,
      monthlyItemCount: 8,
      selectedMonth: 'July',
      selectedYear: 2026,
      monthlyTransactions: const [
        TransactionItem(
          title: 'Weekly groceries',
          date: 'Jul 28',
          category: 'Food',
          amount: 85.50,
          isExpense: true,
        ),
        TransactionItem(
          title: 'Subway monthly pass',
          date: 'Jul 27',
          category: 'Transport',
          amount: 12.00,
          isExpense: true,
        ),
        TransactionItem(
          title: 'July salary',
          date: 'Jul 25',
          category: 'Income',
          amount: 3200.00,
          isExpense: false,
        ),
        TransactionItem(
          title: 'Streaming services',
          date: 'Jul 22',
          category: 'Entertainment',
          amount: 9.99,
          isExpense: true,
        ),
        TransactionItem(
          title: 'Electric bill',
          date: 'Jul 20',
          category: 'Bills',
          amount: 145.00,
          isExpense: true,
        ),
      ],
      reserveBalance: 1520.00,
      reserveIn: 1800.00,
      reserveOut: 280.00,
      reserveItemCount: 5,
      reserveTransactions: const [
        TransactionItem(
          title: 'Emergency fund deposit',
          date: 'Jul 1',
          category: 'Savings',
          amount: 500.00,
          isExpense: false,
        ),
        TransactionItem(
          title: 'Car repair',
          date: 'Jun 15',
          category: 'Other',
          amount: 200.00,
          isExpense: true,
        ),
        TransactionItem(
          title: 'Reserve top-up',
          date: 'Jun 1',
          category: 'Savings',
          amount: 300.00,
          isExpense: false,
        ),
        TransactionItem(
          title: 'Replacement tools',
          date: 'May 20',
          category: 'Shopping',
          amount: 80.00,
          isExpense: true,
        ),
        TransactionItem(
          title: 'Initial reserve',
          date: 'May 1',
          category: 'Savings',
          amount: 1000.00,
          isExpense: false,
        ),
      ],
    ));
  }

  void _onSwitchTab(
    SwitchDashboardTabEvent event,
    Emitter<DashboardFeatureState> emit,
  ) {
    emit(state.copyWith(selectedTab: event.tab));
  }

  Future<void> _onTransferToReserve(
    TransferToReserveEvent event,
    Emitter<DashboardFeatureState> emit,
  ) async {
    if (state.monthlyBalance <= 0) return;

    final isConfirmed = await navigationManager.showPopup(
      popup: AppPopupEnum.infoAndError,
      arguments: const InfoAndErrorPopupArgs(
        title: 'Transfer to Reserve',
        message: 'The whole balance will be transferred to your cash reserve. Are you sure?',
        type: PopupType.question,
      ),
    );

    if (isConfirmed != true) return;

    final transferAmount = state.monthlyBalance;

    emit(state.copyWith(
      reserveBalance: state.reserveBalance + transferAmount,
      reserveIn: state.reserveIn + transferAmount,
      reserveItemCount: state.reserveItemCount + 1,
      monthlyBalance: 0,
      monthlyOut: state.monthlyOut + transferAmount,
    ));
  }

  void _onAddExpenseClicked(
    AddExpenseClickedEvent event,
    Emitter<DashboardFeatureState> emit,
  ) {
    navigationManager.push(
      AppRouteEnum.addExpense,
      arguments: AddExpenseScreenArgs(
        expenseType: (state.selectedTab == DashboardTab.monthly) ?
          ExpenseType.monthExpense :
          ExpenseType.cashReserve,
      ),
    );
  }
}
