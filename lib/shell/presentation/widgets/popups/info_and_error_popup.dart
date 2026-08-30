import 'package:flutter/material.dart';
import 'package:pocket_wallet/core/navigation/arguments/info_and_error_popup_args.dart';
import 'package:pocket_wallet/shell/utils/app_util.dart';
import 'package:pocket_wallet/shell/utils/helpers/ui_helpers.dart';

class InfoAndErrorPopup extends StatelessWidget {
  final InfoAndErrorPopupArgs arguments;

  const InfoAndErrorPopup({
    super.key,
    required this.arguments,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    final isError = arguments.type == PopupType.error;
    final isQuestion = arguments.type == PopupType.question;
    
    final icon = isError 
        ? Icons.error_outline 
        : (isQuestion ? Icons.help_outline : Icons.info_outline);
    
    final color = isError ? theme.colorScheme.error : theme.colorScheme.primary;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppUtil.radius(20)),
      ),
      backgroundColor: theme.colorScheme.surfaceContainer,
      elevation: 0,
      child: Padding(
        padding: EdgeInsets.all(AppUtil.sp(24)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: color,
              size: AppUtil.sp(40),
            ),
            UiHelpers.verticalSpace(0.02),
            Text(
              arguments.title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            UiHelpers.verticalSpace(0.01),
            Text(
              arguments.message,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            UiHelpers.verticalSpace(0.03),
            if (isQuestion)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: color,
                        side: BorderSide(color: color),
                        minimumSize: Size.fromHeight(AppUtil.h(0.055)),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  UiHelpers.horizontalSpace(0.04),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: color,
                        foregroundColor: theme.colorScheme.onPrimary,
                        minimumSize: Size.fromHeight(AppUtil.h(0.055)),
                      ),
                      child: const Text('Ok'),
                    ),
                  ),
                ],
              )
            else
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: isError 
                      ? theme.colorScheme.onError 
                      : theme.colorScheme.onPrimary,
                  minimumSize: Size.fromHeight(AppUtil.h(0.055)),
                ),
                child: const Text('Ok'),
              ),
          ],
        ),
      ),
    );
  }
}
