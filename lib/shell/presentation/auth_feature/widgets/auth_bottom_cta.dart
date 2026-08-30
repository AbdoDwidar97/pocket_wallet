import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_event.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_state.dart';

/// A bottom call-to-action that toggles between "Don't have an account? Sign Up"
/// and "Already have an account? Sign In".
class AuthBottomCta extends StatelessWidget {
  const AuthBottomCta({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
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
                style: textTheme.labelMedium,
                children: [
                  TextSpan(
                    text: isSignIn
                        ? "Don't have an account? "
                        : 'Already have an account? ',
                  ),
                  TextSpan(
                    text: isSignIn ? 'Sign Up' : 'Sign In',
                    style: textTheme.labelLarge?.copyWith(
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
