part of 'profile_bloc.dart';

enum ProfileErrorKind { network, server, unknown }

@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = ProfileInitial;
  const factory ProfileState.loading() = ProfileLoading;
  const factory ProfileState.loaded(ProfileSnapshot snapshot) = ProfileLoaded;
  const factory ProfileState.failure(ProfileErrorKind kind) = ProfileFailure;
}
