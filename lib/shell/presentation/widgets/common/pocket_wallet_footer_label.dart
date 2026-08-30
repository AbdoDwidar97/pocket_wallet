import 'package:flutter/material.dart';

import '../../../utils/app_util.dart';

class PocketWalletFooterLabel extends StatelessWidget {
  const PocketWalletFooterLabel({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Theme.of(context).dividerColor,
            width: 1,
          ),
        ),
      ),
      child: BottomAppBar(
        elevation: 0,
        color: Colors.transparent,
        padding: EdgeInsets.zero,
        height: AppUtil.h(0.064),
        child: Center(
          child: Text(
            'POCKET WALLET',
            style: textTheme.labelMedium,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
