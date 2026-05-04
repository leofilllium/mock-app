// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get appName => 'Mock';

  @override
  String get authSignInTitle => 'Kirish';

  @override
  String get authSignUpTitle => 'Hisob yaratish';

  @override
  String get authEmailLabel => 'Elektron pochta';

  @override
  String get authPasswordLabel => 'Parol';

  @override
  String get authNameLabel => 'To\'liq ism';

  @override
  String get authSignInCta => 'Kirish';

  @override
  String get authSignUpCta => 'Hisob yaratish';

  @override
  String get authSwitchToSignUp => 'Hisobingiz yo\'qmi? Yarating.';

  @override
  String get authSwitchToSignIn => 'Hisobingiz bormi? Kiring.';

  @override
  String get authContinueWithGoogle => 'Google bilan davom etish';

  @override
  String get authContinueWithApple => 'Apple bilan davom etish';

  @override
  String get authOrDivider => 'yoki';

  @override
  String get authForgotPassword => 'Parolni unutdingizmi?';

  @override
  String get authValidationEmailRequired => 'Elektron pochtani kiriting.';

  @override
  String get authValidationEmailInvalid => 'To\'g\'ri manzilni kiriting.';

  @override
  String get authValidationPasswordRequired => 'Parolni kiriting.';

  @override
  String get authValidationPasswordTooShort => 'Kamida 6 ta belgi.';

  @override
  String get authValidationNameRequired => 'Ismni kiriting.';

  @override
  String get authErrorInvalidCredentials => 'Ma\'lumotlar noto\'g\'ri.';

  @override
  String get authErrorNetwork => 'Aloqa yo\'q. Tarmoqni tekshiring.';

  @override
  String get authErrorUnknown => 'Xatolik yuz berdi. Qayta urinib ko\'ring.';

  @override
  String get authSessionExpired => 'Sessiya tugadi. Qayta kiring.';

  @override
  String get homeTabMain => 'Asosiy';

  @override
  String get homeTabSettings => 'Sozlamalar';

  @override
  String get profileVerified => 'Tasdiqlangan';

  @override
  String get profileUnverified => 'Tasdiqlanmagan';

  @override
  String profileMemberSince(String date) {
    return '$date dan beri';
  }

  @override
  String get profileBusinessesHeading => 'Bizneslar';

  @override
  String get profileBusinessesEmptyTitle => 'Hozircha bizneslar yo\'q.';

  @override
  String get profileBusinessesEmptyAction => 'Birinchisini qo\'shing.';

  @override
  String profileBusinessEmployees(int count) {
    return '$count xodim';
  }

  @override
  String profileBusinessRevenuePerMonth(String amount) {
    return '$amount/oy';
  }

  @override
  String get profileStatusActive => 'Faol';

  @override
  String get profileStatusSuspended => 'To\'xtatilgan';

  @override
  String get profileStatusPending => 'Kutilmoqda';

  @override
  String get profileLoadError => 'Profil yuklanmadi.';

  @override
  String get profileRetry => 'Qayta urinish';

  @override
  String get settingsAppearanceHeading => 'Ko\'rinish';

  @override
  String get settingsThemeLabel => 'Mavzu';

  @override
  String get settingsThemeSystem => 'Tizim';

  @override
  String get settingsThemeLight => 'Yorug\'';

  @override
  String get settingsThemeDark => 'Qorong\'i';

  @override
  String get settingsLanguageHeading => 'Til';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageRussian => 'Русский';

  @override
  String get settingsLanguageUzbek => 'O\'zbek';

  @override
  String get settingsAccountHeading => 'Hisob';

  @override
  String get settingsLogout => 'Chiqish';

  @override
  String get settingsLogoutConfirmTitle => 'Chiqasizmi?';

  @override
  String get settingsLogoutConfirmBody =>
      'Qayta kirish uchun ma\'lumotlar talab qilinadi.';

  @override
  String get settingsLogoutConfirmCta => 'Chiqish';

  @override
  String get settingsCancel => 'Bekor qilish';

  @override
  String get settingsAboutHeading => 'Ilova haqida';

  @override
  String settingsAboutVersion(String version) {
    return 'Versiya $version';
  }
}
