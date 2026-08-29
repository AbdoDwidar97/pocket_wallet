import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_event.dart';

import '../../../utils/helpers/ui_helpers.dart';
import 'google_sign_in_button.dart';
import 'biometrics_button.dart';
import 'sign_in_divider.dart';
import 'terms_text.dart';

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
        const SignInDivider(),
        UiHelpers.verticalSpace(0.025),
        BiometricsButton(
          onPressed: () {
            context
                .read<AuthFeatureBloc>()
                .add(BiometricsSignInRequestedEvent());
          },
        ),
        UiHelpers.verticalSpace(0.025),
        const TermsText(),
      ],
    );
  }
}
