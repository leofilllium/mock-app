import 'dart:convert';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/storage/secure_storage.dart';
import '../models/auth_response_model.dart';
import '../models/auth_token_model.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheSession(AuthResponseModel session);
  Future<AuthResponseModel?> getCachedSession();
  Future<void> clearSession();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl(this._storage);

  static const String _userKey = 'auth.user_json';
  static const String _tokenKey = 'auth.token_json';

  final SecureStorage _storage;

  @override
  Future<void> cacheSession(AuthResponseModel session) async {
    await _storage.write(_userKey, jsonEncode(session.user.toJson()));
    await _storage.write(_tokenKey, jsonEncode(session.token.toJson()));
    await _storage.write(
      AppConstants.storageKeyAccessToken,
      session.token.accessToken,
    );
    await _storage.write(
      AppConstants.storageKeyRefreshToken,
      session.token.refreshToken,
    );
    await _storage.write(AppConstants.storageKeyUserId, session.user.id);
    await _storage.write(
      AppConstants.storageKeyTokenExpiry,
      session.token.expiresAt.toIso8601String(),
    );
  }

  @override
  Future<AuthResponseModel?> getCachedSession() async {
    final userJson = await _storage.read(_userKey);
    final tokenJson = await _storage.read(_tokenKey);
    if (userJson == null || tokenJson == null) return null;

    try {
      final user = UserModel.fromJson(
        jsonDecode(userJson) as Map<String, dynamic>,
      );
      final token = AuthTokenModel.fromJson(
        jsonDecode(tokenJson) as Map<String, dynamic>,
      );
      return AuthResponseModel(user: user, token: token);
    } on FormatException catch (e) {
      throw CacheException('Cached session is corrupt: $e');
    }
  }

  @override
  Future<void> clearSession() async {
    await _storage.delete(_userKey);
    await _storage.delete(_tokenKey);
    await _storage.delete(AppConstants.storageKeyAccessToken);
    await _storage.delete(AppConstants.storageKeyRefreshToken);
    await _storage.delete(AppConstants.storageKeyUserId);
    await _storage.delete(AppConstants.storageKeyTokenExpiry);
  }
}
