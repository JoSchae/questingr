// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hit_points.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HitPoints {

 int get max; int get current; int get temporary;
/// Create a copy of HitPoints
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HitPointsCopyWith<HitPoints> get copyWith => _$HitPointsCopyWithImpl<HitPoints>(this as HitPoints, _$identity);

  /// Serializes this HitPoints to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HitPoints;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HitPoints&&(identical(other.max, _this.max) || other.max == _this.max)&&(identical(other.current, _this.current) || other.current == _this.current)&&(identical(other.temporary, _this.temporary) || other.temporary == _this.temporary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HitPoints;
  return Object.hash(runtimeType,_this.max,_this.current,_this.temporary);
}

@override
String toString() {
  final _this = this as HitPoints;
  return 'HitPoints(max: ${_this.max}, current: ${_this.current}, temporary: ${_this.temporary})';
}


}

/// @nodoc
abstract mixin class $HitPointsCopyWith<$Res>  {
  factory $HitPointsCopyWith(HitPoints value, $Res Function(HitPoints) _then) = _$HitPointsCopyWithImpl;
@useResult
$Res call({
 int max, int current, int temporary
});




}
/// @nodoc
class _$HitPointsCopyWithImpl<$Res>
    implements $HitPointsCopyWith<$Res> {
  _$HitPointsCopyWithImpl(this._self, this._then);

  final HitPoints _self;
  final $Res Function(HitPoints) _then;

/// Create a copy of HitPoints
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? max = null,Object? current = null,Object? temporary = null,}) {
  return _then(HitPoints(
max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as int,temporary: null == temporary ? _self.temporary : temporary // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [HitPoints].
extension HitPointsPatterns on HitPoints {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HitPoints value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HitPoints() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HitPoints value)  $default,){
final _that = this;
switch (_that) {
case _HitPoints():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HitPoints value)?  $default,){
final _that = this;
switch (_that) {
case _HitPoints() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int max,  int current,  int temporary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HitPoints() when $default != null:
return $default(_that.max,_that.current,_that.temporary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int max,  int current,  int temporary)  $default,) {final _that = this;
switch (_that) {
case _HitPoints():
return $default(_that.max,_that.current,_that.temporary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int max,  int current,  int temporary)?  $default,) {final _that = this;
switch (_that) {
case _HitPoints() when $default != null:
return $default(_that.max,_that.current,_that.temporary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HitPoints extends HitPoints {
  const _HitPoints({required this.max, this.current = 0, this.temporary = 0}): super._();
  factory _HitPoints.fromJson(Map<String, dynamic> json) => _$HitPointsFromJson(json);

@override final  int max;
@override@JsonKey() final  int current;
@override@JsonKey() final  int temporary;

/// Create a copy of HitPoints
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HitPointsCopyWith<_HitPoints> get copyWith => __$HitPointsCopyWithImpl<_HitPoints>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HitPointsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HitPoints&&(identical(other.max, max) || other.max == max)&&(identical(other.current, current) || other.current == current)&&(identical(other.temporary, temporary) || other.temporary == temporary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,max,current,temporary);
}

@override
String toString() {
    return 'HitPoints(max: $max, current: $current, temporary: $temporary)';
}


}

/// @nodoc
abstract mixin class _$HitPointsCopyWith<$Res> implements $HitPointsCopyWith<$Res> {
  factory _$HitPointsCopyWith(_HitPoints value, $Res Function(_HitPoints) _then) = __$HitPointsCopyWithImpl;
@override @useResult
$Res call({
 int max, int current, int temporary
});




}
/// @nodoc
class __$HitPointsCopyWithImpl<$Res>
    implements _$HitPointsCopyWith<$Res> {
  __$HitPointsCopyWithImpl(this._self, this._then);

  final _HitPoints _self;
  final $Res Function(_HitPoints) _then;

/// Create a copy of HitPoints
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? max = null,Object? current = null,Object? temporary = null,}) {
  return _then(_HitPoints(
max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as int,temporary: null == temporary ? _self.temporary : temporary // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
