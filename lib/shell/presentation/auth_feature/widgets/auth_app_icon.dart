import 'package:flutter/material.dart';

import '../../../utils/app_util.dart';

/// A gradient-colored wallet icon representing the app brand.
class AuthAppIcon extends StatelessWidget {
  const AuthAppIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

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
}
