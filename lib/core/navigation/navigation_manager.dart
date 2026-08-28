import 'package:flutter/material.dart';

import 'enums/app_bottom_sheet_enum.dart';
import 'enums/app_popup_enum.dart';
import 'enums/app_route_enum.dart';


abstract interface class NavigationManager {
  GlobalKey<NavigatorState> get navigatorKey;

  Future<T?> push<T>(AppRouteEnum route);

  void pop<T>([T? result]);

  Future<T?> showBottomSheet<T>({
    required AppBottomSheetEnum bottomSheet,
    bool isDismissible = true
  });

  Future<T?> showPopup<T>({
    required AppPopupEnum popup,
    bool barrierDismissible = true,
  });
}
