import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_bloc.dart';
import 'package:pocket_wallet/core/presentation/auth_feature/auth_feature_event.dart';
import '../../../utils/helpers/ui_helpers.dart';
import 'google_sign_in_button.dart';

class SignUpWidget extends StatefulWidget {
  const SignUpWidget({super.key});

  @override
  State<SignUpWidget> createState() => _SignUpWidgetState();
}

class _SignUpWidgetState extends State<SignUpWidget> {

  @override
  void dispose() {
    super.dispose();
  }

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
      ],
    );
  }
}
