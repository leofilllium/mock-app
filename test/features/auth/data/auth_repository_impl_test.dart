import 'package:flutter_test/flutter_test.dart';
import 'package:mock_app/core/errors/exceptions.dart';
import 'package:mock_app/core/errors/failures.dart';
import 'package:mock_app/core/network/network_info.dart';
import 'package:mock_app/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:mock_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:mock_app/features/auth/data/models/auth_response_model.dart';
import 'package:mock_app/features/auth/data/models/auth_token_model.dart';
import 'package:mock_app/features/auth/data/models/user_model.dart';
import 'package:mock_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:mock_app/features/auth/domain/entities/user.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements AuthRemoteDataSource {}

class _MockLocal extends Mock implements AuthLocalDataSource {}

class _MockNetwork extends Mock implements NetworkInfo {}

class _FakeAuthResponse extends Fake implements AuthResponseModel {}

void main() {
  late _MockRemote remote;
  late _MockLocal local;
  late _MockNetwork network;
  late AuthRepositoryImpl repository;

  final response = AuthResponseModel(
    user: UserModel(
      id: 'u1',
      fullName: 'Test User',
      email: 'test@example.com',
      role: UserRole.owner,
      joinedAt: DateTime(2024),
      isVerified: true,
    ),
    token: AuthTokenModel(
      accessToken: 'a',
      refreshToken: 'r',
      expiresAt: DateTime(2099),
    ),
  );

  setUpAll(() => registerFallbackValue(_FakeAuthResponse()));

  setUp(() {
    remote = _MockRemote();
    local = _MockLocal();
    network = _MockNetwork();
    repository = AuthRepositoryImpl(
      remote: remote,
      local: local,
      networkInfo: network,
    );
    when(() => network.isConnected).thenAnswer((_) async => true);
    when(() => local.cacheSession(any())).thenAnswer((_) async {});
  });

  group('signInWithEmail', () {
    test('caches session and returns Right on success', () async {
      when(
        () => remote.signInWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => response);

      final result = await repository.signInWithEmail(
        email: 'test@example.com',
        password: 'secret-pw',
      );

      expect(result.isRight(), true);
      verify(() => local.cacheSession(response)).called(1);
    });

    test('returns InvalidCredentialsFailure on bad creds', () async {
      when(
        () => remote.signInWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(const InvalidCredentialsException());

      final result = await repository.signInWithEmail(
        email: 'x@y.z',
        password: 'wrong-pw',
      );

      expect(
        result.fold((f) => f, (_) => null),
        isA<InvalidCredentialsFailure>(),
      );
      verifyNever(() => local.cacheSession(any()));
    });

    test('returns NetworkFailure when offline', () async {
      when(() => network.isConnected).thenAnswer((_) async => false);

      final result = await repository.signInWithEmail(
        email: 'x@y.z',
        password: 'long-pw',
      );

      expect(result.fold((f) => f, (_) => null), isA<NetworkFailure>());
      verifyNever(
        () => remote.signInWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      );
    });
  });

  group('signOut', () {
    test('clears session even if remote sign-out fails', () async {
      when(() => local.getCachedSession()).thenAnswer((_) async => response);
      when(
        () => remote.signOut(accessToken: any(named: 'accessToken')),
      ).thenThrow(const NetworkException());
      when(() => local.clearSession()).thenAnswer((_) async {});

      final result = await repository.signOut();

      expect(result.isRight(), true);
      verify(() => local.clearSession()).called(1);
    });
  });
}
