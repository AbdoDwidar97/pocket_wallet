import 'expense_type.dart';

class ExpenseModel {
  final String? id;
  final double amount;
  final DateTime date;
  final String description;
  final String mainAccountId;
  final String userId;
  final String userName;
  final ExpenseType expenseType;

  ExpenseModel({
    this.id,
    required this.amount,
    required this.date,
    required this.description,
    required this.mainAccountId,
    required this.userId,
    required this.userName,
    required this.expenseType,
  });

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'date': date.toIso8601String(),
      'description': description,
      'mainAccountId': mainAccountId,
      'userId': userId,
      'userName': userName,
      // expenseType is not saved in Firestore per requirements
    };
  }

  factory ExpenseModel.fromJson(Map<String, dynamic> json, ExpenseType expenseType) {
    return ExpenseModel(
      id: json['id'] as String?,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      description: json['description'] as String,
      mainAccountId: json['mainAccountId'] as String,
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      expenseType: expenseType,
    );
  }
}
