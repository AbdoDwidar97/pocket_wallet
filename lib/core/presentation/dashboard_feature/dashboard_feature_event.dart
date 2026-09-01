import 'package:pocket_wallet/core/models/user_model.dart';

import 'dashboard_feature_state.dart';

sealed class DashboardFeatureEvent {}

class InitDashboardEvent extends DashboardFeatureEvent {
  final List<Permission> permissions;

  InitDashboardEvent(this.permissions);
}

class SwitchDashboardTabEvent extends DashboardFeatureEvent {
  final DashboardTab tab;

  SwitchDashboardTabEvent(this.tab);
}

class TransferToReserveEvent extends DashboardFeatureEvent {}

class AddExpenseClickedEvent extends DashboardFeatureEvent {}
