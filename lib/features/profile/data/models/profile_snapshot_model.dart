import '../../../auth/data/models/user_model.dart';
import '../../domain/entities/profile_snapshot.dart';
import 'business_model.dart';

class ProfileSnapshotModel extends ProfileSnapshot {
  const ProfileSnapshotModel({
    required UserModel super.user,
    required List<BusinessModel> super.businesses,
  });

  factory ProfileSnapshotModel.fromJson(Map<String, dynamic> json) =>
      ProfileSnapshotModel(
        user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
        businesses: (json['businesses'] as List<dynamic>)
            .map((e) => BusinessModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}
