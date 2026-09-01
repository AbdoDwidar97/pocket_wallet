import 'package:flutter/material.dart';
import 'arguments/popup_args.dart';
import 'arguments/base_screen_args.dart';
import 'enums/app_bottom_sheet_enum.dart';
import 'enums/app_popup_enum.dart';
import 'enums/app_route_enum.dart';


abstract interface class NavigationManager {
  GlobalKey<NavigatorState> get navigatorKey;

  Future<T?> push<T>(AppRouteEnum route, {BaseScreenArgs? arguments});

  Future<T?> pushReplacement<T>(AppRouteEnum route, {BaseScreenArgs? arguments});

  void pop<T>([T? result]);

  Future<T?> showBottomSheet<T>({
    required AppBottomSheetEnum bottomSheet,
    bool isDismissible = true
  });

  Future<T?> showPopup<T>({
    required AppPopupEnum popup,
    bool barrierDismissible = true,
    PopupArgs? arguments,
  });
}
