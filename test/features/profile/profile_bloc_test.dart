import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mock_app/core/errors/failures.dart';
import 'package:mock_app/features/auth/domain/entities/user.dart';
import 'package:mock_app/features/profile/domain/entities/profile_snapshot.dart';
import 'package:mock_app/features/profile/domain/usecases/get_profile.dart';
import 'package:mock_app/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockGet extends Mock implements GetProfile {}

class _FakeParams extends Fake implements GetProfileParams {}

void main() {
  late _MockGet getProfile;

  setUpAll(() => registerFallbackValue(_FakeParams()));
  setUp(() => getProfile = _MockGet());

  final snapshot = ProfileSnapshot(
    user: User(
      id: 'u1',
      fullName: 'Aziza',
      email: 'a@example.com',
      role: UserRole.owner,
      joinedAt: DateTime(2024),
      isVerified: true,
    ),
    businesses: const [],
  );

  blocTest<ProfileBloc, ProfileState>(
    'emits loading then loaded on success',
    build: () {
      when(() => getProfile(any())).thenAnswer((_) async => Right(snapshot));
      return ProfileBloc(getProfile: getProfile, userId: 'u1');
    },
    act: (bloc) => bloc.add(const ProfileEvent.requested()),
    expect: () => [const ProfileState.loading(), ProfileState.loaded(snapshot)],
  );

  blocTest<ProfileBloc, ProfileState>(
    'maps NetworkFailure to network kind',
    build: () {
      when(
        () => getProfile(any()),
      ).thenAnswer((_) async => const Left(NetworkFailure()));
      return ProfileBloc(getProfile: getProfile, userId: 'u1');
    },
    act: (bloc) => bloc.add(const ProfileEvent.requested()),
    expect: () => [
      const ProfileState.loading(),
      const ProfileState.failure(ProfileErrorKind.network),
    ],
  );
}
