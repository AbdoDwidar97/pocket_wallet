import 'package:flutter/material.dart';

abstract class ThemeEvent {}

class ToggleThemeEvent extends ThemeEvent {
  final Brightness currentBrightness;

  ToggleThemeEvent(this.currentBrightness);
}

class ChangeThemeEvent extends ThemeEvent {
  final ThemeMode themeMode;

  ChangeThemeEvent(this.themeMode);
}
