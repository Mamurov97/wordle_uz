import 'package:freezed_annotation/freezed_annotation.dart';

part 'email.freezed.dart';

/// A value object that represents an email address.
@freezed
class Email with _$Email {
  /// Creates a new instance of [Email].
  const factory Email({
    required String value,
  }) = _Email;

  const Email._();

  /// Returns true if the email is valid.
  bool get isValid {
    // Basic email validation
    final emailRegex =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    return emailRegex.hasMatch(value.trim());
  }

  /// Returns the normalized email address.
  String get normalized => value.trim().toLowerCase();

  /// Tries to parse a string into an [Email].
  static Email? tryParse(String value) {
    final email = Email(value: value);
    return email.isValid ? email : null;
  }
}
