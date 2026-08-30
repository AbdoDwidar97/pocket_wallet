import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/theme/theme_bloc.dart';
import 'package:pocket_wallet/core/presentation/theme/theme_event.dart';

import '../../../utils/app_util.dart';
import '../../../utils/helpers/ui_helpers.dart';

/// The top bar of the dashboard screen displaying the app label,
/// a dynamic title based on the current tab, and action buttons
/// for language switching and theme toggling.
class DashboardTopBar extends StatelessWidget {
  const DashboardTopBar({
    super.key,
    required this.firstName,
  });

  /// The user's first name to display.
  final String firstName;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'HELLO,',
              style: textTheme.labelMedium,
            ),
            UiHelpers.verticalSpace(0.005),
            Text(
              firstName,
              style: textTheme.titleLarge,
            ),
          ],
        ),
        _TopActionButtons(),
      ],
    );
  }
}

class _TopActionButtons extends StatelessWidget {
  const _TopActionButtons();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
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
        UiHelpers.horizontalSpace(0.02),
        GestureDetector(
          onTap: () {
            context.read<ThemeBloc>().add(ToggleThemeEvent());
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
}
