import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/models/expense_model.dart';
import 'package:pocket_wallet/core/navigation/arguments/info_and_error_popup_args.dart';
import 'package:pocket_wallet/core/navigation/enums/app_popup_enum.dart';
import 'package:pocket_wallet/core/presentation/base_bloc/base_bloc.dart';
import 'package:pocket_wallet/core/repositories/expense_repo.dart';
import '../../../main.dart';
import 'add_expense_feature_event.dart';
import 'add_expense_feature_state.dart';

class AddExpenseFeatureBloc extends BaseBloc<AddExpenseFeatureEvent, AddExpenseFeatureState> {
  final ExpenseRepo _expenseRepo;

  AddExpenseFeatureBloc() : _expenseRepo = sLocator.get<ExpenseRepo>(),
        super(AddExpenseFeatureState()) {
    on<InitEvent>(_onInit);
    on<SaveTransactionEvent>(_onSaveTransaction);
    on<ChangeTransactionTypeEvent>(_onChangeTransactionType);
  }

  void _onInit(InitEvent event, Emitter<AddExpenseFeatureState> emit) {
    emit(state.copyWith(
      expenseType: event.expenseType,
      balance: event.balance,
    ));
  }

  void _onChangeTransactionType(
    ChangeTransactionTypeEvent event,
    Emitter<AddExpenseFeatureState> emit,
  ) {
    emit(state.copyWith(transactionTypeIndex: event.index));
  }

  Future<void> _onSaveTransaction(
    SaveTransactionEvent event,
    Emitter<AddExpenseFeatureState> emit,
  ) async {
    if (state.expenseType == null) return;

    if (event.amount <= 0) {
      handleError("Amount must be greater than 0");
      return;
    }

    final isExpense = state.transactionTypeIndex == 0;

    if (isExpense && event.amount > (state.balance)) {
      await navigationManager.showPopup(
          popup: AppPopupEnum.infoAndError,
          arguments: const InfoAndErrorPopupArgs(
              title: 'Error',
              message: 'Amount exceeds the current balance.',
              type: PopupType.error,
          )
      );
      return;
    }

    emit(state.copyWith(isLoading: true));

    final signedAmount = isExpense ? -event.amount : event.amount;

    final expense = ExpenseModel(
      amount: signedAmount,
      date: DateTime.now(), // Today's date
      description: event.description,
      expenseType: state.expenseType!,
      // these will be populated by Repo implementation
      mainAccountId: '',
      userId: '',
      userName: '',
    );

    final result = await _expenseRepo.saveExpense(expense);

    emit(state.copyWith(isLoading: false));

    result.when(
      onSuccess: (_) async{
        await navigationManager.showPopup(
            popup: AppPopupEnum.infoAndError,
            arguments: InfoAndErrorPopupArgs(
                title: 'Add New Expense',
                message: 'Expense Added successfully!',
                type: PopupType.info
            ));
        navigationManager.pop(true);
      },
      onFailure: (message) => handleError(message),
    );
  }
}
