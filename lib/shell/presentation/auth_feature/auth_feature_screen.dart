import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_event.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_state.dart';
import 'package:pocket_wallet/core/presentation/theme/theme_bloc.dart';
import 'package:pocket_wallet/core/presentation/theme/theme_event.dart';
import 'package:pocket_wallet/shell/presentation/auth_feature/widgets/sign_in_widget.dart';
import 'package:pocket_wallet/shell/presentation/auth_feature/widgets/sign_up_widget.dart';
import 'package:pocket_wallet/shell/presentation/widgets/common/loading_overlay.dart';
import 'package:pocket_wallet/shell/presentation/widgets/common/segmented_toggle.dart';
import 'package:pocket_wallet/shell/utils/app_util.dart';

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
    final colorScheme = theme.colorScheme;

    return BlocBuilder<AuthFeatureBloc, AuthFeatureState>(
      buildWhen: (previous, current) => previous.isLoading != current.isLoading,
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
                      _buildTopActions(context, colorScheme),
                      UiHelpers.verticalSpace(0.04),
                      _buildAppIcon(colorScheme),
                      UiHelpers.verticalSpace(0.015),
                      Text(
                        'POCKET WALLET',
                        style: theme.textTheme.labelLarge,
                      ),
                      UiHelpers.verticalSpace(0.01),
                      Text(
                        'Your money, organized.',
                        style: theme.textTheme.headlineLarge,
                      ),
                      UiHelpers.verticalSpace(0.01),
                      Text(
                        'Track expenses, manage your cash reserve, and stay on top of your finances.',
                        style: theme.textTheme.bodyMedium,
                      ),
                      UiHelpers.verticalSpace(0.035),
                      _buildAuthModeToggle(context),
                      UiHelpers.verticalSpace(0.03),
                      _buildAuthContent(),
                      UiHelpers.verticalSpace(0.04),
                      _buildBottomCta(context, colorScheme),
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

  Widget _buildTopActions(BuildContext context, ColorScheme colorScheme) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: () {
            // TODO: Implement language switching
          },
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppUtil.sp(12),
              vertical: AppUtil.sp(8),
            ),
            decoration: BoxDecoration(
              border: Border.all(color: colorScheme.outline),
              borderRadius: BorderRadius.circular(AppUtil.radius(8)),
            ),
            child: Text(
              '\u0639\u0631\u0628\u064a',
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ),
        SizedBox(width: AppUtil.sp(8)),
        GestureDetector(
          onTap: () {
            final brightness = Theme.of(context).brightness;
            context.read<ThemeBloc>().add(ToggleThemeEvent(brightness));
          },
          child: Container(
            padding: EdgeInsets.all(AppUtil.sp(8)),
            decoration: BoxDecoration(
              border: Border.all(color: colorScheme.outline),
              borderRadius: BorderRadius.circular(AppUtil.radius(8)),
            ),
            child: Icon(
              Theme.of(context).brightness == Brightness.dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
              color: colorScheme.onSurface,
              size: AppUtil.sp(20),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAppIcon(ColorScheme colorScheme) {
    return Container(
      width: AppUtil.sp(56),
      height: AppUtil.sp(56),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.primary,
            colorScheme.secondary,
          ],
        ),
        borderRadius: BorderRadius.circular(AppUtil.radius(16)),
      ),
      child: Icon(
        Icons.account_balance_wallet,
        color: colorScheme.onPrimary,
        size: AppUtil.sp(28),
      ),
    );
  }

  Widget _buildAuthModeToggle(BuildContext context) {
    return BlocBuilder<AuthFeatureBloc, AuthFeatureState>(
      buildWhen: (previous, current) =>
          previous.authMode != current.authMode,
      builder: (context, state) {
        return SegmentedToggle(
          labels: const ['Sign In', 'Sign Up'],
          selectedIndex: state.authMode == AuthMode.signIn ? 0 : 1,
          onChanged: (index) {
            context.read<AuthFeatureBloc>().add(
                  ToggleAuthModeEvent(
                    index == 0 ? AuthMode.signIn : AuthMode.signUp,
                  ),
                );
          },
        );
      },
    );
  }

  Widget _buildAuthContent() {
    return BlocBuilder<AuthFeatureBloc, AuthFeatureState>(
      buildWhen: (previous, current) =>
          previous.authMode != current.authMode,
      builder: (context, state) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: state.authMode == AuthMode.signIn
              ? const SignInWidget(key: ValueKey('signIn'))
              : const SignUpWidget(key: ValueKey('signUp')),
        );
      },
    );
  }

  Widget _buildBottomCta(BuildContext context, ColorScheme colorScheme) {
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<AuthFeatureBloc, AuthFeatureState>(
      buildWhen: (previous, current) =>
          previous.authMode != current.authMode,
      builder: (context, state) {
        final isSignIn = state.authMode == AuthMode.signIn;

        return Center(
          child: GestureDetector(
            onTap: () {
              context.read<AuthFeatureBloc>().add(
                    ToggleAuthModeEvent(
                      isSignIn ? AuthMode.signUp : AuthMode.signIn,
                    ),
                  );
            },
            child: RichText(
              text: TextSpan(
                style: textTheme.bodyMedium,
                children: [
                  TextSpan(
                    text: isSignIn
                        ? "Don't have an account? "
                        : 'Already have an account? ',
                  ),
                  TextSpan(
                    text: isSignIn ? 'Sign Up' : 'Sign In',
                    style: TextStyle(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
