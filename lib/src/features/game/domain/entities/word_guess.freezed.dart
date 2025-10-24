// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'word_guess.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LetterResult {
  /// The letter that was guessed.
  String get letter => throw _privateConstructorUsedError;

  /// The status of the guess.
  LetterStatus get status => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $LetterResultCopyWith<LetterResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LetterResultCopyWith<$Res> {
  factory $LetterResultCopyWith(
          LetterResult value, $Res Function(LetterResult) then) =
      _$LetterResultCopyWithImpl<$Res, LetterResult>;
  @useResult
  $Res call({String letter, LetterStatus status});
}

/// @nodoc
class _$LetterResultCopyWithImpl<$Res, $Val extends LetterResult>
    implements $LetterResultCopyWith<$Res> {
  _$LetterResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? letter = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      letter: null == letter
          ? _value.letter
          : letter // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as LetterStatus,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LetterResultImplCopyWith<$Res>
    implements $LetterResultCopyWith<$Res> {
  factory _$$LetterResultImplCopyWith(
          _$LetterResultImpl value, $Res Function(_$LetterResultImpl) then) =
      __$$LetterResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String letter, LetterStatus status});
}

/// @nodoc
class __$$LetterResultImplCopyWithImpl<$Res>
    extends _$LetterResultCopyWithImpl<$Res, _$LetterResultImpl>
    implements _$$LetterResultImplCopyWith<$Res> {
  __$$LetterResultImplCopyWithImpl(
      _$LetterResultImpl _value, $Res Function(_$LetterResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? letter = null,
    Object? status = null,
  }) {
    return _then(_$LetterResultImpl(
      letter: null == letter
          ? _value.letter
          : letter // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as LetterStatus,
    ));
  }
}

/// @nodoc

class _$LetterResultImpl implements _LetterResult {
  const _$LetterResultImpl({required this.letter, required this.status});

  /// The letter that was guessed.
  @override
  final String letter;

  /// The status of the guess.
  @override
  final LetterStatus status;

  @override
  String toString() {
    return 'LetterResult(letter: $letter, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LetterResultImpl &&
            (identical(other.letter, letter) || other.letter == letter) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, letter, status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LetterResultImplCopyWith<_$LetterResultImpl> get copyWith =>
      __$$LetterResultImplCopyWithImpl<_$LetterResultImpl>(this, _$identity);
}

abstract class _LetterResult implements LetterResult {
  const factory _LetterResult(
      {required final String letter,
      required final LetterStatus status}) = _$LetterResultImpl;

  @override

  /// The letter that was guessed.
  String get letter;
  @override

  /// The status of the guess.
  LetterStatus get status;
  @override
  @JsonKey(ignore: true)
  _$$LetterResultImplCopyWith<_$LetterResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$WordGuess {
  /// The guessed word.
  String get guess => throw _privateConstructorUsedError;

  /// The results of the guess.
  List<LetterResult> get results => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $WordGuessCopyWith<WordGuess> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WordGuessCopyWith<$Res> {
  factory $WordGuessCopyWith(WordGuess value, $Res Function(WordGuess) then) =
      _$WordGuessCopyWithImpl<$Res, WordGuess>;
  @useResult
  $Res call({String guess, List<LetterResult> results});
}

/// @nodoc
class _$WordGuessCopyWithImpl<$Res, $Val extends WordGuess>
    implements $WordGuessCopyWith<$Res> {
  _$WordGuessCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? guess = null,
    Object? results = null,
  }) {
    return _then(_value.copyWith(
      guess: null == guess
          ? _value.guess
          : guess // ignore: cast_nullable_to_non_nullable
              as String,
      results: null == results
          ? _value.results
          : results // ignore: cast_nullable_to_non_nullable
              as List<LetterResult>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WordGuessImplCopyWith<$Res>
    implements $WordGuessCopyWith<$Res> {
  factory _$$WordGuessImplCopyWith(
          _$WordGuessImpl value, $Res Function(_$WordGuessImpl) then) =
      __$$WordGuessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String guess, List<LetterResult> results});
}

/// @nodoc
class __$$WordGuessImplCopyWithImpl<$Res>
    extends _$WordGuessCopyWithImpl<$Res, _$WordGuessImpl>
    implements _$$WordGuessImplCopyWith<$Res> {
  __$$WordGuessImplCopyWithImpl(
      _$WordGuessImpl _value, $Res Function(_$WordGuessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? guess = null,
    Object? results = null,
  }) {
    return _then(_$WordGuessImpl(
      guess: null == guess
          ? _value.guess
          : guess // ignore: cast_nullable_to_non_nullable
              as String,
      results: null == results
          ? _value._results
          : results // ignore: cast_nullable_to_non_nullable
              as List<LetterResult>,
    ));
  }
}

/// @nodoc

class _$WordGuessImpl extends _WordGuess {
  const _$WordGuessImpl(
      {required this.guess, required final List<LetterResult> results})
      : _results = results,
        super._();

  /// The guessed word.
  @override
  final String guess;

  /// The results of the guess.
  final List<LetterResult> _results;

  /// The results of the guess.
  @override
  List<LetterResult> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  String toString() {
    return 'WordGuess(guess: $guess, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WordGuessImpl &&
            (identical(other.guess, guess) || other.guess == guess) &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, guess, const DeepCollectionEquality().hash(_results));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WordGuessImplCopyWith<_$WordGuessImpl> get copyWith =>
      __$$WordGuessImplCopyWithImpl<_$WordGuessImpl>(this, _$identity);
}

abstract class _WordGuess extends WordGuess {
  const factory _WordGuess(
      {required final String guess,
      required final List<LetterResult> results}) = _$WordGuessImpl;
  const _WordGuess._() : super._();

  @override

  /// The guessed word.
  String get guess;
  @override

  /// The results of the guess.
  List<LetterResult> get results;
  @override
  @JsonKey(ignore: true)
  _$$WordGuessImplCopyWith<_$WordGuessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
