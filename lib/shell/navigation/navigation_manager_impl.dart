import 'package:flutter/material.dart';
import 'package:pocket_wallet/shell/presentation/auth_feature/auth_feature_screen.dart';
import 'package:pocket_wallet/shell/presentation/dashboard_feature/dashboard_feature_screen.dart';
import '../../core/navigation/arguments/base_screen_args.dart';
import '../../core/navigation/enums/app_bottom_sheet_enum.dart';
import '../../core/navigation/enums/app_popup_enum.dart';
import '../../core/navigation/enums/app_route_enum.dart';
import '../../core/navigation/navigation_manager.dart';
import '../../core/navigation/arguments/popup_args.dart';
import '../../core/navigation/arguments/info_and_error_popup_args.dart';
import '../../core/navigation/arguments/add_expense_screen_args.dart';
import '../presentation/widgets/popups/info_and_error_popup.dart';
import 'package:pocket_wallet/shell/presentation/add_expense/add_expense_screen.dart';

class NavigationManagerImpl implements NavigationManager {
  NavigationManagerImpl({GlobalKey<NavigatorState>? navigatorKey})
      : _navigatorKey = navigatorKey ?? GlobalKey<NavigatorState>();

  final GlobalKey<NavigatorState> _navigatorKey;

  @override
  GlobalKey<NavigatorState> get navigatorKey => _navigatorKey;

  NavigatorState get _navigator => _navigatorKey.currentState!;

  BuildContext get _context => _navigator.overlay!.context;

  @override
  Future<T?> push<T>(AppRouteEnum route, {BaseScreenArgs? arguments}) {
    return _navigator.push<T>(
      MaterialPageRoute(builder: (_) => _buildRoute(route, arguments)),
    );
  }

  @override
  Future<T?> pushReplacement<T>(AppRouteEnum route, {BaseScreenArgs? arguments}) {
    return _navigator.pushReplacement(
      MaterialPageRoute<T>(builder: (_) => _buildRoute(route, arguments)),
    );
  }

  @override
  void pop<T>([T? result]) {
    _navigator.pop<T>(result);
  }

  @override
  Future<T?> showBottomSheet<T>({
    required AppBottomSheetEnum bottomSheet, bool isDismissible = true}) {
    return showModalBottomSheet<T>(
      context: _context,
      isDismissible: isDismissible,
      enableDrag: isDismissible,
      builder: (_) => _buildBottomSheet(bottomSheet),
    );
  }

  @override
  Future<T?> showPopup<T>({
    required AppPopupEnum popup,
    bool barrierDismissible = true,
    PopupArgs? arguments,
  }) {
    return showDialog<T>(
      context: _context,
      barrierDismissible: barrierDismissible,
      builder: (_) => _buildPopup(popup, arguments),
    );
  }

  Widget _buildRoute(AppRouteEnum route, BaseScreenArgs? arguments) {
    return switch (route) {
      AppRouteEnum.auth => const AuthFeatureScreen(),
      AppRouteEnum.dashboard => const DashboardFeatureScreen(),
      AppRouteEnum.addExpense => AddExpenseScreen(args: arguments as AddExpenseScreenArgs),
    };
  }

  Widget _buildBottomSheet(AppBottomSheetEnum bottomSheet) {
    return switch (bottomSheet) {
      AppBottomSheetEnum.example => const SizedBox.shrink(),
    };
  }

  Widget _buildPopup(AppPopupEnum popup, PopupArgs? arguments) {
    return switch (popup) {
      AppPopupEnum.infoAndError => InfoAndErrorPopup(
        arguments: arguments as InfoAndErrorPopupArgs,
      ),
    };
  }
}
