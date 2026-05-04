import 'package:equatable/equatable.dart';

import '../../../auth/domain/entities/user.dart';
import 'business.dart';

class ProfileSnapshot extends Equatable {
  const ProfileSnapshot({required this.user, required this.businesses});

  final User user;
  final List<Business> businesses;

  @override
  List<Object?> get props => [user, businesses];
}
