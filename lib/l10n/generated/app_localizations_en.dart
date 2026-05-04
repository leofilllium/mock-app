// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Mock';

  @override
  String get authSignInTitle => 'Sign in';

  @override
  String get authSignUpTitle => 'Create account';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authNameLabel => 'Full name';

  @override
  String get authSignInCta => 'Sign in';

  @override
  String get authSignUpCta => 'Create account';

  @override
  String get authSwitchToSignUp => 'No account? Create one.';

  @override
  String get authSwitchToSignIn => 'Already have an account? Sign in.';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authOrDivider => 'or';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authValidationEmailRequired => 'Email is required.';

  @override
  String get authValidationEmailInvalid => 'Enter a valid email address.';

  @override
  String get authValidationPasswordRequired => 'Password is required.';

  @override
  String get authValidationPasswordTooShort =>
      'Password must be at least 6 characters.';

  @override
  String get authValidationNameRequired => 'Name is required.';

  @override
  String get authErrorInvalidCredentials =>
      'The credentials you entered are incorrect.';

  @override
  String get authErrorNetwork =>
      'Connection failed. Check your network and try again.';

  @override
  String get authErrorUnknown => 'Something went wrong. Please try again.';

  @override
  String get authSessionExpired =>
      'Your session expired. Please sign in again.';

  @override
  String get homeTabMain => 'Main';

  @override
  String get homeTabSettings => 'Settings';

  @override
  String get profileVerified => 'Verified';

  @override
  String get profileUnverified => 'Unverified';

  @override
  String profileMemberSince(String date) {
    return 'Member since $date';
  }

  @override
  String get profileBusinessesHeading => 'Businesses';

  @override
  String get profileBusinessesEmptyTitle => 'No businesses yet.';

  @override
  String get profileBusinessesEmptyAction => 'Add your first one.';

  @override
  String profileBusinessEmployees(int count) {
    return '$count employees';
  }

  @override
  String profileBusinessRevenuePerMonth(String amount) {
    return '$amount/mo';
  }

  @override
  String get profileStatusActive => 'Active';

  @override
  String get profileStatusSuspended => 'Suspended';

  @override
  String get profileStatusPending => 'Pending';

  @override
  String get profileLoadError => 'Couldn\'t load your profile.';

  @override
  String get profileRetry => 'Retry';

  @override
  String get settingsAppearanceHeading => 'Appearance';

  @override
  String get settingsThemeLabel => 'Theme';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguageHeading => 'Language';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageRussian => 'Русский';

  @override
  String get settingsLanguageUzbek => 'O\'zbek';

  @override
  String get settingsAccountHeading => 'Account';

  @override
  String get settingsLogout => 'Sign out';

  @override
  String get settingsLogoutConfirmTitle => 'Sign out?';

  @override
  String get settingsLogoutConfirmBody =>
      'You\'ll need to sign in again to access your account.';

  @override
  String get settingsLogoutConfirmCta => 'Sign out';

  @override
  String get settingsCancel => 'Cancel';

  @override
  String get settingsAboutHeading => 'About';

  @override
  String settingsAboutVersion(String version) {
    return 'Version $version';
  }
}
