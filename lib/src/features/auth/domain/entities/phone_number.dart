import 'package:freezed_annotation/freezed_annotation.dart';

part 'phone_number.freezed.dart';

/// A value object that represents a phone number.
@freezed
class PhoneNumber with _$PhoneNumber {
  /// Creates a new instance of [PhoneNumber].
  const factory PhoneNumber({
    required String value,
  }) = _PhoneNumber;

  const PhoneNumber._();

  /// Returns true if the phone number is valid.
  bool get isValid {
    // Uzbekistan phone number validation
    // Format: +998XXXXXXXXX (13 digits total)
    final cleanNumber = value.replaceAll(RegExp(r'[^\d+]'), '');
    if (cleanNumber.startsWith('+998') && cleanNumber.length == 13) {
      return true;
    }
    // Also accept format without + sign
    final digitsOnly = value.replaceAll(RegExp(r'[^\d]'), '');
    return digitsOnly.startsWith('998') && digitsOnly.length == 12;
  }

  /// Returns the formatted phone number.
  String get formatted {
    if (!isValid) return value;
    final cleanNumber = value.replaceAll(RegExp(r'[^\d]'), '');
    if (cleanNumber.length == 12 && cleanNumber.startsWith('998')) {
      return '+${cleanNumber.substring(0, 3)} ${cleanNumber.substring(3, 5)} '
          '${cleanNumber.substring(5, 8)} ${cleanNumber.substring(8, 10)} '
          '${cleanNumber.substring(10)}';
    }
    return value;
  }

  /// Returns the normalized phone number.
  String get normalized {
    final digitsOnly = value.replaceAll(RegExp(r'[^\d]'), '');
    if (digitsOnly.startsWith('998')) {
      return '+$digitsOnly';
    }
    return value.replaceAll(RegExp(r'[^\d+]'), '');
  }

  /// Tries to parse a string into a [PhoneNumber].
  static PhoneNumber? tryParse(String value) {
    final phoneNumber = PhoneNumber(value: value);
    return phoneNumber.isValid ? phoneNumber : null;
  }
}
