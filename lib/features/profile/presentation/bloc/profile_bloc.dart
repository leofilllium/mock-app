import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/profile_snapshot.dart';
import '../../domain/usecases/get_profile.dart';

part 'profile_bloc.freezed.dart';
part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc({required GetProfile getProfile, required this.userId})
    : _getProfile = getProfile,
      super(const ProfileState.initial()) {
    on<ProfileRequested>(_onRequested);
    on<ProfileRefreshed>(_onRefreshed);
  }

  final GetProfile _getProfile;
  final String userId;

  Future<void> _onRequested(
    ProfileRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileState.loading());
    final result = await _getProfile(GetProfileParams(userId: userId));
    result.fold(
      (failure) => emit(ProfileState.failure(_kindFor(failure))),
      (snapshot) => emit(ProfileState.loaded(snapshot)),
    );
  }

  Future<void> _onRefreshed(
    ProfileRefreshed event,
    Emitter<ProfileState> emit,
  ) async {
    final result = await _getProfile(GetProfileParams(userId: userId));
    result.fold((failure) {
      if (state is! ProfileLoaded) {
        emit(ProfileState.failure(_kindFor(failure)));
      }
    }, (snapshot) => emit(ProfileState.loaded(snapshot)));
  }

  ProfileErrorKind _kindFor(Failure failure) => switch (failure) {
    NetworkFailure() => ProfileErrorKind.network,
    ServerFailure() => ProfileErrorKind.server,
    _ => ProfileErrorKind.unknown,
  };
}
