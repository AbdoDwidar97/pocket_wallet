import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/base_bloc/base_bloc.dart';

import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends BaseBloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(const ThemeState()) {
    on<ToggleThemeEvent>(_onToggleTheme);
    on<ChangeThemeEvent>(_onChangeTheme);
  }

  void _onToggleTheme(ToggleThemeEvent event, Emitter<ThemeState> emit) {
    if (state.themeMode == ThemeMode.system) {
      // If currently system, toggle to the opposite of current device brightness
      final isCurrentlyDark = event.currentBrightness == Brightness.dark;
      emit(state.copyWith(
        themeMode: isCurrentlyDark ? ThemeMode.light : ThemeMode.dark,
      ));
    } else {
      // Toggle between light and dark
      final isCurrentlyDark = state.themeMode == ThemeMode.dark;
      emit(state.copyWith(
        themeMode: isCurrentlyDark ? ThemeMode.light : ThemeMode.dark,
      ));
    }
  }

  void _onChangeTheme(ChangeThemeEvent event, Emitter<ThemeState> emit) {
    emit(state.copyWith(themeMode: event.themeMode));
  }
}
