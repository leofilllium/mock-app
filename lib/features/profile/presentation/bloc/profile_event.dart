part of 'profile_bloc.dart';

@freezed
sealed class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.requested() = ProfileRequested;
  const factory ProfileEvent.refreshed() = ProfileRefreshed;
}
