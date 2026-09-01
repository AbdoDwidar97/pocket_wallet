import 'package:pocket_wallet/core/models/expense_model.dart';
import 'package:pocket_wallet/core/network/app_result.dart';

import '../models/expense_type.dart';

abstract interface class ExpenseRepo {
  Future<AppResult<String>> saveExpense(ExpenseModel expense);
  Future<AppResult<List<ExpenseModel>>> getExpenses(ExpenseType expenseType);
  Future<AppResult<void>> deleteExpense(String id, ExpenseType expenseType);
}
