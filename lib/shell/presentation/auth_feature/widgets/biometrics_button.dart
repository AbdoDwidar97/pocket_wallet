import 'package:flutter/material.dart';

import '../../../utils/app_util.dart';

class BiometricsButton extends StatelessWidget {
  const BiometricsButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(AppUtil.radius(16)),
      child: Ink(
        padding: EdgeInsets.symmetric(
          horizontal: AppUtil.sp(16),
          vertical: AppUtil.sp(16),
        ),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(AppUtil.radius(16)),
          border: Border.all(color: colorScheme.outline),
        ),
        child: Row(
          children: [
            Container(
              width: AppUtil.sp(48),
              height: AppUtil.sp(48),
              decoration: BoxDecoration(
                color: colorScheme.outline,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.fingerprint,
                color: colorScheme.onSurface,
                size: AppUtil.sp(24),
              ),
            ),
            SizedBox(width: AppUtil.sp(16)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Use Biometrics',
                    style: textTheme.titleMedium,
                  ),
                  SizedBox(height: AppUtil.sp(2)),
                  Text(
                    'Fingerprint \u00b7 Touch to authenticate',
                    style: textTheme.labelMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
