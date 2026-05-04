part of 'auth_bloc.dart';

enum AuthErrorKind { invalidCredentials, network, sessionExpired, unknown }

@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState.initial() = AuthInitial;
  const factory AuthState.restoring() = AuthRestoring;
  const factory AuthState.authenticating() = AuthAuthenticating;
  const factory AuthState.authenticated(AuthSession session) =
      AuthAuthenticated;
  const factory AuthState.unauthenticated({
    AuthErrorKind? errorKind,
    String? errorMessage,
  }) = AuthUnauthenticated;
}
