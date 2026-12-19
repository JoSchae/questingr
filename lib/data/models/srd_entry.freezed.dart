// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'srd_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SrdEntry {

 String get category; String get srdIndex; String get name; Map<String, dynamic> get payload; String get srdVersion;
/// Create a copy of SrdEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SrdEntryCopyWith<SrdEntry> get copyWith => _$SrdEntryCopyWithImpl<SrdEntry>(this as SrdEntry, _$identity);

  /// Serializes this SrdEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SrdEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SrdEntry&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.srdIndex, _this.srdIndex) || other.srdIndex == _this.srdIndex)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.payload, _this.payload)&&(identical(other.srdVersion, _this.srdVersion) || other.srdVersion == _this.srdVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SrdEntry;
  return Object.hash(runtimeType,_this.category,_this.srdIndex,_this.name,const DeepCollectionEquality().hash(_this.payload),_this.srdVersion);
}

@override
String toString() {
  final _this = this as SrdEntry;
  return 'SrdEntry(category: ${_this.category}, srdIndex: ${_this.srdIndex}, name: ${_this.name}, payload: ${_this.payload}, srdVersion: ${_this.srdVersion})';
}


}

/// @nodoc
abstract mixin class $SrdEntryCopyWith<$Res>  {
  factory $SrdEntryCopyWith(SrdEntry value, $Res Function(SrdEntry) _then) = _$SrdEntryCopyWithImpl;
@useResult
$Res call({
 String category, String srdIndex, String name, Map<String, dynamic> payload, String srdVersion
});




}
/// @nodoc
class _$SrdEntryCopyWithImpl<$Res>
    implements $SrdEntryCopyWith<$Res> {
  _$SrdEntryCopyWithImpl(this._self, this._then);

  final SrdEntry _self;
  final $Res Function(SrdEntry) _then;

/// Create a copy of SrdEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? srdIndex = null,Object? name = null,Object? payload = null,Object? srdVersion = null,}) {
  return _then(SrdEntry(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,srdIndex: null == srdIndex ? _self.srdIndex : srdIndex // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,srdVersion: null == srdVersion ? _self.srdVersion : srdVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SrdEntry].
extension SrdEntryPatterns on SrdEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SrdEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SrdEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SrdEntry value)  $default,){
final _that = this;
switch (_that) {
case _SrdEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SrdEntry value)?  $default,){
final _that = this;
switch (_that) {
case _SrdEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String category,  String srdIndex,  String name,  Map<String, dynamic> payload,  String srdVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SrdEntry() when $default != null:
return $default(_that.category,_that.srdIndex,_that.name,_that.payload,_that.srdVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String category,  String srdIndex,  String name,  Map<String, dynamic> payload,  String srdVersion)  $default,) {final _that = this;
switch (_that) {
case _SrdEntry():
return $default(_that.category,_that.srdIndex,_that.name,_that.payload,_that.srdVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String category,  String srdIndex,  String name,  Map<String, dynamic> payload,  String srdVersion)?  $default,) {final _that = this;
switch (_that) {
case _SrdEntry() when $default != null:
return $default(_that.category,_that.srdIndex,_that.name,_that.payload,_that.srdVersion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SrdEntry implements SrdEntry {
  const _SrdEntry({required this.category, required this.srdIndex, required this.name,  Map<String, dynamic> payload = const <String, dynamic>{}, this.srdVersion = '5.1'}): _payload = payload;
  factory _SrdEntry.fromJson(Map<String, dynamic> json) => _$SrdEntryFromJson(json);

@override final  String category;
@override final  String srdIndex;
@override final  String name;
 final  Map<String, dynamic> _payload;
@override@JsonKey() Map<String, dynamic> get payload {
  if (_payload is EqualUnmodifiableMapView) return _payload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_payload);
}

@override@JsonKey() final  String srdVersion;

/// Create a copy of SrdEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SrdEntryCopyWith<_SrdEntry> get copyWith => __$SrdEntryCopyWithImpl<_SrdEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SrdEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SrdEntry&&(identical(other.category, category) || other.category == category)&&(identical(other.srdIndex, srdIndex) || other.srdIndex == srdIndex)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.payload, _payload)&&(identical(other.srdVersion, srdVersion) || other.srdVersion == srdVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,category,srdIndex,name,const DeepCollectionEquality().hash(_payload),srdVersion);
}

@override
String toString() {
    return 'SrdEntry(category: $category, srdIndex: $srdIndex, name: $name, payload: $payload, srdVersion: $srdVersion)';
}


}

/// @nodoc
abstract mixin class _$SrdEntryCopyWith<$Res> implements $SrdEntryCopyWith<$Res> {
  factory _$SrdEntryCopyWith(_SrdEntry value, $Res Function(_SrdEntry) _then) = __$SrdEntryCopyWithImpl;
@override @useResult
$Res call({
 String category, String srdIndex, String name, Map<String, dynamic> payload, String srdVersion
});




}
/// @nodoc
class __$SrdEntryCopyWithImpl<$Res>
    implements _$SrdEntryCopyWith<$Res> {
  __$SrdEntryCopyWithImpl(this._self, this._then);

  final _SrdEntry _self;
  final $Res Function(_SrdEntry) _then;

/// Create a copy of SrdEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? srdIndex = null,Object? name = null,Object? payload = null,Object? srdVersion = null,}) {
  return _then(_SrdEntry(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,srdIndex: null == srdIndex ? _self.srdIndex : srdIndex // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self._payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,srdVersion: null == srdVersion ? _self.srdVersion : srdVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
