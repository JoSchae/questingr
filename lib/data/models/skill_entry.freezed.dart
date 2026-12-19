// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'skill_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SkillEntry {

 String get skillId; Proficiency get proficiency;
/// Create a copy of SkillEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkillEntryCopyWith<SkillEntry> get copyWith => _$SkillEntryCopyWithImpl<SkillEntry>(this as SkillEntry, _$identity);

  /// Serializes this SkillEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SkillEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkillEntry&&(identical(other.skillId, _this.skillId) || other.skillId == _this.skillId)&&(identical(other.proficiency, _this.proficiency) || other.proficiency == _this.proficiency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SkillEntry;
  return Object.hash(runtimeType,_this.skillId,_this.proficiency);
}

@override
String toString() {
  final _this = this as SkillEntry;
  return 'SkillEntry(skillId: ${_this.skillId}, proficiency: ${_this.proficiency})';
}


}

/// @nodoc
abstract mixin class $SkillEntryCopyWith<$Res>  {
  factory $SkillEntryCopyWith(SkillEntry value, $Res Function(SkillEntry) _then) = _$SkillEntryCopyWithImpl;
@useResult
$Res call({
 String skillId, Proficiency proficiency
});




}
/// @nodoc
class _$SkillEntryCopyWithImpl<$Res>
    implements $SkillEntryCopyWith<$Res> {
  _$SkillEntryCopyWithImpl(this._self, this._then);

  final SkillEntry _self;
  final $Res Function(SkillEntry) _then;

/// Create a copy of SkillEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? skillId = null,Object? proficiency = null,}) {
  return _then(SkillEntry(
skillId: null == skillId ? _self.skillId : skillId // ignore: cast_nullable_to_non_nullable
as String,proficiency: null == proficiency ? _self.proficiency : proficiency // ignore: cast_nullable_to_non_nullable
as Proficiency,
  ));
}

}


/// Adds pattern-matching-related methods to [SkillEntry].
extension SkillEntryPatterns on SkillEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkillEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkillEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkillEntry value)  $default,){
final _that = this;
switch (_that) {
case _SkillEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkillEntry value)?  $default,){
final _that = this;
switch (_that) {
case _SkillEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String skillId,  Proficiency proficiency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkillEntry() when $default != null:
return $default(_that.skillId,_that.proficiency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String skillId,  Proficiency proficiency)  $default,) {final _that = this;
switch (_that) {
case _SkillEntry():
return $default(_that.skillId,_that.proficiency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String skillId,  Proficiency proficiency)?  $default,) {final _that = this;
switch (_that) {
case _SkillEntry() when $default != null:
return $default(_that.skillId,_that.proficiency);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SkillEntry implements SkillEntry {
  const _SkillEntry({required this.skillId, this.proficiency = Proficiency.proficient});
  factory _SkillEntry.fromJson(Map<String, dynamic> json) => _$SkillEntryFromJson(json);

@override final  String skillId;
@override@JsonKey() final  Proficiency proficiency;

/// Create a copy of SkillEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkillEntryCopyWith<_SkillEntry> get copyWith => __$SkillEntryCopyWithImpl<_SkillEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SkillEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkillEntry&&(identical(other.skillId, skillId) || other.skillId == skillId)&&(identical(other.proficiency, proficiency) || other.proficiency == proficiency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,skillId,proficiency);
}

@override
String toString() {
    return 'SkillEntry(skillId: $skillId, proficiency: $proficiency)';
}


}

/// @nodoc
abstract mixin class _$SkillEntryCopyWith<$Res> implements $SkillEntryCopyWith<$Res> {
  factory _$SkillEntryCopyWith(_SkillEntry value, $Res Function(_SkillEntry) _then) = __$SkillEntryCopyWithImpl;
@override @useResult
$Res call({
 String skillId, Proficiency proficiency
});




}
/// @nodoc
class __$SkillEntryCopyWithImpl<$Res>
    implements _$SkillEntryCopyWith<$Res> {
  __$SkillEntryCopyWithImpl(this._self, this._then);

  final _SkillEntry _self;
  final $Res Function(_SkillEntry) _then;

/// Create a copy of SkillEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? skillId = null,Object? proficiency = null,}) {
  return _then(_SkillEntry(
skillId: null == skillId ? _self.skillId : skillId // ignore: cast_nullable_to_non_nullable
as String,proficiency: null == proficiency ? _self.proficiency : proficiency // ignore: cast_nullable_to_non_nullable
as Proficiency,
  ));
}


}

// dart format on
