import 'dart:math';

import 'package:uuid/uuid.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/utils/mock_latency.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/entities/user.dart';
import '../models/auth_response_model.dart';
import '../models/auth_token_model.dart';
import '../models/user_model.dart';
import 'auth_remote_datasource.dart';

class MockAuthRemoteDataSource implements AuthRemoteDataSource {
  static const String _failingEmail = 'error@test.com';
  static const Duration _tokenLifetime = Duration(hours: 1);
  static const Uuid _uuid = Uuid();

  @override
  Future<AuthResponseModel> signInWithEmail({
    required String email,
    required String password,
  }) async {
    await MockLatency.simulate();
    MockLatency.maybeFail();

    final normalised = email.trim().toLowerCase();
    if (normalised == _failingEmail) {
      throw const InvalidCredentialsException();
    }
    if (!Validators.isEmail(normalised) ||
        password.length < AppConstants.minPasswordLength) {
      throw const InvalidCredentialsException();
    }

    final fullName = _nameFromEmail(normalised);
    return _buildResponse(email: normalised, fullName: fullName);
  }

  @override
  Future<AuthResponseModel> signUpWithEmail({
    required String fullName,
    required String email,
    required String password,
  }) async {
    await MockLatency.simulate();
    MockLatency.maybeFail();

    final normalised = email.trim().toLowerCase();
    if (!Validators.isEmail(normalised) ||
        password.length < AppConstants.minPasswordLength ||
        fullName.trim().isEmpty) {
      throw const InvalidCredentialsException();
    }
    return _buildResponse(email: normalised, fullName: fullName.trim());
  }

  @override
  Future<AuthResponseModel> signInWithGoogle() async {
    await MockLatency.simulate();
    MockLatency.maybeFail();
    return _buildResponse(
      email: 'aziza.karimova@gmail.com',
      fullName: 'Aziza Karimova',
    );
  }

  @override
  Future<AuthResponseModel> signInWithApple() async {
    await MockLatency.simulate();
    MockLatency.maybeFail();
    return _buildResponse(
      email: 'jamshid.iskandarov@icloud.com',
      fullName: 'Jamshid Iskandarov',
    );
  }

  @override
  Future<AuthResponseModel> refresh({required String refreshToken}) async {
    await MockLatency.simulate();
    if (refreshToken.isEmpty) {
      throw const SessionExpiredException();
    }
    return _buildResponse(
      email: 'restored@example.com',
      fullName: 'Restored User',
    );
  }

  @override
  Future<void> signOut({required String accessToken}) async {
    await MockLatency.simulate();
  }

  AuthResponseModel _buildResponse({
    required String email,
    required String fullName,
  }) {
    final now = DateTime.now();
    final user = UserModel(
      id: _uuid.v4(),
      fullName: fullName,
      email: email,
      phone:
          '+998 90 ${100 + Random().nextInt(899)} ${1000 + Random().nextInt(8999)}',
      avatarUrl: 'https://i.pravatar.cc/200?u=$email',
      role: UserRole.owner,
      joinedAt: now.subtract(Duration(days: 30 + Random().nextInt(900))),
      isVerified: true,
    );
    final token = AuthTokenModel(
      accessToken: 'mock.${_uuid.v4()}',
      refreshToken: 'mock-refresh.${_uuid.v4()}',
      expiresAt: now.add(_tokenLifetime),
    );
    return AuthResponseModel(user: user, token: token);
  }

  String _nameFromEmail(String email) {
    final local = email.split('@').first;
    final cleaned = local
        .replaceAll(RegExp(r'[._\-+]+'), ' ')
        .replaceAll(RegExp(r'\d+'), '')
        .trim();
    if (cleaned.isEmpty) return 'New User';
    return cleaned
        .split(' ')
        .where((p) => p.isNotEmpty)
        .map((p) => p[0].toUpperCase() + p.substring(1))
        .join(' ');
  }
}
