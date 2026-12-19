// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'srd_ref.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SrdRef {

 String get category; String get index; String get name;
/// Create a copy of SrdRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SrdRefCopyWith<SrdRef> get copyWith => _$SrdRefCopyWithImpl<SrdRef>(this as SrdRef, _$identity);

  /// Serializes this SrdRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SrdRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SrdRef&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.index, _this.index) || other.index == _this.index)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SrdRef;
  return Object.hash(runtimeType,_this.category,_this.index,_this.name);
}

@override
String toString() {
  final _this = this as SrdRef;
  return 'SrdRef(category: ${_this.category}, index: ${_this.index}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $SrdRefCopyWith<$Res>  {
  factory $SrdRefCopyWith(SrdRef value, $Res Function(SrdRef) _then) = _$SrdRefCopyWithImpl;
@useResult
$Res call({
 String category, String index, String name
});




}
/// @nodoc
class _$SrdRefCopyWithImpl<$Res>
    implements $SrdRefCopyWith<$Res> {
  _$SrdRefCopyWithImpl(this._self, this._then);

  final SrdRef _self;
  final $Res Function(SrdRef) _then;

/// Create a copy of SrdRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? index = null,Object? name = null,}) {
  return _then(SrdRef(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SrdRef].
extension SrdRefPatterns on SrdRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SrdRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SrdRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SrdRef value)  $default,){
final _that = this;
switch (_that) {
case _SrdRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SrdRef value)?  $default,){
final _that = this;
switch (_that) {
case _SrdRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String category,  String index,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SrdRef() when $default != null:
return $default(_that.category,_that.index,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String category,  String index,  String name)  $default,) {final _that = this;
switch (_that) {
case _SrdRef():
return $default(_that.category,_that.index,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String category,  String index,  String name)?  $default,) {final _that = this;
switch (_that) {
case _SrdRef() when $default != null:
return $default(_that.category,_that.index,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SrdRef implements SrdRef {
  const _SrdRef({required this.category, required this.index, required this.name});
  factory _SrdRef.fromJson(Map<String, dynamic> json) => _$SrdRefFromJson(json);

@override final  String category;
@override final  String index;
@override final  String name;

/// Create a copy of SrdRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SrdRefCopyWith<_SrdRef> get copyWith => __$SrdRefCopyWithImpl<_SrdRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SrdRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SrdRef&&(identical(other.category, category) || other.category == category)&&(identical(other.index, index) || other.index == index)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,category,index,name);
}

@override
String toString() {
    return 'SrdRef(category: $category, index: $index, name: $name)';
}


}

/// @nodoc
abstract mixin class _$SrdRefCopyWith<$Res> implements $SrdRefCopyWith<$Res> {
  factory _$SrdRefCopyWith(_SrdRef value, $Res Function(_SrdRef) _then) = __$SrdRefCopyWithImpl;
@override @useResult
$Res call({
 String category, String index, String name
});




}
/// @nodoc
class __$SrdRefCopyWithImpl<$Res>
    implements _$SrdRefCopyWith<$Res> {
  __$SrdRefCopyWithImpl(this._self, this._then);

  final _SrdRef _self;
  final $Res Function(_SrdRef) _then;

/// Create a copy of SrdRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? index = null,Object? name = null,}) {
  return _then(_SrdRef(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
