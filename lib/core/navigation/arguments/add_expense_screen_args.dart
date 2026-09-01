import 'package:pocket_wallet/core/models/expense_type.dart';
import 'base_screen_args.dart';

class AddExpenseScreenArgs extends BaseScreenArgs {
  final ExpenseType expenseType;
  final double balance;
  
  const AddExpenseScreenArgs({
    required this.expenseType,
    required this.balance,
  });
}
