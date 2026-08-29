import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/constants/app_constants.dart';
import 'package:pocket_wallet/core/di/service_locator.dart';
import 'package:pocket_wallet/core/presentation/theme/theme_bloc.dart';
import 'package:pocket_wallet/core/presentation/theme/theme_event.dart';
import 'package:pocket_wallet/core/presentation/theme/theme_state.dart';
import 'package:pocket_wallet/shell/di/service_locator_impl.dart';
import 'package:pocket_wallet/shell/presentation/auth_feature/auth_feature_screen.dart';
import 'package:pocket_wallet/shell/utils/app_util.dart';

import '../../core/navigation/navigation_manager.dart';
import '../utils/app_theme.dart';

class PocketWalletApp extends StatelessWidget {
  PocketWalletApp({super.key});

  final ServiceLocator _sl = ServiceLocatorImpl();

  @override
  Widget build(BuildContext context) {
    final navigationManager = _sl.get<NavigationManager>();

    return BlocProvider(
      create: (_) {
        final brightness =
            WidgetsBinding.instance.platformDispatcher.platformBrightness;
        final themeMode =
            brightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light;
        return ThemeBloc()..add(InitThemeEvent(themeMode));
      },
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          return Builder(
            builder: (context) {
              AppUtil.init(context);
              return MaterialApp(
                title: AppConstants.appName,
                debugShowCheckedModeBanner: false,
                navigatorKey: navigationManager.navigatorKey,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: state.themeMode,
                home: const AuthFeatureScreen(),
              );
            },
          );
        },
      ),
    );
  }
}
