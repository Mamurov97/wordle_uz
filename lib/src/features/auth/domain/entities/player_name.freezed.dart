// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_name.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PlayerName {
  String get value => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $PlayerNameCopyWith<PlayerName> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlayerNameCopyWith<$Res> {
  factory $PlayerNameCopyWith(
          PlayerName value, $Res Function(PlayerName) then) =
      _$PlayerNameCopyWithImpl<$Res, PlayerName>;
  @useResult
  $Res call({String value});
}

/// @nodoc
class _$PlayerNameCopyWithImpl<$Res, $Val extends PlayerName>
    implements $PlayerNameCopyWith<$Res> {
  _$PlayerNameCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_value.copyWith(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlayerNameImplCopyWith<$Res>
    implements $PlayerNameCopyWith<$Res> {
  factory _$$PlayerNameImplCopyWith(
          _$PlayerNameImpl value, $Res Function(_$PlayerNameImpl) then) =
      __$$PlayerNameImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String value});
}

/// @nodoc
class __$$PlayerNameImplCopyWithImpl<$Res>
    extends _$PlayerNameCopyWithImpl<$Res, _$PlayerNameImpl>
    implements _$$PlayerNameImplCopyWith<$Res> {
  __$$PlayerNameImplCopyWithImpl(
      _$PlayerNameImpl _value, $Res Function(_$PlayerNameImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$PlayerNameImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$PlayerNameImpl extends _PlayerName {
  const _$PlayerNameImpl({required this.value}) : super._();

  @override
  final String value;

  @override
  String toString() {
    return 'PlayerName(value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerNameImpl &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, value);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerNameImplCopyWith<_$PlayerNameImpl> get copyWith =>
      __$$PlayerNameImplCopyWithImpl<_$PlayerNameImpl>(this, _$identity);
}

abstract class _PlayerName extends PlayerName {
  const factory _PlayerName({required final String value}) = _$PlayerNameImpl;
  const _PlayerName._() : super._();

  @override
  String get value;
  @override
  @JsonKey(ignore: true)
  _$$PlayerNameImplCopyWith<_$PlayerNameImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
