import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/usecases/restore_session.dart';
import '../../domain/usecases/sign_in_with_apple.dart';
import '../../domain/usecases/sign_in_with_email.dart';
import '../../domain/usecases/sign_in_with_google.dart';
import '../../domain/usecases/sign_out.dart';
import '../../domain/usecases/sign_up_with_email.dart';

part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required RestoreSession restoreSession,
    required SignInWithEmail signInWithEmail,
    required SignUpWithEmail signUpWithEmail,
    required SignInWithGoogle signInWithGoogle,
    required SignInWithApple signInWithApple,
    required SignOut signOut,
  }) : _restoreSession = restoreSession,
       _signInWithEmail = signInWithEmail,
       _signUpWithEmail = signUpWithEmail,
       _signInWithGoogle = signInWithGoogle,
       _signInWithApple = signInWithApple,
       _signOut = signOut,
       super(const AuthState.initial()) {
    on<AuthAppStarted>(_onAppStarted);
    on<AuthSignInRequested>(_onSignInRequested);
    on<AuthSignUpRequested>(_onSignUpRequested);
    on<AuthGoogleSignInRequested>(_onGoogleSignIn);
    on<AuthAppleSignInRequested>(_onAppleSignIn);
    on<AuthSignOutRequested>(_onSignOut);
    on<AuthSessionExpired>(_onSessionExpired);
  }

  final RestoreSession _restoreSession;
  final SignInWithEmail _signInWithEmail;
  final SignUpWithEmail _signUpWithEmail;
  final SignInWithGoogle _signInWithGoogle;
  final SignInWithApple _signInWithApple;
  final SignOut _signOut;

  Future<void> _onAppStarted(
    AuthAppStarted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.restoring());
    final result = await _restoreSession(const NoParams());
    result.fold(
      (failure) => emit(const AuthState.unauthenticated()),
      (session) => emit(AuthState.authenticated(session)),
    );
  }

  Future<void> _onSignInRequested(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.authenticating());
    final result = await _signInWithEmail(
      SignInWithEmailParams(email: event.email, password: event.password),
    );
    _emitFromResult(result, emit);
  }

  Future<void> _onSignUpRequested(
    AuthSignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.authenticating());
    final result = await _signUpWithEmail(
      SignUpWithEmailParams(
        fullName: event.fullName,
        email: event.email,
        password: event.password,
      ),
    );
    _emitFromResult(result, emit);
  }

  Future<void> _onGoogleSignIn(
    AuthGoogleSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.authenticating());
    final result = await _signInWithGoogle(const NoParams());
    _emitFromResult(result, emit);
  }

  Future<void> _onAppleSignIn(
    AuthAppleSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.authenticating());
    final result = await _signInWithApple(const NoParams());
    _emitFromResult(result, emit);
  }

  Future<void> _onSignOut(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _signOut(const NoParams());
    emit(const AuthState.unauthenticated());
  }

  Future<void> _onSessionExpired(
    AuthSessionExpired event,
    Emitter<AuthState> emit,
  ) async {
    await _signOut(const NoParams());
    emit(
      const AuthState.unauthenticated(errorKind: AuthErrorKind.sessionExpired),
    );
  }

  void _emitFromResult(
    Either<Failure, AuthSession> result,
    Emitter<AuthState> emit,
  ) {
    result.fold(
      (failure) => emit(_failureToState(failure)),
      (session) => emit(AuthState.authenticated(session)),
    );
  }

  AuthState _failureToState(Failure failure) {
    final kind = switch (failure) {
      InvalidCredentialsFailure() => AuthErrorKind.invalidCredentials,
      NetworkFailure() => AuthErrorKind.network,
      SessionExpiredFailure() => AuthErrorKind.sessionExpired,
      _ => AuthErrorKind.unknown,
    };
    return AuthState.unauthenticated(
      errorKind: kind,
      errorMessage: failure.message,
    );
  }
}
