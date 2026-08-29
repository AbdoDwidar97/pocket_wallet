import 'package:flutter/material.dart';

abstract class ThemeEvent {}

class InitThemeEvent extends ThemeEvent {
  final ThemeMode themeMode;

  InitThemeEvent(this.themeMode);
}

class ToggleThemeEvent extends ThemeEvent {}
