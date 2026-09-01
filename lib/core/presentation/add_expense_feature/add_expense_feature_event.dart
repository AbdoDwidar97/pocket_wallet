import 'package:pocket_wallet/core/models/expense_type.dart';

abstract class AddExpenseFeatureEvent {}

class InitEvent extends AddExpenseFeatureEvent {
  final ExpenseType expenseType;
  final double balance;
  
  InitEvent({
    required this.expenseType,
    required this.balance,
  });
}

class SaveTransactionEvent extends AddExpenseFeatureEvent {
  final double amount;
  final String description;

  SaveTransactionEvent({
    required this.amount,
    required this.description,
  });
}

class ChangeTransactionTypeEvent extends AddExpenseFeatureEvent {
  final int index;

  ChangeTransactionTypeEvent({required this.index});
}
