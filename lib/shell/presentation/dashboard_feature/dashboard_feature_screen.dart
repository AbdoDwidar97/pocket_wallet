import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/auth_manager/auth_manager.dart';
import 'package:pocket_wallet/core/presentation/dashboard_feature/dashboard_feature_bloc.dart';
import 'package:pocket_wallet/core/presentation/dashboard_feature/dashboard_feature_event.dart';
import 'package:pocket_wallet/core/presentation/dashboard_feature/dashboard_feature_state.dart';
import 'package:pocket_wallet/shell/di/service_locator_impl.dart';
import 'package:pocket_wallet/shell/presentation/dashboard_feature/widgets/cash_reserve_widget.dart';
import 'package:pocket_wallet/shell/presentation/dashboard_feature/widgets/dashboard_fab.dart';
import 'package:pocket_wallet/shell/presentation/dashboard_feature/widgets/dashboard_tab_toggle.dart';
import 'package:pocket_wallet/shell/presentation/dashboard_feature/widgets/dashboard_top_bar.dart';
import 'package:pocket_wallet/shell/presentation/dashboard_feature/widgets/monthly_expenses_widget.dart';
import 'package:pocket_wallet/shell/presentation/widgets/common/loading_overlay.dart';
import 'package:pocket_wallet/shell/presentation/widgets/common/pocket_wallet_footer_label.dart';

import '../../utils/helpers/ui_helpers.dart';
import '../../utils/app_util.dart';

class DashboardFeatureScreen extends StatelessWidget {
  const DashboardFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authManager = sLocator.get<AuthManager>();

    return BlocProvider(
      create: (_) => DashboardFeatureBloc()
        ..add(InitDashboardEvent(authManager.authenticatedUser.permissions)),
      child: const _DashboardFeatureView(),
    );
  }
}

class _DashboardFeatureView extends StatelessWidget {
  const _DashboardFeatureView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardFeatureBloc, DashboardFeatureState>(
      builder: (context, state) {
        return Stack(
          children: [
            Scaffold(
              body: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: UiHelpers.screenPadding(),
                      child: DashboardTopBar(firstName: state.userFirstName),
                    ),
                    if (state.hasBothPermissions)
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppUtil.w(0.05),
                        ),
                        child: DashboardTabToggle(
                          selectedTab: state.selectedTab,
                          onChanged: (tab) {
                            context
                                .read<DashboardFeatureBloc>()
                                .add(SwitchDashboardTabEvent(tab));
                          },
                        ),
                      ),
                    UiHelpers.verticalSpace(0.02),
                    Expanded(
                      child: _DashboardContent(selectedTab: state.selectedTab),
                    ),
                  ],
                ),
              ),
              floatingActionButton: const DashboardFab(),
              bottomNavigationBar: const PocketWalletFooterLabel(),
            ),
            LoadingOverlay(isLoading: state.isLoading),
          ],
        );
      },
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({required this.selectedTab});

  final DashboardTab selectedTab;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: selectedTab == DashboardTab.monthly
          ? const MonthlyExpensesWidget(key: ValueKey('monthly'))
          : const CashReserveWidget(key: ValueKey('reserve')),
    );
  }
}