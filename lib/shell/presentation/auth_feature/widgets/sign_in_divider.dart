import 'package:flutter/material.dart';

import '../../../utils/app_util.dart';

/// A horizontal divider with "or continue with" text centered between two lines.
class SignInDivider extends StatelessWidget {
  const SignInDivider({super.key});

  @override
  Widget build(BuildContext context) {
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
}
