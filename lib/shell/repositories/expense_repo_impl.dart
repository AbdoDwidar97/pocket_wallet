import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pocket_wallet/core/auth_manager/auth_manager.dart';
import 'package:pocket_wallet/core/models/expense_model.dart';
import 'package:pocket_wallet/core/models/expense_type.dart';
import 'package:pocket_wallet/core/network/app_result.dart';
import 'package:pocket_wallet/core/packages/nosql/nosql_client.dart';
import 'package:pocket_wallet/core/repositories/expense_repo.dart';

class ExpenseRepoImpl implements ExpenseRepo {
  final NoSqlClient _noSqlClient;
  final AuthManager _authManager;

  ExpenseRepoImpl({
    required NoSqlClient noSqlClient,
    required AuthManager authManager,
  })  : _noSqlClient = noSqlClient,
        _authManager = authManager;

  @override
  Future<AppResult<void>> saveExpense(ExpenseModel expense) async {
    final user = _authManager.authenticatedUser;

    final String collectionName = expense.expenseType == ExpenseType.monthExpense
        ? 'MonthlyExpenses'
        : 'CashReserveExpenses';

    // Inject auth-related data
    final expenseToSave = ExpenseModel(
      id: expense.id,
      amount: expense.amount,
      date: expense.date,
      description: expense.description,
      mainAccountId: user.mainAccountID,
      userId: user.id,
      userName: '${user.firstName} ${user.lastName}',
      expenseType: expense.expenseType,
    );

    // auto-generate ID from firestore
    final idToSave = expenseToSave.id ?? FirebaseFirestore.instance.collection(collectionName).doc().id;

    return await _noSqlClient.setDocument(
      collection: collectionName,
      id: idToSave,
      data: expenseToSave.toJson(),
    );
  }

  @override
  Future<AppResult<List<ExpenseModel>>> getExpenses(ExpenseType expenseType) {
    // TODO: implement getExpenses
    throw UnimplementedError();
  }
}
