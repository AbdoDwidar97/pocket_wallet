import 'package:flutter/material.dart';

/// A full-screen semi-transparent overlay with a centered linear progress bar.
///
/// Wrap any screen's body in a [Stack] and place this widget on top,
/// controlled by a boolean [isLoading] flag. When [isLoading] is `false`,
/// the overlay is hidden with zero interaction cost.
class LoadingOverlay extends StatelessWidget {
  const LoadingOverlay({super.key, required this.isLoading});

  /// Whether the overlay should be displayed.
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    if (!isLoading) return const SizedBox.shrink();

    final colorScheme = Theme.of(context).colorScheme;

    return Positioned.fill(
      child: AbsorbPointer(
        child: ColoredBox(
          color: Colors.black.withAlpha(200),
          child: Center(
            child: CircularProgressIndicator(
              backgroundColor:
                  colorScheme.onSurface.withAlpha(30),
              valueColor: AlwaysStoppedAnimation<Color>(
                colorScheme.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
