import 'package:pocket_wallet/core/models/expense_type.dart';

abstract class AddExpenseEvent {}

class InitEvent extends AddExpenseEvent {
  final ExpenseType expenseType;
  InitEvent(this.expenseType);
}

class SaveTransactionEvent extends AddExpenseEvent {
  final double amount;
  final String description;
  final bool isExpense;

  SaveTransactionEvent({
    required this.amount,
    required this.description,
    required this.isExpense,
  });
}
