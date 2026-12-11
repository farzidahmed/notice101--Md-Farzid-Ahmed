// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'debug_failure_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DebugFlags {

 bool get failNextLoad; bool get failNextSave;
/// Create a copy of DebugFlags
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebugFlagsCopyWith<DebugFlags> get copyWith => _$DebugFlagsCopyWithImpl<DebugFlags>(this as DebugFlags, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebugFlags&&(identical(other.failNextLoad, failNextLoad) || other.failNextLoad == failNextLoad)&&(identical(other.failNextSave, failNextSave) || other.failNextSave == failNextSave));
}


@override
int get hashCode => Object.hash(runtimeType,failNextLoad,failNextSave);

@override
String toString() {
  return 'DebugFlags(failNextLoad: $failNextLoad, failNextSave: $failNextSave)';
}


}

/// @nodoc
abstract mixin class $DebugFlagsCopyWith<$Res>  {
  factory $DebugFlagsCopyWith(DebugFlags value, $Res Function(DebugFlags) _then) = _$DebugFlagsCopyWithImpl;
@useResult
$Res call({
 bool failNextLoad, bool failNextSave
});




}
/// @nodoc
class _$DebugFlagsCopyWithImpl<$Res>
    implements $DebugFlagsCopyWith<$Res> {
  _$DebugFlagsCopyWithImpl(this._self, this._then);

  final DebugFlags _self;
  final $Res Function(DebugFlags) _then;

/// Create a copy of DebugFlags
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failNextLoad = null,Object? failNextSave = null,}) {
  return _then(DebugFlags(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DebugFlags].
extension DebugFlagsPatterns on DebugFlags {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebugFlags value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebugFlags() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebugFlags value)  $default,){
final _that = this;
switch (_that) {
case _DebugFlags():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebugFlags value)?  $default,){
final _that = this;
switch (_that) {
case _DebugFlags() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextSave)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebugFlags() when $default != null:
return $default(_that.failNextLoad,_that.failNextSave);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextSave)  $default,) {final _that = this;
switch (_that) {
case _DebugFlags():
return $default(_that.failNextLoad,_that.failNextSave);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool failNextLoad,  bool failNextSave)?  $default,) {final _that = this;
switch (_that) {
case _DebugFlags() when $default != null:
return $default(_that.failNextLoad,_that.failNextSave);case _:
  return null;

}
}

}

/// @nodoc


class _DebugFlags implements DebugFlags {
  const _DebugFlags({this.failNextLoad = false, this.failNextSave = false});
  

@override@JsonKey() final  bool failNextLoad;
@override@JsonKey() final  bool failNextSave;

/// Create a copy of DebugFlags
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugFlagsCopyWith<_DebugFlags> get copyWith => __$DebugFlagsCopyWithImpl<_DebugFlags>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugFlags&&(identical(other.failNextLoad, failNextLoad) || other.failNextLoad == failNextLoad)&&(identical(other.failNextSave, failNextSave) || other.failNextSave == failNextSave));
}


@override
int get hashCode => Object.hash(runtimeType,failNextLoad,failNextSave);

@override
String toString() {
  return 'DebugFlags(failNextLoad: $failNextLoad, failNextSave: $failNextSave)';
}


}

/// @nodoc
abstract mixin class _$DebugFlagsCopyWith<$Res> implements $DebugFlagsCopyWith<$Res> {
  factory _$DebugFlagsCopyWith(_DebugFlags value, $Res Function(_DebugFlags) _then) = __$DebugFlagsCopyWithImpl;
@override @useResult
$Res call({
 bool failNextLoad, bool failNextSave
});




}
/// @nodoc
class __$DebugFlagsCopyWithImpl<$Res>
    implements _$DebugFlagsCopyWith<$Res> {
  __$DebugFlagsCopyWithImpl(this._self, this._then);

  final _DebugFlags _self;
  final $Res Function(_DebugFlags) _then;

/// Create a copy of DebugFlags
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failNextLoad = null,Object? failNextSave = null,}) {
  return _then(_DebugFlags(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
