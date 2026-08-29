import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/base_bloc/base_bloc.dart';

import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends BaseBloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(const ThemeState()) {
    on<ToggleThemeEvent>(_onToggleTheme);
  }

  void _onToggleTheme(ToggleThemeEvent event, Emitter<ThemeState> emit) {
    final isCurrentlyDark = state.themeMode != ThemeMode.light;
    emit(state.copyWith(
      themeMode: isCurrentlyDark ? ThemeMode.light : ThemeMode.dark,
    ));
  }
}
