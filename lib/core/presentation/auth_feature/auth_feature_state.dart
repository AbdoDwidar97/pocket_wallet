enum AuthMode { signIn, signUp }

class AuthFeatureState {
  final AuthMode authMode;
  final bool isLoading;

  const AuthFeatureState({
    this.authMode = AuthMode.signIn,
    this.isLoading = false,
  });

  AuthFeatureState copyWith({
    AuthMode? authMode,
    bool? isLoading,
  }) {
    return AuthFeatureState(
      authMode: authMode ?? this.authMode,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
