import 'auth_feature_state.dart';

sealed class AuthFeatureEvent {}

class ToggleAuthModeEvent extends AuthFeatureEvent {
  final AuthMode authMode;

  ToggleAuthModeEvent(this.authMode);
}

class GoogleSignInRequestedEvent extends AuthFeatureEvent {}

class BiometricsSignInRequestedEvent extends AuthFeatureEvent {}

class SignUpRequestedEvent extends AuthFeatureEvent {}
