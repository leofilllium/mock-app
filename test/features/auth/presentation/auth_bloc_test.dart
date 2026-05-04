import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mock_app/core/errors/failures.dart';
import 'package:mock_app/core/usecases/usecase.dart';
import 'package:mock_app/features/auth/domain/entities/auth_session.dart';
import 'package:mock_app/features/auth/domain/entities/auth_token.dart';
import 'package:mock_app/features/auth/domain/entities/user.dart';
import 'package:mock_app/features/auth/domain/usecases/restore_session.dart';
import 'package:mock_app/features/auth/domain/usecases/sign_in_with_apple.dart';
import 'package:mock_app/features/auth/domain/usecases/sign_in_with_email.dart';
import 'package:mock_app/features/auth/domain/usecases/sign_in_with_google.dart';
import 'package:mock_app/features/auth/domain/usecases/sign_out.dart';
import 'package:mock_app/features/auth/domain/usecases/sign_up_with_email.dart';
import 'package:mock_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _Restore extends Mock implements RestoreSession {}

class _SignIn extends Mock implements SignInWithEmail {}

class _SignUp extends Mock implements SignUpWithEmail {}

class _SignInGoogle extends Mock implements SignInWithGoogle {}

class _SignInApple extends Mock implements SignInWithApple {}

class _SignOut extends Mock implements SignOut {}

class _FakeSignInParams extends Fake implements SignInWithEmailParams {}

class _FakeNoParams extends Fake implements NoParams {}

void main() {
  late _Restore restore;
  late _SignIn signIn;
  late _SignUp signUp;
  late _SignInGoogle google;
  late _SignInApple apple;
  late _SignOut signOut;

  setUpAll(() {
    registerFallbackValue(_FakeSignInParams());
    registerFallbackValue(_FakeNoParams());
  });

  final session = AuthSession(
    user: User(
      id: 'u1',
      fullName: 'Test User',
      email: 'test@example.com',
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

  AuthBloc build() => AuthBloc(
    restoreSession: restore,
    signInWithEmail: signIn,
    signUpWithEmail: signUp,
    signInWithGoogle: google,
    signInWithApple: apple,
    signOut: signOut,
  );

  setUp(() {
    restore = _Restore();
    signIn = _SignIn();
    signUp = _SignUp();
    google = _SignInGoogle();
    apple = _SignInApple();
    signOut = _SignOut();
  });

  blocTest<AuthBloc, AuthState>(
    'authenticated → sign-in success path emits authenticating then '
    'authenticated',
    build: () {
      when(() => signIn(any())).thenAnswer((_) async => Right(session));
      return build();
    },
    act: (bloc) => bloc.add(
      const AuthEvent.signInRequested(
        email: 'test@example.com',
        password: 'secret-pw',
      ),
    ),
    expect: () => [
      const AuthState.authenticating(),
      AuthState.authenticated(session),
    ],
  );

  blocTest<AuthBloc, AuthState>(
    'invalid credentials maps to unauthenticated with invalidCredentials kind',
    build: () {
      when(
        () => signIn(any()),
      ).thenAnswer((_) async => const Left(InvalidCredentialsFailure()));
      return build();
    },
    act: (bloc) => bloc.add(
      const AuthEvent.signInRequested(email: 'x@y.z', password: 'wrong-pw'),
    ),
    expect: () => [
      const AuthState.authenticating(),
      const AuthState.unauthenticated(
        errorKind: AuthErrorKind.invalidCredentials,
      ),
    ],
  );

  blocTest<AuthBloc, AuthState>(
    'app start with no session ends up unauthenticated',
    build: () {
      when(
        () => restore(any()),
      ).thenAnswer((_) async => const Left(SessionExpiredFailure()));
      return build();
    },
    act: (bloc) => bloc.add(const AuthEvent.appStarted()),
    expect: () => [
      const AuthState.restoring(),
      const AuthState.unauthenticated(),
    ],
  );
}
