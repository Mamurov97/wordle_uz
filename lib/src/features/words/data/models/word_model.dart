import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wordle_uz/src/features/words/domain/entities/word.dart';

part 'word_model.freezed.dart';
part 'word_model.g.dart';

/// The data model for a word.
@freezed
class WordModel with _$WordModel {
  /// Creates a new instance of [WordModel].
  const factory WordModel({
    required String id,
    required String word,
    @JsonKey(name: 'level') required int levelId,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _WordModel;
  
  /// Creates a new instance of [WordModel] from a [Word] entity.
  factory WordModel.fromEntity(Word word) {
    return WordModel(
      id: word.id,
      word: word.word,
      levelId: word.levelId,
      createdAt: word.createdAt,
    );
  }
  
  const WordModel._();
  
  /// Creates a new instance of [WordModel] from a JSON object.
  factory WordModel.fromJson(Map<String, dynamic> json) => 
      _$WordModelFromJson(json);
  
  /// Converts this [WordModel] to a [Word] entity.
  Word toEntity() {
    return Word(
      id: id,
      word: word,
      levelId: levelId,
      createdAt: createdAt,
    );
  }
}
