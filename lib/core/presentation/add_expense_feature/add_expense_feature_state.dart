import 'package:pocket_wallet/core/models/expense_type.dart';

class AddExpenseFeatureState {
  final ExpenseType? expenseType;
  final bool isLoading;

  AddExpenseFeatureState({
    this.expenseType,
    this.isLoading = false,
  });

  AddExpenseFeatureState copyWith({
    ExpenseType? expenseType,
    bool? isLoading,
  }) {
    return AddExpenseFeatureState(
      expenseType: expenseType ?? this.expenseType,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
