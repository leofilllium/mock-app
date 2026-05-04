import '../constants/app_constants.dart';

class Validators {
  Validators._();

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  static bool isEmail(String value) => _emailRegex.hasMatch(value.trim());

  static bool isPasswordStrongEnough(String value) =>
      value.length >= AppConstants.minPasswordLength;

  static bool isNonEmpty(String value) => value.trim().isNotEmpty;
}
