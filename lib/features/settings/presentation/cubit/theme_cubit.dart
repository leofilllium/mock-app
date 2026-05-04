import 'package:bloc/bloc.dart';

import '../../domain/entities/app_theme_mode.dart';
import '../../domain/repositories/settings_repository.dart';

class ThemeCubit extends Cubit<AppThemeMode> {
  ThemeCubit(this._repository) : super(_repository.getThemeMode());

  final SettingsRepository _repository;

  Future<void> change(AppThemeMode mode) async {
    if (mode == state) return;
    await _repository.setThemeMode(mode);
    emit(mode);
  }
}
