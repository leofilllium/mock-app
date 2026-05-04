import '../models/profile_snapshot_model.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileSnapshotModel> getProfile(String userId);
}
