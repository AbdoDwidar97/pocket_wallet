enum AuthMode { signIn, signUp }

class AuthFeatureState {
  final AuthMode authMode;
  final bool isLoading;
  final bool isAuthenticated;
  final String? errorMessage;

  const AuthFeatureState({
    this.authMode = AuthMode.signIn,
    this.isLoading = false,
    this.isAuthenticated = false,
    this.errorMessage,
  });

  AuthFeatureState copyWith({
    AuthMode? authMode,
    bool? isLoading,
    bool? isAuthenticated,
    String? errorMessage,
  }) {
    return AuthFeatureState(
      authMode: authMode ?? this.authMode,
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      errorMessage: errorMessage,
    );
  }
}
