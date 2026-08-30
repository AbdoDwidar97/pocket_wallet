import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_state.dart';
import 'package:pocket_wallet/shell/presentation/auth_feature/widgets/auth_app_icon.dart';
import 'package:pocket_wallet/shell/presentation/auth_feature/widgets/auth_bottom_cta.dart';
import 'package:pocket_wallet/shell/presentation/auth_feature/widgets/auth_content.dart';
import 'package:pocket_wallet/shell/presentation/auth_feature/widgets/auth_mode_toggle.dart';
import 'package:pocket_wallet/shell/presentation/auth_feature/widgets/auth_top_actions.dart';
import 'package:pocket_wallet/shell/presentation/widgets/common/loading_overlay.dart';

import '../../utils/helpers/ui_helpers.dart';

class AuthFeatureScreen extends StatelessWidget {
  const AuthFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthFeatureBloc(),
      child: const _AuthFeatureView(),
    );
  }
}

class _AuthFeatureView extends StatelessWidget {
  const _AuthFeatureView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocBuilder<AuthFeatureBloc, AuthFeatureState>(
      buildWhen: (previous, current) =>
          previous.isLoading != current.isLoading,
      builder: (context, state) {
        return Stack(
          children: [
            Scaffold(
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: UiHelpers.screenPadding(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AuthTopActions(),
                      UiHelpers.verticalSpace(0.04),
                      const AuthAppIcon(),
                      UiHelpers.verticalSpace(0.015),
                      Text(
                        'POCKET WALLET',
                        style: theme.textTheme.labelMedium,
                      ),
                      UiHelpers.verticalSpace(0.01),
                      Text(
                        'Your money, organized.',
                        style: theme.textTheme.headlineMedium,
                      ),
                      UiHelpers.verticalSpace(0.01),
                      Text(
                        'Track expenses, manage your cash reserve, and stay on top of your finances.',
                        style: theme.textTheme.bodySmall,
                      ),
                      UiHelpers.verticalSpace(0.035),
                      const AuthModeToggle(),
                      UiHelpers.verticalSpace(0.03),
                      const AuthContent(),
                      UiHelpers.verticalSpace(0.04),
                      const AuthBottomCta(),
                      UiHelpers.verticalSpace(0.02),
                    ],
                  ),
                ),
              ),
            ),
            LoadingOverlay(isLoading: state.isLoading),
          ],
        );
      },
    );
  }
}

