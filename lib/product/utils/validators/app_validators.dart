import 'package:easy_localization/easy_localization.dart';
import 'package:notes_app/product/init/language/locale_keys.g.dart';

final class AppValidators {
  const AppValidators._();

  // ---------- Email ----------
  static final RegExp _emailRegExp = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return LocaleKeys.validators_emailRequired.tr();
    }
    final v = value.trim();
    if (!_emailRegExp.hasMatch(v)) {
      return LocaleKeys.validators_emailInvalid.tr();
    }
    return null;
  }

  static bool isValidEmail(String? value) {
    if (value == null) return false;
    return _emailRegExp.hasMatch(value.trim());
  }

  // ---------- Username ----------
  static final RegExp _usernameRegExp = RegExp(r'^[a-zA-Z0-9_.]{3,20}$');

  static String? validateUsername(String? value) {
    if (value == null || value.trim().isEmpty) {
      return LocaleKeys.validators_usernameRequired.tr();
    }
    final v = value.trim();
    if (!_usernameRegExp.hasMatch(v)) {
      return LocaleKeys.validators_usernameInvalid.tr();
    }
    return null;
  }

  static bool isValidUsername(String? value) {
    if (value == null) return false;
    return _usernameRegExp.hasMatch(value.trim());
  }

  // ---------- Password ----------
  static final RegExp _lowerRegExp = RegExp('[a-z]');
  static final RegExp _upperRegExp = RegExp('[A-Z]');
  static final RegExp _digitRegExp = RegExp(r'\d');
  static final RegExp _specialRegExp = RegExp(
    r'[!@#$%^&*(),.?":{}|<>_\-\\\/\[\];]',
  );

  static String? validatePassword(String? value, {int minLength = 8}) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.validators_passwordRequired.tr();
    }
    final v = value;

    if (v.length < minLength) {
      return LocaleKeys.validators_passwordTooShort.tr();
    }
    if (!_lowerRegExp.hasMatch(v)) {
      return LocaleKeys.validators_passwordMissingLowercase.tr();
    }
    if (!_upperRegExp.hasMatch(v)) {
      return LocaleKeys.validators_passwordMissingUppercase.tr();
    }
    if (!_digitRegExp.hasMatch(v)) {
      return LocaleKeys.validators_passwordMissingDigit.tr();
    }
    if (!_specialRegExp.hasMatch(v)) {
      return LocaleKeys.validators_passwordMissingSpecial.tr();
    }

    return null;
  }

  static bool isValidPassword(String? value, {int minLength = 8}) {
    if (value == null) return false;
    final v = value;
    return v.length >= minLength &&
        _lowerRegExp.hasMatch(v) &&
        _upperRegExp.hasMatch(v) &&
        _digitRegExp.hasMatch(v) &&
        _specialRegExp.hasMatch(v);
  }

  // ---------- Confirm Password ----------
  static String? validateConfirmPassword(
    String? confirmValue,
    String? originalValue,
  ) {
    if (confirmValue == null || confirmValue.isEmpty) {
      return LocaleKeys.validators_confirmPasswordRequired.tr();
    }
    if (originalValue == null || originalValue.isEmpty) {
      return LocaleKeys.validators_passwordRequired.tr();
    }
    if (confirmValue != originalValue) {
      return LocaleKeys.validators_confirmPasswordMismatch.tr();
    }
    return null;
  }

  static bool isConfirmPasswordValid(
    String? confirmValue,
    String? originalValue,
  ) {
    if (confirmValue == null || originalValue == null) return false;
    return confirmValue == originalValue && confirmValue.isNotEmpty;
  }
}
