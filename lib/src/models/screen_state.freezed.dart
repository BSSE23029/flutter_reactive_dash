// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'screen_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ScreenState {
  // The dynamic key-value store for widget state (e.g., text fields)
  Map<String, dynamic> get values =>
      throw _privateConstructorUsedError; // Tracks loading status for actions that have an 'id'
  Map<String, bool> get actionLoadingStatus =>
      throw _privateConstructorUsedError;

  /// Create a copy of ScreenState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ScreenStateCopyWith<ScreenState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScreenStateCopyWith<$Res> {
  factory $ScreenStateCopyWith(
    ScreenState value,
    $Res Function(ScreenState) then,
  ) = _$ScreenStateCopyWithImpl<$Res, ScreenState>;
  @useResult
  $Res call({
    Map<String, dynamic> values,
    Map<String, bool> actionLoadingStatus,
  });
}

/// @nodoc
class _$ScreenStateCopyWithImpl<$Res, $Val extends ScreenState>
    implements $ScreenStateCopyWith<$Res> {
  _$ScreenStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ScreenState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? values = null, Object? actionLoadingStatus = null}) {
    return _then(
      _value.copyWith(
            values: null == values
                ? _value.values
                : values // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            actionLoadingStatus: null == actionLoadingStatus
                ? _value.actionLoadingStatus
                : actionLoadingStatus // ignore: cast_nullable_to_non_nullable
                      as Map<String, bool>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ScreenStateImplCopyWith<$Res>
    implements $ScreenStateCopyWith<$Res> {
  factory _$$ScreenStateImplCopyWith(
    _$ScreenStateImpl value,
    $Res Function(_$ScreenStateImpl) then,
  ) = __$$ScreenStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    Map<String, dynamic> values,
    Map<String, bool> actionLoadingStatus,
  });
}

/// @nodoc
class __$$ScreenStateImplCopyWithImpl<$Res>
    extends _$ScreenStateCopyWithImpl<$Res, _$ScreenStateImpl>
    implements _$$ScreenStateImplCopyWith<$Res> {
  __$$ScreenStateImplCopyWithImpl(
    _$ScreenStateImpl _value,
    $Res Function(_$ScreenStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ScreenState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? values = null, Object? actionLoadingStatus = null}) {
    return _then(
      _$ScreenStateImpl(
        values: null == values
            ? _value._values
            : values // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        actionLoadingStatus: null == actionLoadingStatus
            ? _value._actionLoadingStatus
            : actionLoadingStatus // ignore: cast_nullable_to_non_nullable
                  as Map<String, bool>,
      ),
    );
  }
}

/// @nodoc

class _$ScreenStateImpl implements _ScreenState {
  const _$ScreenStateImpl({
    final Map<String, dynamic> values = const {},
    final Map<String, bool> actionLoadingStatus = const {},
  }) : _values = values,
       _actionLoadingStatus = actionLoadingStatus;

  // The dynamic key-value store for widget state (e.g., text fields)
  final Map<String, dynamic> _values;
  // The dynamic key-value store for widget state (e.g., text fields)
  @override
  @JsonKey()
  Map<String, dynamic> get values {
    if (_values is EqualUnmodifiableMapView) return _values;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_values);
  }

  // Tracks loading status for actions that have an 'id'
  final Map<String, bool> _actionLoadingStatus;
  // Tracks loading status for actions that have an 'id'
  @override
  @JsonKey()
  Map<String, bool> get actionLoadingStatus {
    if (_actionLoadingStatus is EqualUnmodifiableMapView)
      return _actionLoadingStatus;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_actionLoadingStatus);
  }

  @override
  String toString() {
    return 'ScreenState(values: $values, actionLoadingStatus: $actionLoadingStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScreenStateImpl &&
            const DeepCollectionEquality().equals(other._values, _values) &&
            const DeepCollectionEquality().equals(
              other._actionLoadingStatus,
              _actionLoadingStatus,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_values),
    const DeepCollectionEquality().hash(_actionLoadingStatus),
  );

  /// Create a copy of ScreenState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScreenStateImplCopyWith<_$ScreenStateImpl> get copyWith =>
      __$$ScreenStateImplCopyWithImpl<_$ScreenStateImpl>(this, _$identity);
}

abstract class _ScreenState implements ScreenState {
  const factory _ScreenState({
    final Map<String, dynamic> values,
    final Map<String, bool> actionLoadingStatus,
  }) = _$ScreenStateImpl;

  // The dynamic key-value store for widget state (e.g., text fields)
  @override
  Map<String, dynamic> get values; // Tracks loading status for actions that have an 'id'
  @override
  Map<String, bool> get actionLoadingStatus;

  /// Create a copy of ScreenState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScreenStateImplCopyWith<_$ScreenStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
