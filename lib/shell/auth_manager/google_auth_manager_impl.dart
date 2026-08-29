import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:pocket_wallet/core/auth_manager/auth_manager.dart';
import 'package:pocket_wallet/core/models/user_model.dart';
import 'package:pocket_wallet/core/network/app_result.dart';
import 'package:pocket_wallet/core/packages/nosql/nosql_client.dart';
import 'package:pocket_wallet/shell/di/service_locator_impl.dart';

class GoogleAuthManagerImpl implements AuthManager {
  @override
  UserModel authenticatedUser = UserModel.empty();

  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;
  final NoSqlClient _firestoreClient;

  GoogleAuthManagerImpl({
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
  })  : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn.instance,
        _firestoreClient = sLocator.get<NoSqlClient>();

  @override
  Future<AppResult<UserModel>> signIn() async {
    try {
      final googleUser = await _googleSignIn.authenticate();
      final googleAuth = googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      final userCredential = await _firebaseAuth.signInWithCredential(credential);
      final user = userCredential.user;

      if (user != null) {
        final result = await _firestoreClient.getDocument(
          collection: 'Users',
          id: user.uid,
        );

        return await result.when(
          onSuccess: (data) async {
            if (data == null) {
              final nameParts = (user.displayName ?? '').split(' ');
              final firstName = nameParts.isNotEmpty ? nameParts.first : '';
              final lastName = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';

              final userModel = UserModel(
                id: user.uid,
                email: user.email ?? '',
                firstName: firstName,
                lastName: lastName,
                mainAccountID: user.uid,
                permissions: [Permission.monthlyExpenses, Permission.cashReserve],
              );

              final setResult = await _firestoreClient.setDocument(
                collection: 'Users',
                id: user.uid,
                data: userModel.toJson(),
              );

              return setResult.when(
                onSuccess: (_) {
                  authenticatedUser = userModel;
                  return Success(userModel);
                },
                onFailure: (message) => Failure(message),
              );
            } else {
              final userModel = UserModel.fromJson(data);
              authenticatedUser = userModel;
              return Success(userModel);
            }
          },
          onFailure: (message) async => Failure(message),
        );
      }
      return const Failure('Authentication failed.');
    } on FirebaseAuthException catch (e) {
      return Failure(e.message ?? 'Authentication failed.');
    } catch (e) {
      print("WHAT ??????? ${e.toString()}");
      return const Failure('An unexpected error occurred. Please try again.');
    }
  }

  @override
  Future<AppResult<UserModel>> signUp() => signIn();

  @override
  bool isAuthenticated() {
    return authenticatedUser.id.isNotEmpty;
  }

  @override
  Future<void> signOut() async {
    authenticatedUser = UserModel.empty();
    await _googleSignIn.signOut();
    await _firebaseAuth.signOut();
  }
}
