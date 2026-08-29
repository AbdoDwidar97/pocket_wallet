import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_state.dart';
import 'package:pocket_wallet/shell/presentation/auth_feature/widgets/sign_in_widget.dart';
import 'package:pocket_wallet/shell/presentation/auth_feature/widgets/sign_up_widget.dart';

/// An animated switcher that displays either the [SignInWidget] or
/// [SignUpWidget] depending on the current [AuthMode].
class AuthContent extends StatelessWidget {
  const AuthContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthFeatureBloc, AuthFeatureState>(
      buildWhen: (previous, current) =>
          previous.authMode != current.authMode,
      builder: (context, state) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: state.authMode == AuthMode.signIn
              ? const SignInWidget(key: ValueKey(AuthMode.signIn))
              : const SignUpWidget(key: ValueKey(AuthMode.signUp)),
        );
      },
    );
  }
}
