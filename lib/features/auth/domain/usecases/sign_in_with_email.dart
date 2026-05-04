import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

class SignInWithEmail implements UseCase<AuthSession, SignInWithEmailParams> {
  SignInWithEmail(this._repository);
  final AuthRepository _repository;

  @override
  Future<Either<Failure, AuthSession>> call(SignInWithEmailParams params) =>
      _repository.signInWithEmail(
        email: params.email,
        password: params.password,
      );
}

class SignInWithEmailParams extends Equatable {
  const SignInWithEmailParams({required this.email, required this.password});
  final String email;
  final String password;
  @override
  List<Object?> get props => [email, password];
}
