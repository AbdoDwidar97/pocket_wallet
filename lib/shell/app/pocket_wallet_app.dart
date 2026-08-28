import 'package:flutter/material.dart';
import 'package:pocket_wallet/core/constants/app_constants.dart';
import 'package:pocket_wallet/core/di/service_locator.dart';
import 'package:pocket_wallet/shell/di/service_locator_impl.dart';
import 'package:pocket_wallet/shell/presentation/pages/home_page.dart';
import 'package:pocket_wallet/shell/utils/app_util.dart';

import '../../core/navigation/navigation_manager.dart';

class PocketWalletApp extends StatelessWidget {
  const PocketWalletApp({super.key});

  static final ServiceLocator _sl = ServiceLocatorImpl();

  @override
  Widget build(BuildContext context) {
    final navigationManager = _sl.get<NavigationManager>();

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      navigatorKey: navigationManager.navigatorKey,
      builder: (context, child) {
        AppUtil.init(context);
        return child ?? const SizedBox.shrink();
      },
      home: const HomePage(),
    );
  }
}

