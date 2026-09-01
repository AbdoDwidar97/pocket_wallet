import 'package:pocket_wallet/core/models/expense_type.dart';

abstract class AddExpenseFeatureEvent {}

class InitEvent extends AddExpenseFeatureEvent {
  final ExpenseType expenseType;
  InitEvent(this.expenseType);
}

class SaveTransactionEvent extends AddExpenseFeatureEvent {
  final double amount;
  final String description;
  final bool isExpense;

  SaveTransactionEvent({
    required this.amount,
    required this.description,
    required this.isExpense,
  });
}
