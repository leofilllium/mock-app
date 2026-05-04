import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/datasources/mock_auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/restore_session.dart';
import '../../features/auth/domain/usecases/sign_in_with_apple.dart';
import '../../features/auth/domain/usecases/sign_in_with_email.dart';
import '../../features/auth/domain/usecases/sign_in_with_google.dart';
import '../../features/auth/domain/usecases/sign_out.dart';
import '../../features/auth/domain/usecases/sign_up_with_email.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/profile/data/datasources/mock_profile_remote_datasource.dart';
import '../../features/profile/data/datasources/profile_remote_datasource.dart';
import '../../features/profile/data/repositories/profile_repository_impl.dart';
import '../../features/profile/domain/repositories/profile_repository.dart';
import '../../features/profile/domain/usecases/get_profile.dart';
import '../../features/settings/data/repositories/settings_repository_impl.dart';
import '../../features/settings/domain/repositories/settings_repository.dart';
import '../../features/settings/presentation/cubit/locale_cubit.dart';
import '../../features/settings/presentation/cubit/theme_cubit.dart';
import '../network/dio_client.dart';
import '../network/network_info.dart';
import '../storage/preferences.dart';
import '../storage/secure_storage.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  final sharedPrefs = await SharedPreferences.getInstance();
  getIt
    ..registerSingleton<SharedPreferences>(sharedPrefs)
    ..registerSingleton<FlutterSecureStorage>(const FlutterSecureStorage())
    ..registerSingleton<Connectivity>(Connectivity());

  getIt
    ..registerSingleton<Preferences>(PreferencesImpl(getIt()))
    ..registerSingleton<SecureStorage>(SecureStorageImpl(getIt()))
    ..registerSingleton<NetworkInfo>(NetworkInfoImpl(getIt()))
    ..registerSingleton<DioClient>(DioClient(getIt()));

  getIt
    ..registerLazySingleton<AuthRemoteDataSource>(MockAuthRemoteDataSource.new)
    ..registerLazySingleton<AuthLocalDataSource>(
      () => AuthLocalDataSourceImpl(getIt()),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        remote: getIt(),
        local: getIt(),
        networkInfo: getIt(),
      ),
    )
    ..registerFactory<SignInWithEmail>(() => SignInWithEmail(getIt()))
    ..registerFactory<SignUpWithEmail>(() => SignUpWithEmail(getIt()))
    ..registerFactory<SignInWithGoogle>(() => SignInWithGoogle(getIt()))
    ..registerFactory<SignInWithApple>(() => SignInWithApple(getIt()))
    ..registerFactory<SignOut>(() => SignOut(getIt()))
    ..registerFactory<RestoreSession>(() => RestoreSession(getIt()))
    ..registerLazySingleton<AuthBloc>(
      () => AuthBloc(
        restoreSession: getIt(),
        signInWithEmail: getIt(),
        signUpWithEmail: getIt(),
        signInWithGoogle: getIt(),
        signInWithApple: getIt(),
        signOut: getIt(),
      ),
    );

  getIt.registerLazySingleton<ProfileRemoteDataSource>(
    () => MockProfileRemoteDataSource(getIt()),
  );
  getIt
    ..registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(remote: getIt(), networkInfo: getIt()),
    )
    ..registerFactory<GetProfile>(() => GetProfile(getIt()));

  getIt
    ..registerLazySingleton<SettingsRepository>(
      () => SettingsRepositoryImpl(getIt()),
    )
    ..registerLazySingleton<ThemeCubit>(() => ThemeCubit(getIt()))
    ..registerLazySingleton<LocaleCubit>(() => LocaleCubit(getIt()));
}
