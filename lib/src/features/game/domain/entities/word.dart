import 'package:freezed_annotation/freezed_annotation.dart';

part 'word.freezed.dart';

/// A value object that represents a word in the game.
@freezed
class Word with _$Word {
  /// Creates a new instance of [Word].
  const factory Word({
    /// The unique identifier of the word.
    required String id,
    /// The word itself.
    required String word,
    /// The level of the word.
    required int level,
  }) = _Word;

  const Word._();

  /// Returns true if the word is valid.
  bool get isValid => word.length == 5 && word.isNotEmpty;
  /// Returns the normalized word.
  String get normalizedWord => word.toUpperCase();
}
