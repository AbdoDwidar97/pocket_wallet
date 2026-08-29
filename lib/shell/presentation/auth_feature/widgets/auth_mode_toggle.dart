import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_event.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_state.dart';
import 'package:pocket_wallet/shell/presentation/widgets/common/segmented_toggle.dart';

/// A segmented toggle that switches between Sign In and Sign Up modes.
class AuthModeToggle extends StatelessWidget {
  const AuthModeToggle({super.key});

  @override
  Widget build(BuildContext context) {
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
}
