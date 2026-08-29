import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pocket_wallet/core/presentation/base_bloc/base_bloc.dart';

import 'auth_feature_event.dart';
import 'auth_feature_state.dart';

class AuthFeatureBloc extends BaseBloc<AuthFeatureEvent, AuthFeatureState> {
  AuthFeatureBloc() : super(const AuthFeatureState()) {
    on<ToggleAuthModeEvent>(_onToggleAuthMode);
    on<GoogleSignInRequestedEvent>(_onGoogleSignIn);
    on<BiometricsSignInRequestedEvent>(_onBiometricsSignIn);
    on<SignUpRequestedEvent>(_onSignUp);
  }

  void _onToggleAuthMode(
    ToggleAuthModeEvent event,
    Emitter<AuthFeatureState> emit,
  ) {
    emit(state.copyWith(authMode: event.authMode));
  }

  Future<void> _onGoogleSignIn(
    GoogleSignInRequestedEvent event,
    Emitter<AuthFeatureState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    await Future.delayed(Duration(seconds: 3));
    emit(state.copyWith(isLoading: false));
  }

  Future<void> _onBiometricsSignIn(
    BiometricsSignInRequestedEvent event,
    Emitter<AuthFeatureState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    // TODO: Implement Biometrics authentication
    emit(state.copyWith(isLoading: false));
  }

  Future<void> _onSignUp(
    SignUpRequestedEvent event,
    Emitter<AuthFeatureState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    // TODO: Implement Sign Up
    emit(state.copyWith(isLoading: false));
  }
}
