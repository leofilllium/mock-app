import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/auth_response_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required AuthRemoteDataSource remote,
    required AuthLocalDataSource local,
    required NetworkInfo networkInfo,
  }) : _remote = remote,
       _local = local,
       _networkInfo = networkInfo;

  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, AuthSession>> signInWithEmail({
    required String email,
    required String password,
  }) =>
      _attempt(() => _remote.signInWithEmail(email: email, password: password));

  @override
  Future<Either<Failure, AuthSession>> signUpWithEmail({
    required String fullName,
    required String email,
    required String password,
  }) => _attempt(
    () => _remote.signUpWithEmail(
      fullName: fullName,
      email: email,
      password: password,
    ),
  );

  @override
  Future<Either<Failure, AuthSession>> signInWithGoogle() =>
      _attempt(_remote.signInWithGoogle);

  @override
  Future<Either<Failure, AuthSession>> signInWithApple() =>
      _attempt(_remote.signInWithApple);

  @override
  Future<Either<Failure, Unit>> signOut() async {
    try {
      final cached = await _local.getCachedSession();
      if (cached != null) {
        try {
          await _remote.signOut(accessToken: cached.token.accessToken);
        } on Exception {
          /* swallow — we still clear locally */
        }
      }
      await _local.clearSession();
      return const Right(unit);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } on Exception catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthSession>> restoreSession() async {
    try {
      final cached = await _local.getCachedSession();
      if (cached == null) {
        return const Left(SessionExpiredFailure('No cached session.'));
      }
      if (!cached.token.isExpiringSoon) {
        return Right(_toEntity(cached));
      }
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }
      final refreshed = await _remote.refresh(
        refreshToken: cached.token.refreshToken,
      );
      await _local.cacheSession(refreshed);
      return Right(_toEntity(refreshed));
    } on SessionExpiredException catch (e) {
      await _local.clearSession();
      return Left(SessionExpiredFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } on Exception catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  Future<Either<Failure, AuthSession>> _attempt(
    Future<AuthResponseModel> Function() request,
  ) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      final response = await request();
      await _local.cacheSession(response);
      return Right(_toEntity(response));
    } on InvalidCredentialsException catch (e) {
      return Left(InvalidCredentialsFailure(e.message));
    } on SessionExpiredException catch (e) {
      return Left(SessionExpiredFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  AuthSession _toEntity(AuthResponseModel response) =>
      AuthSession(user: response.user, token: response.token);
}
