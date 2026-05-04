import 'package:bloc/bloc.dart';

import '../../domain/entities/app_locale.dart';
import '../../domain/repositories/settings_repository.dart';

class LocaleCubit extends Cubit<AppLocale> {
  LocaleCubit(this._repository) : super(_repository.getLocale());

  final SettingsRepository _repository;

  Future<void> change(AppLocale locale) async {
    if (locale == state) return;
    await _repository.setLocale(locale);
    emit(locale);
  }
}
