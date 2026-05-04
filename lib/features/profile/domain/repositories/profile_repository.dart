import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/profile_snapshot.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ProfileSnapshot>> getProfile(String userId);
}
