import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/base_bloc/base_bloc.dart';

import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends BaseBloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(const ThemeState()) {
    on<InitThemeEvent>(_onInitTheme);
    on<ToggleThemeEvent>(_onToggleTheme);
  }

  void _onInitTheme(InitThemeEvent event, Emitter<ThemeState> emit) {
    emit(state.copyWith(themeMode: event.themeMode));
  }

  void _onToggleTheme(ToggleThemeEvent event, Emitter<ThemeState> emit) {
    if (state.themeMode == ThemeMode.light){
      emit(state.copyWith(themeMode: ThemeMode.dark));
      return;
    }
    emit(state.copyWith(
      themeMode: ThemeMode.light,
    ));
  }
}

