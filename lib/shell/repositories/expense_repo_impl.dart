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
  Future<AppResult<String>> saveExpense(ExpenseModel expense) async {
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

    // Add document via firestore auto-generating the ID
    final result = await _noSqlClient.addDocument(
      collection: collectionName,
      data: expenseToSave.toJson(),
    );

    return result.when(
      onSuccess: (generatedId) => Success(generatedId),
      onFailure: (message) => Failure(message),
    );
  }

  @override
  Future<AppResult<void>> deleteExpense(String id, ExpenseType expenseType) async {
    final String collectionName = expenseType == ExpenseType.monthExpense
        ? 'MonthlyExpenses'
        : 'CashReserveExpenses';

    return await _noSqlClient.deleteDocument(
      collection: collectionName,
      id: id,
    );
  }

  @override
  Future<AppResult<List<ExpenseModel>>> getExpenses(ExpenseType expenseType) async {
    final user = _authManager.authenticatedUser;
    
    final String collectionName = expenseType == ExpenseType.monthExpense
        ? 'MonthlyExpenses'
        : 'CashReserveExpenses';

    final result = await _noSqlClient.getDocuments(
      collection: collectionName,
      query: {
        'mainAccountId': user.mainAccountID,
      },
      orderByField: 'date',
      descending: true,
    );

    return result.when(
      onSuccess: (dataList) {
        final expenses = dataList.map((data) => ExpenseModel.fromJson(data, expenseType)).toList();
        return Success(expenses);
      },
      onFailure: (message) => Failure(message),
    );
  }
}
