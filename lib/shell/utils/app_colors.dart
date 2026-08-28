import 'package:flutter/material.dart';

abstract final class AppColors {
  // Common colors
  static const Color primary = Color(0xFF5C61F2);
  static const Color secondary = Color(0xFF272A70);

  // Dark theme colors
  static const Color darkBackground = Color(0xFF0A0E1A);
  static const Color darkSurface = Color(0xFF161C2C);
  static const Color darkOnSurfaceVariant = Color(0xFF8A99AD);
  static const Color darkOutline = Color(0xFF232A45);

  // Transaction type colors (similar in both dark and light modes, as requested)
  static const Color expenseText = Color(0xFFFF1744);
  static const Color expenseContainer = Color(0xFF3D222E);
  static const Color incomeText = Color(0xFF00C853);
  static const Color incomeContainer = Color(0xFF163231);

  // Light theme colors
  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color lightSurface = Color(0xFFF5F6FA);
  static const Color lightOnSurfaceVariant = Color(0xFF6B7A99);
  static const Color lightOutline = Color(0xFFE0E4F0);
}
