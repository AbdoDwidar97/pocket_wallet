import 'package:pocket_wallet/core/models/expense_type.dart';

class AddExpenseFeatureState {
  final ExpenseType? expenseType;
  final bool isLoading;
  final double balance;
  final int transactionTypeIndex;

  AddExpenseFeatureState({
    this.expenseType,
    this.isLoading = false,
    this.balance = 0,
    this.transactionTypeIndex = 0,
  });

  AddExpenseFeatureState copyWith({
    ExpenseType? expenseType,
    bool? isLoading,
    double? balance,
    int? transactionTypeIndex,
  }) {
    return AddExpenseFeatureState(
      expenseType: expenseType ?? this.expenseType,
      isLoading: isLoading ?? this.isLoading,
      balance: balance ?? this.balance,
      transactionTypeIndex: transactionTypeIndex ?? this.transactionTypeIndex,
    );
  }
}
