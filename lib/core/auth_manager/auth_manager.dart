import 'package:pocket_wallet/core/models/user_model.dart';
import 'package:pocket_wallet/core/network/app_result.dart';

abstract class AuthManager {
  UserModel authenticatedUser = UserModel.empty();

  Future<AppResult<UserModel>> signIn();
  Future<AppResult<UserModel>> signUp();
  bool isAuthenticated();
  Future<void> signOut();
}

class AuthException implements Exception {
  final String message;
  AuthException(this.message);
}
