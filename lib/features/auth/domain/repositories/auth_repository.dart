import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/auth_session.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthSession>> signInWithEmail({
    required String email,
    required String password,
  });

  Future<Either<Failure, AuthSession>> signUpWithEmail({
    required String fullName,
    required String email,
    required String password,
  });

  Future<Either<Failure, AuthSession>> signInWithGoogle();

  Future<Either<Failure, AuthSession>> signInWithApple();

  Future<Either<Failure, Unit>> signOut();

  Future<Either<Failure, AuthSession>> restoreSession();
}
