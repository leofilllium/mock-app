// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Mock';

  @override
  String get authSignInTitle => 'Войти';

  @override
  String get authSignUpTitle => 'Создать аккаунт';

  @override
  String get authEmailLabel => 'Электронная почта';

  @override
  String get authPasswordLabel => 'Пароль';

  @override
  String get authNameLabel => 'Полное имя';

  @override
  String get authSignInCta => 'Войти';

  @override
  String get authSignUpCta => 'Создать аккаунт';

  @override
  String get authSwitchToSignUp => 'Нет аккаунта? Создайте его.';

  @override
  String get authSwitchToSignIn => 'Уже есть аккаунт? Войти.';

  @override
  String get authContinueWithGoogle => 'Продолжить с Google';

  @override
  String get authContinueWithApple => 'Продолжить с Apple';

  @override
  String get authOrDivider => 'или';

  @override
  String get authForgotPassword => 'Забыли пароль?';

  @override
  String get authValidationEmailRequired => 'Введите электронную почту.';

  @override
  String get authValidationEmailInvalid => 'Введите корректный адрес.';

  @override
  String get authValidationPasswordRequired => 'Введите пароль.';

  @override
  String get authValidationPasswordTooShort => 'Минимум 6 символов.';

  @override
  String get authValidationNameRequired => 'Введите имя.';

  @override
  String get authErrorInvalidCredentials => 'Неверные учётные данные.';

  @override
  String get authErrorNetwork => 'Нет соединения. Проверьте сеть и повторите.';

  @override
  String get authErrorUnknown => 'Что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get authSessionExpired => 'Сессия истекла. Войдите заново.';

  @override
  String get homeTabMain => 'Главная';

  @override
  String get homeTabSettings => 'Настройки';

  @override
  String get profileVerified => 'Подтверждён';

  @override
  String get profileUnverified => 'Не подтверждён';

  @override
  String profileMemberSince(String date) {
    return 'С $date';
  }

  @override
  String get profileBusinessesHeading => 'Бизнесы';

  @override
  String get profileBusinessesEmptyTitle => 'Пока нет бизнесов.';

  @override
  String get profileBusinessesEmptyAction => 'Добавьте первый.';

  @override
  String profileBusinessEmployees(int count) {
    return '$count сотр.';
  }

  @override
  String profileBusinessRevenuePerMonth(String amount) {
    return '$amount/мес';
  }

  @override
  String get profileStatusActive => 'Активен';

  @override
  String get profileStatusSuspended => 'Приостановлен';

  @override
  String get profileStatusPending => 'Ожидает';

  @override
  String get profileLoadError => 'Не удалось загрузить профиль.';

  @override
  String get profileRetry => 'Повторить';

  @override
  String get settingsAppearanceHeading => 'Оформление';

  @override
  String get settingsThemeLabel => 'Тема';

  @override
  String get settingsThemeSystem => 'Системная';

  @override
  String get settingsThemeLight => 'Светлая';

  @override
  String get settingsThemeDark => 'Тёмная';

  @override
  String get settingsLanguageHeading => 'Язык';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageRussian => 'Русский';

  @override
  String get settingsLanguageUzbek => 'O\'zbek';

  @override
  String get settingsAccountHeading => 'Аккаунт';

  @override
  String get settingsLogout => 'Выйти';

  @override
  String get settingsLogoutConfirmTitle => 'Выйти из аккаунта?';

  @override
  String get settingsLogoutConfirmBody =>
      'Чтобы войти снова, потребуются учётные данные.';

  @override
  String get settingsLogoutConfirmCta => 'Выйти';

  @override
  String get settingsCancel => 'Отмена';

  @override
  String get settingsAboutHeading => 'О приложении';

  @override
  String settingsAboutVersion(String version) {
    return 'Версия $version';
  }
}
