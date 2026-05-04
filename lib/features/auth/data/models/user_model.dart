import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.fullName,
    required super.email,
    required super.role,
    required super.joinedAt,
    required super.isVerified,
    super.phone,
    super.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'] as String,
    fullName: json['full_name'] as String,
    email: json['email'] as String,
    phone: json['phone'] as String?,
    avatarUrl: json['avatar_url'] as String?,
    role: _roleFromString(json['role'] as String),
    joinedAt: DateTime.parse(json['joined_at'] as String),
    isVerified: json['is_verified'] as bool,
  );

  factory UserModel.fromEntity(User entity) => UserModel(
    id: entity.id,
    fullName: entity.fullName,
    email: entity.email,
    phone: entity.phone,
    avatarUrl: entity.avatarUrl,
    role: entity.role,
    joinedAt: entity.joinedAt,
    isVerified: entity.isVerified,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'full_name': fullName,
    'email': email,
    'phone': phone,
    'avatar_url': avatarUrl,
    'role': role.name,
    'joined_at': joinedAt.toIso8601String(),
    'is_verified': isVerified,
  };

  static UserRole _roleFromString(String value) => UserRole.values.firstWhere(
    (r) => r.name == value,
    orElse: () => UserRole.viewer,
  );
}
