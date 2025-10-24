import 'package:freezed_annotation/freezed_annotation.dart';

part 'word.freezed.dart';

/// Represents a word entity in the game.
@freezed
class Word with _$Word {
  /// Creates a new instance of [Word].
  const factory Word({
    /// The unique identifier for the word.
    required String id,
    /// The actual word text.
    required String word,
    /// The level this word belongs to.
    required int levelId,
    /// The timestamp when this word was created.
    required DateTime createdAt,
  }) = _Word;
}



