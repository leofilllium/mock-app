import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

class SignInWithGoogle implements UseCase<AuthSession, NoParams> {
  SignInWithGoogle(this._repository);
  final AuthRepository _repository;

  @override
  Future<Either<Failure, AuthSession>> call(NoParams params) =>
      _repository.signInWithGoogle();
}
