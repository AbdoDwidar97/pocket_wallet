import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:pocket_wallet/core/models/user_model.dart';
import 'package:pocket_wallet/core/navigation/arguments/info_and_error_popup_args.dart';
import 'package:pocket_wallet/core/navigation/enums/app_popup_enum.dart';
import 'package:pocket_wallet/core/navigation/enums/app_route_enum.dart';
import 'package:pocket_wallet/core/navigation/arguments/add_expense_screen_args.dart';
import 'package:pocket_wallet/core/models/expense_type.dart';
import 'package:pocket_wallet/core/models/expense_model.dart';
import 'package:pocket_wallet/core/presentation/base_bloc/base_bloc.dart';
import 'package:pocket_wallet/core/auth_manager/auth_manager.dart';
import 'package:pocket_wallet/core/repositories/expense_repo.dart';
import '../../../main.dart';
import 'dashboard_feature_event.dart';
import 'dashboard_feature_state.dart';

class DashboardFeatureBloc
    extends BaseBloc<DashboardFeatureEvent, DashboardFeatureState>
{
  final _authManager = sLocator.get<AuthManager>();
  final _expenseRepo = sLocator.get<ExpenseRepo>();

  DashboardFeatureBloc() : super(const DashboardFeatureState()) {
    on<InitDashboardEvent>(_onInit);
    on<SwitchDashboardTabEvent>(_onSwitchTab);
    on<TransferToReserveEvent>(_onTransferToReserve);
    on<AddExpenseClickedEvent>(_onAddExpenseClicked);
  }

  Future<void> _onInit(
    InitDashboardEvent event,
    Emitter<DashboardFeatureState> emit,
  ) async {

    emit(state.copyWith(isLoading: true));

    final defaultTab = event.permissions.contains(Permission.monthlyExpenses)
        ? DashboardTab.monthly
        : DashboardTab.reserve;

    List<ExpenseModel> monthlyTransactions = [];
    double monthlyIn = 0;
    double monthlyOut = 0;
    
    List<ExpenseModel> reserveTransactions = [];
    double reserveIn = 0;
    double reserveOut = 0;

    if (event.permissions.contains(Permission.monthlyExpenses)) {
      final monthlyResult = await _expenseRepo.getExpenses(ExpenseType.monthExpense);
      monthlyResult.when(
        onSuccess: (data) {
          monthlyTransactions = data;
          for (var item in data) {
            if (item.amount >= 0) {
              monthlyIn += item.amount;
            } else {
              monthlyOut += item.amount.abs();
            }
          }
        },
        onFailure: (message) {},
      );
    }

    if (event.permissions.contains(Permission.cashReserve)) {
      final reserveResult = await _expenseRepo.getExpenses(ExpenseType.cashReserve);
      reserveResult.when(
        onSuccess: (data) {
          reserveTransactions = data;
          for (var item in data) {
            if (item.amount >= 0) {
              reserveIn += item.amount;
            } else {
              reserveOut += item.amount.abs();
            }
          }
        },
        onFailure: (message) {},
      );
    }

    emit(state.copyWith(
      userFirstName: _authManager.authenticatedUser.firstName,
      permissions: event.permissions,
      selectedTab: defaultTab,
      monthlyBalance: monthlyIn - monthlyOut,
      monthlyIn: monthlyIn,
      monthlyOut: monthlyOut,
      monthlyItemCount: monthlyTransactions.length,
      selectedMonth: DateFormat('MMMM').format(DateTime.now()),
      selectedYear: DateTime.now().year,
      monthlyTransactions: monthlyTransactions,
      reserveBalance: reserveIn - reserveOut,
      reserveIn: reserveIn,
      reserveOut: reserveOut,
      reserveItemCount: reserveTransactions.length,
      reserveTransactions: reserveTransactions,
      isLoading: false,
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
  ) async
  {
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

    emit(state.copyWith(isLoading: true));

    final monthlyExpense = ExpenseModel(
      amount: -transferAmount,
      date: DateTime.now(),
      description: 'Transferred to cash reserve',
      expenseType: ExpenseType.monthExpense,
      mainAccountId: _authManager.authenticatedUser.mainAccountID,
      userId: _authManager.authenticatedUser.id,
      userName: "${_authManager.authenticatedUser.firstName} ${_authManager.authenticatedUser.lastName}",
    );

    var monthlyExpenseTransaction = await _expenseRepo.saveExpense(monthlyExpense);

    await monthlyExpenseTransaction.when(
        onSuccess: (monthlyExpenseTransId) async {
          final reserveExpense = ExpenseModel(
            amount: transferAmount,
            date: DateTime.now(),
            description: 'Transferred from monthly expenses',
            expenseType: ExpenseType.cashReserve,
            mainAccountId: _authManager.authenticatedUser.mainAccountID,
            userId: _authManager.authenticatedUser.id,
            userName: "${_authManager.authenticatedUser.firstName} ${_authManager.authenticatedUser.lastName}",
          );

          var reserveExpenseTransaction = await _expenseRepo.saveExpense(reserveExpense);

          await reserveExpenseTransaction.when(
            onSuccess: (reserveExpenseTransId) async {
              emit(state.copyWith(isLoading: false));

              await navigationManager.showPopup(
                popup: AppPopupEnum.infoAndError,
                arguments: const InfoAndErrorPopupArgs(
                  title: 'Transfer to Reserve',
                  message: 'Transfer Successful!',
                  type: PopupType.info,
                ),
              );
              add(InitDashboardEvent(state.permissions));
            },
            onFailure: (error) async {
              await _expenseRepo.deleteExpense(monthlyExpenseTransId, ExpenseType.monthExpense);
              emit(state.copyWith(isLoading: false));
              handleError(error);
            },
          );
        },
        onFailure: (error) async {
          emit(state.copyWith(isLoading: false));
          handleError(error);
        }
    );
  }

  Future<void> _onAddExpenseClicked(
    AddExpenseClickedEvent event,
    Emitter<DashboardFeatureState> emit,
  ) async
  {
    final balance = state.selectedTab == DashboardTab.monthly
        ? state.monthlyBalance
        : state.reserveBalance;

    var actionTaken = await navigationManager.push(
      AppRouteEnum.addExpense,
      arguments: AddExpenseScreenArgs(
        expenseType: (state.selectedTab == DashboardTab.monthly) ?
          ExpenseType.monthExpense :
          ExpenseType.cashReserve,
        balance: balance,
      ),
    );

    if (actionTaken == true) {
      add(InitDashboardEvent(state.permissions));
    }
  }
}
