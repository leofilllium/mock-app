import 'package:equatable/equatable.dart';

import 'auth_token.dart';
import 'user.dart';

class AuthSession extends Equatable {
  const AuthSession({required this.user, required this.token});

  final User user;
  final AuthToken token;

  @override
  List<Object?> get props => [user, token];
}
