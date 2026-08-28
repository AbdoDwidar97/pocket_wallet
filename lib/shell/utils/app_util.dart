import 'package:flutter/material.dart';

abstract final class AppUtil {
  static const double _designWidth = 375;

  static late MediaQueryData _mediaQuery;

  static void init(BuildContext context) {
    _mediaQuery = MediaQuery.of(context);
  }

  static Size get screenSize => _mediaQuery.size;

  static double get screenWidth => _mediaQuery.size.width;

  static double get screenHeight => _mediaQuery.size.height;

  static bool get isSmallScreen => screenWidth < 360;

  static bool get isLargeScreen => screenWidth >= 600;

  static double w(double fraction) => screenWidth * fraction;

  static double h(double fraction) => screenHeight * fraction;

  static double sp(double size) => size * (screenWidth / _designWidth);

  static double radius(double size) => sp(size);

  static EdgeInsets padding({
    double horizontal = 0,
    double vertical = 0,
  }) {
    return EdgeInsets.symmetric(
      horizontal: w(horizontal),
      vertical: h(vertical),
    );
  }
}
