import 'package:pocket_wallet/core/models/user_model.dart';

enum DashboardTab { monthly, reserve }

class TransactionItem {
  final String title;
  final String date;
  final String category;
  final double amount;
  final bool isExpense;

  const TransactionItem({
    required this.title,
    required this.date,
    required this.category,
    required this.amount,
    required this.isExpense,
  });
}

class DashboardFeatureState {
  final DashboardTab selectedTab;
  final List<Permission> permissions;
  final double monthlyBalance;
  final double monthlyIn;
  final double monthlyOut;
  final int monthlyItemCount;
  final String selectedMonth;
  final int selectedYear;
  final List<TransactionItem> monthlyTransactions;
  final double reserveBalance;
  final double reserveIn;
  final double reserveOut;
  final int reserveItemCount;
  final List<TransactionItem> reserveTransactions;
  final bool isLoading;
  final String userFirstName;

  const DashboardFeatureState({
    this.selectedTab = DashboardTab.monthly,
    this.permissions = const [],
    this.monthlyBalance = 0,
    this.monthlyIn = 0,
    this.monthlyOut = 0,
    this.monthlyItemCount = 0,
    this.selectedMonth = 'July',
    this.selectedYear = 2026,
    this.monthlyTransactions = const [],
    this.reserveBalance = 0,
    this.reserveIn = 0,
    this.reserveOut = 0,
    this.reserveItemCount = 0,
    this.reserveTransactions = const [],
    this.isLoading = false,
    this.userFirstName = '',
  });

  bool get hasMonthlyExpenses =>
      permissions.contains(Permission.monthlyExpenses);

  bool get hasCashReserve => permissions.contains(Permission.cashReserve);

  bool get hasBothPermissions => hasMonthlyExpenses && hasCashReserve;

  String get monthYearLabel => '$selectedMonth $selectedYear';

  bool get isMonthlyNetPositive => monthlyBalance >= 0;

  bool get isReserveNetPositive => reserveBalance >= 0;

  DashboardFeatureState copyWith({
    DashboardTab? selectedTab,
    List<Permission>? permissions,
    double? monthlyBalance,
    double? monthlyIn,
    double? monthlyOut,
    int? monthlyItemCount,
    String? selectedMonth,
    int? selectedYear,
    List<TransactionItem>? monthlyTransactions,
    double? reserveBalance,
    double? reserveIn,
    double? reserveOut,
    int? reserveItemCount,
    List<TransactionItem>? reserveTransactions,
    bool? isLoading,
    String? userFirstName,
  }) {
    return DashboardFeatureState(
      selectedTab: selectedTab ?? this.selectedTab,
      permissions: permissions ?? this.permissions,
      monthlyBalance: monthlyBalance ?? this.monthlyBalance,
      monthlyIn: monthlyIn ?? this.monthlyIn,
      monthlyOut: monthlyOut ?? this.monthlyOut,
      monthlyItemCount: monthlyItemCount ?? this.monthlyItemCount,
      selectedMonth: selectedMonth ?? this.selectedMonth,
      selectedYear: selectedYear ?? this.selectedYear,
      monthlyTransactions: monthlyTransactions ?? this.monthlyTransactions,
      reserveBalance: reserveBalance ?? this.reserveBalance,
      reserveIn: reserveIn ?? this.reserveIn,
      reserveOut: reserveOut ?? this.reserveOut,
      reserveItemCount: reserveItemCount ?? this.reserveItemCount,
      reserveTransactions: reserveTransactions ?? this.reserveTransactions,
      isLoading: isLoading ?? this.isLoading,
      userFirstName: userFirstName ?? this.userFirstName,
    );
  }
}
