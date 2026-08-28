import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_event.dart';

import '../../../utils/app_util.dart';
import '../../../utils/helpers/ui_helpers.dart';
import 'google_sign_in_button.dart';
import 'biometrics_button.dart';

class SignInWidget extends StatelessWidget {
  const SignInWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GoogleSignInButton(
          onPressed: () {
            context
                .read<AuthFeatureBloc>()
                .add(GoogleSignInRequestedEvent());
          },
        ),
        UiHelpers.verticalSpace(0.025),
        _buildDivider(context),
        UiHelpers.verticalSpace(0.025),
        BiometricsButton(
          onPressed: () {
            context
                .read<AuthFeatureBloc>()
                .add(BiometricsSignInRequestedEvent());
          },
        ),
        UiHelpers.verticalSpace(0.025),
        _buildTermsText(context),
      ],
    );
  }

  Widget _buildDivider(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(child: Divider(color: colorScheme.outline)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppUtil.sp(16)),
          child: Text(
            'or continue with',
            style: textTheme.bodySmall,
          ),
        ),
        Expanded(child: Divider(color: colorScheme.outline)),
      ],
    );
  }

  Widget _buildTermsText(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: textTheme.bodySmall,
        children: [
          const TextSpan(text: 'By continuing, you agree to our '),
          TextSpan(
            text: 'Terms',
            style: TextStyle(
              color: colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const TextSpan(text: ' and '),
          TextSpan(
            text: 'Privacy Policy',
            style: TextStyle(
              color: colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
