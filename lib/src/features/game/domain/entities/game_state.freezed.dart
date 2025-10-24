// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$GameState {
  /// The target word to guess.
  String get targetWord => throw _privateConstructorUsedError;

  /// The length of the target word.
  int get wordLength => throw _privateConstructorUsedError;

  /// The list of guesses made by the user.
  List<WordGuess> get guesses => throw _privateConstructorUsedError;

  /// The current guess being entered by the user.
  String get currentGuess => throw _privateConstructorUsedError;

  /// The number of attempts made by the user.
  int get attempts => throw _privateConstructorUsedError;

  /// The status of the game.
  GameStatus get gameStatus => throw _privateConstructorUsedError;

  /// Whether the game is currently loading.
  bool get isLoading => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $GameStateCopyWith<GameState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameStateCopyWith<$Res> {
  factory $GameStateCopyWith(GameState value, $Res Function(GameState) then) =
      _$GameStateCopyWithImpl<$Res, GameState>;
  @useResult
  $Res call(
      {String targetWord,
      int wordLength,
      List<WordGuess> guesses,
      String currentGuess,
      int attempts,
      GameStatus gameStatus,
      bool isLoading});
}

/// @nodoc
class _$GameStateCopyWithImpl<$Res, $Val extends GameState>
    implements $GameStateCopyWith<$Res> {
  _$GameStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? targetWord = null,
    Object? wordLength = null,
    Object? guesses = null,
    Object? currentGuess = null,
    Object? attempts = null,
    Object? gameStatus = null,
    Object? isLoading = null,
  }) {
    return _then(_value.copyWith(
      targetWord: null == targetWord
          ? _value.targetWord
          : targetWord // ignore: cast_nullable_to_non_nullable
              as String,
      wordLength: null == wordLength
          ? _value.wordLength
          : wordLength // ignore: cast_nullable_to_non_nullable
              as int,
      guesses: null == guesses
          ? _value.guesses
          : guesses // ignore: cast_nullable_to_non_nullable
              as List<WordGuess>,
      currentGuess: null == currentGuess
          ? _value.currentGuess
          : currentGuess // ignore: cast_nullable_to_non_nullable
              as String,
      attempts: null == attempts
          ? _value.attempts
          : attempts // ignore: cast_nullable_to_non_nullable
              as int,
      gameStatus: null == gameStatus
          ? _value.gameStatus
          : gameStatus // ignore: cast_nullable_to_non_nullable
              as GameStatus,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GameStateImplCopyWith<$Res>
    implements $GameStateCopyWith<$Res> {
  factory _$$GameStateImplCopyWith(
          _$GameStateImpl value, $Res Function(_$GameStateImpl) then) =
      __$$GameStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String targetWord,
      int wordLength,
      List<WordGuess> guesses,
      String currentGuess,
      int attempts,
      GameStatus gameStatus,
      bool isLoading});
}

/// @nodoc
class __$$GameStateImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameStateImpl>
    implements _$$GameStateImplCopyWith<$Res> {
  __$$GameStateImplCopyWithImpl(
      _$GameStateImpl _value, $Res Function(_$GameStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? targetWord = null,
    Object? wordLength = null,
    Object? guesses = null,
    Object? currentGuess = null,
    Object? attempts = null,
    Object? gameStatus = null,
    Object? isLoading = null,
  }) {
    return _then(_$GameStateImpl(
      targetWord: null == targetWord
          ? _value.targetWord
          : targetWord // ignore: cast_nullable_to_non_nullable
              as String,
      wordLength: null == wordLength
          ? _value.wordLength
          : wordLength // ignore: cast_nullable_to_non_nullable
              as int,
      guesses: null == guesses
          ? _value._guesses
          : guesses // ignore: cast_nullable_to_non_nullable
              as List<WordGuess>,
      currentGuess: null == currentGuess
          ? _value.currentGuess
          : currentGuess // ignore: cast_nullable_to_non_nullable
              as String,
      attempts: null == attempts
          ? _value.attempts
          : attempts // ignore: cast_nullable_to_non_nullable
              as int,
      gameStatus: null == gameStatus
          ? _value.gameStatus
          : gameStatus // ignore: cast_nullable_to_non_nullable
              as GameStatus,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$GameStateImpl implements _GameState {
  const _$GameStateImpl(
      {required this.targetWord,
      required this.wordLength,
      required final List<WordGuess> guesses,
      required this.currentGuess,
      required this.attempts,
      required this.gameStatus,
      required this.isLoading})
      : _guesses = guesses;

  /// The target word to guess.
  @override
  final String targetWord;

  /// The length of the target word.
  @override
  final int wordLength;

  /// The list of guesses made by the user.
  final List<WordGuess> _guesses;

  /// The list of guesses made by the user.
  @override
  List<WordGuess> get guesses {
    if (_guesses is EqualUnmodifiableListView) return _guesses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_guesses);
  }

  /// The current guess being entered by the user.
  @override
  final String currentGuess;

  /// The number of attempts made by the user.
  @override
  final int attempts;

  /// The status of the game.
  @override
  final GameStatus gameStatus;

  /// Whether the game is currently loading.
  @override
  final bool isLoading;

  @override
  String toString() {
    return 'GameState(targetWord: $targetWord, wordLength: $wordLength, guesses: $guesses, currentGuess: $currentGuess, attempts: $attempts, gameStatus: $gameStatus, isLoading: $isLoading)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameStateImpl &&
            (identical(other.targetWord, targetWord) ||
                other.targetWord == targetWord) &&
            (identical(other.wordLength, wordLength) ||
                other.wordLength == wordLength) &&
            const DeepCollectionEquality().equals(other._guesses, _guesses) &&
            (identical(other.currentGuess, currentGuess) ||
                other.currentGuess == currentGuess) &&
            (identical(other.attempts, attempts) ||
                other.attempts == attempts) &&
            (identical(other.gameStatus, gameStatus) ||
                other.gameStatus == gameStatus) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      targetWord,
      wordLength,
      const DeepCollectionEquality().hash(_guesses),
      currentGuess,
      attempts,
      gameStatus,
      isLoading);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GameStateImplCopyWith<_$GameStateImpl> get copyWith =>
      __$$GameStateImplCopyWithImpl<_$GameStateImpl>(this, _$identity);
}

abstract class _GameState implements GameState {
  const factory _GameState(
      {required final String targetWord,
      required final int wordLength,
      required final List<WordGuess> guesses,
      required final String currentGuess,
      required final int attempts,
      required final GameStatus gameStatus,
      required final bool isLoading}) = _$GameStateImpl;

  @override

  /// The target word to guess.
  String get targetWord;
  @override

  /// The length of the target word.
  int get wordLength;
  @override

  /// The list of guesses made by the user.
  List<WordGuess> get guesses;
  @override

  /// The current guess being entered by the user.
  String get currentGuess;
  @override

  /// The number of attempts made by the user.
  int get attempts;
  @override

  /// The status of the game.
  GameStatus get gameStatus;
  @override

  /// Whether the game is currently loading.
  bool get isLoading;
  @override
  @JsonKey(ignore: true)
  _$$GameStateImplCopyWith<_$GameStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
