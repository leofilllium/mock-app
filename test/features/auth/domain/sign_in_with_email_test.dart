import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mock_app/core/errors/failures.dart';
import 'package:mock_app/features/auth/domain/entities/auth_session.dart';
import 'package:mock_app/features/auth/domain/entities/auth_token.dart';
import 'package:mock_app/features/auth/domain/entities/user.dart';
import 'package:mock_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:mock_app/features/auth/domain/usecases/sign_in_with_email.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late _MockAuthRepository repository;
  late SignInWithEmail useCase;

  setUp(() {
    repository = _MockAuthRepository();
    useCase = SignInWithEmail(repository);
  });

  final session = AuthSession(
    user: User(
      id: 'u1',
      fullName: 'Aziza Karimova',
      email: 'aziza@example.com',
      role: UserRole.owner,
      joinedAt: DateTime(2024),
      isVerified: true,
    ),
    token: AuthToken(
      accessToken: 'a',
      refreshToken: 'r',
      expiresAt: DateTime(2099),
    ),
  );

  test('forwards credentials to repository and returns its result', () async {
    when(
      () => repository.signInWithEmail(
        email: 'aziza@example.com',
        password: 'secret-pw',
      ),
    ).thenAnswer((_) async => Right(session));

    final result = await useCase(
      const SignInWithEmailParams(
        email: 'aziza@example.com',
        password: 'secret-pw',
      ),
    );

    expect(result, Right<Failure, AuthSession>(session));
    verify(
      () => repository.signInWithEmail(
        email: 'aziza@example.com',
        password: 'secret-pw',
      ),
    ).called(1);
  });

  test('propagates failures unchanged', () async {
    when(
      () => repository.signInWithEmail(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async => const Left(InvalidCredentialsFailure()));

    final result = await useCase(
      const SignInWithEmailParams(email: 'x@y.z', password: 'short!'),
    );

    expect(result.isLeft(), true);
  });
}
