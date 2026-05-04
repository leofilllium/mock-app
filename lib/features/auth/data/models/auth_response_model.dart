import 'auth_token_model.dart';
import 'user_model.dart';

class AuthResponseModel {
  const AuthResponseModel({required this.user, required this.token});

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      AuthResponseModel(
        user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
        token: AuthTokenModel.fromJson(json['token'] as Map<String, dynamic>),
      );

  final UserModel user;
  final AuthTokenModel token;

  Map<String, dynamic> toJson() => {
    'user': user.toJson(),
    'token': token.toJson(),
  };
}
