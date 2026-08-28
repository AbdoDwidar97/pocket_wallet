import 'package:flutter/material.dart';
import 'package:pocket_wallet/shell/presentation/helpers/ui_helpers.dart';

class AppLayout extends StatelessWidget {
  const AppLayout({
    super.key,
    required this.child,
    this.padding,
  });

  final Widget child;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: padding ?? UiHelpers.screenPadding(),
        child: child,
      ),
    );
  }
}
