// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'level.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Level {
  /// The level number.
  int get number => throw _privateConstructorUsedError;

  /// The list of words in the level.
  List<Word> get words => throw _privateConstructorUsedError;

  /// Whether the level is unlocked.
  bool get isUnlocked => throw _privateConstructorUsedError;

  /// The number of completed words in the level.
  int get completedWords => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $LevelCopyWith<Level> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LevelCopyWith<$Res> {
  factory $LevelCopyWith(Level value, $Res Function(Level) then) =
      _$LevelCopyWithImpl<$Res, Level>;
  @useResult
  $Res call(
      {int number, List<Word> words, bool isUnlocked, int completedWords});
}

/// @nodoc
class _$LevelCopyWithImpl<$Res, $Val extends Level>
    implements $LevelCopyWith<$Res> {
  _$LevelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? number = null,
    Object? words = null,
    Object? isUnlocked = null,
    Object? completedWords = null,
  }) {
    return _then(_value.copyWith(
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as int,
      words: null == words
          ? _value.words
          : words // ignore: cast_nullable_to_non_nullable
              as List<Word>,
      isUnlocked: null == isUnlocked
          ? _value.isUnlocked
          : isUnlocked // ignore: cast_nullable_to_non_nullable
              as bool,
      completedWords: null == completedWords
          ? _value.completedWords
          : completedWords // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LevelImplCopyWith<$Res> implements $LevelCopyWith<$Res> {
  factory _$$LevelImplCopyWith(
          _$LevelImpl value, $Res Function(_$LevelImpl) then) =
      __$$LevelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int number, List<Word> words, bool isUnlocked, int completedWords});
}

/// @nodoc
class __$$LevelImplCopyWithImpl<$Res>
    extends _$LevelCopyWithImpl<$Res, _$LevelImpl>
    implements _$$LevelImplCopyWith<$Res> {
  __$$LevelImplCopyWithImpl(
      _$LevelImpl _value, $Res Function(_$LevelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? number = null,
    Object? words = null,
    Object? isUnlocked = null,
    Object? completedWords = null,
  }) {
    return _then(_$LevelImpl(
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as int,
      words: null == words
          ? _value._words
          : words // ignore: cast_nullable_to_non_nullable
              as List<Word>,
      isUnlocked: null == isUnlocked
          ? _value.isUnlocked
          : isUnlocked // ignore: cast_nullable_to_non_nullable
              as bool,
      completedWords: null == completedWords
          ? _value.completedWords
          : completedWords // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$LevelImpl extends _Level {
  const _$LevelImpl(
      {required this.number,
      required final List<Word> words,
      this.isUnlocked = false,
      this.completedWords = 0})
      : _words = words,
        super._();

  /// The level number.
  @override
  final int number;

  /// The list of words in the level.
  final List<Word> _words;

  /// The list of words in the level.
  @override
  List<Word> get words {
    if (_words is EqualUnmodifiableListView) return _words;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_words);
  }

  /// Whether the level is unlocked.
  @override
  @JsonKey()
  final bool isUnlocked;

  /// The number of completed words in the level.
  @override
  @JsonKey()
  final int completedWords;

  @override
  String toString() {
    return 'Level(number: $number, words: $words, isUnlocked: $isUnlocked, completedWords: $completedWords)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LevelImpl &&
            (identical(other.number, number) || other.number == number) &&
            const DeepCollectionEquality().equals(other._words, _words) &&
            (identical(other.isUnlocked, isUnlocked) ||
                other.isUnlocked == isUnlocked) &&
            (identical(other.completedWords, completedWords) ||
                other.completedWords == completedWords));
  }

  @override
  int get hashCode => Object.hash(runtimeType, number,
      const DeepCollectionEquality().hash(_words), isUnlocked, completedWords);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LevelImplCopyWith<_$LevelImpl> get copyWith =>
      __$$LevelImplCopyWithImpl<_$LevelImpl>(this, _$identity);
}

abstract class _Level extends Level {
  const factory _Level(
      {required final int number,
      required final List<Word> words,
      final bool isUnlocked,
      final int completedWords}) = _$LevelImpl;
  const _Level._() : super._();

  @override

  /// The level number.
  int get number;
  @override

  /// The list of words in the level.
  List<Word> get words;
  @override

  /// Whether the level is unlocked.
  bool get isUnlocked;
  @override

  /// The number of completed words in the level.
  int get completedWords;
  @override
  @JsonKey(ignore: true)
  _$$LevelImplCopyWith<_$LevelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
