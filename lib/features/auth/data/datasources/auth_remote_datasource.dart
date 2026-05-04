import '../models/auth_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> signInWithEmail({
    required String email,
    required String password,
  });

  Future<AuthResponseModel> signUpWithEmail({
    required String fullName,
    required String email,
    required String password,
  });

  Future<AuthResponseModel> signInWithGoogle();

  Future<AuthResponseModel> signInWithApple();

  Future<AuthResponseModel> refresh({required String refreshToken});

  Future<void> signOut({required String accessToken});
}
