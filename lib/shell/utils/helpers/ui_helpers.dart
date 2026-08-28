import 'package:flutter/material.dart';
import 'package:pocket_wallet/shell/utils/app_util.dart';

abstract final class UiHelpers {
  static EdgeInsets screenPadding() {
    return EdgeInsets.symmetric(
      horizontal: AppUtil.w(0.05),
      vertical: AppUtil.h(0.02),
    );
  }

  static SizedBox verticalSpace(double fraction) {
    return SizedBox(height: AppUtil.h(fraction));
  }

  static SizedBox horizontalSpace(double fraction) {
    return SizedBox(width: AppUtil.w(fraction));
  }
}
