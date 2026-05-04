import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

class SignUpWithEmail implements UseCase<AuthSession, SignUpWithEmailParams> {
  SignUpWithEmail(this._repository);
  final AuthRepository _repository;

  @override
  Future<Either<Failure, AuthSession>> call(SignUpWithEmailParams params) =>
      _repository.signUpWithEmail(
        fullName: params.fullName,
        email: params.email,
        password: params.password,
      );
}

class SignUpWithEmailParams extends Equatable {
  const SignUpWithEmailParams({
    required this.fullName,
    required this.email,
    required this.password,
  });
  final String fullName;
  final String email;
  final String password;
  @override
  List<Object?> get props => [fullName, email, password];
}
