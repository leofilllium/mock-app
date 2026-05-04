import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/profile_snapshot.dart';
import '../repositories/profile_repository.dart';

class GetProfile implements UseCase<ProfileSnapshot, GetProfileParams> {
  GetProfile(this._repository);
  final ProfileRepository _repository;

  @override
  Future<Either<Failure, ProfileSnapshot>> call(GetProfileParams params) =>
      _repository.getProfile(params.userId);
}

class GetProfileParams extends Equatable {
  const GetProfileParams({required this.userId});
  final String userId;
  @override
  List<Object?> get props => [userId];
}
