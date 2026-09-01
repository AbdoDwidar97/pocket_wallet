import 'package:pocket_wallet/core/models/expense_type.dart';

class AddExpenseState {
  final ExpenseType? expenseType;
  final bool isLoading;

  AddExpenseState({
    this.expenseType,
    this.isLoading = false,
  });

  AddExpenseState copyWith({
    ExpenseType? expenseType,
    bool? isLoading,
  }) {
    return AddExpenseState(
      expenseType: expenseType ?? this.expenseType,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
