// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ability_scores.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AbilityScores {

 int get strength; int get dexterity; int get constitution; int get intelligence; int get wisdom; int get charisma;
/// Create a copy of AbilityScores
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbilityScoresCopyWith<AbilityScores> get copyWith => _$AbilityScoresCopyWithImpl<AbilityScores>(this as AbilityScores, _$identity);

  /// Serializes this AbilityScores to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AbilityScores;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AbilityScores&&(identical(other.strength, _this.strength) || other.strength == _this.strength)&&(identical(other.dexterity, _this.dexterity) || other.dexterity == _this.dexterity)&&(identical(other.constitution, _this.constitution) || other.constitution == _this.constitution)&&(identical(other.intelligence, _this.intelligence) || other.intelligence == _this.intelligence)&&(identical(other.wisdom, _this.wisdom) || other.wisdom == _this.wisdom)&&(identical(other.charisma, _this.charisma) || other.charisma == _this.charisma));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AbilityScores;
  return Object.hash(runtimeType,_this.strength,_this.dexterity,_this.constitution,_this.intelligence,_this.wisdom,_this.charisma);
}

@override
String toString() {
  final _this = this as AbilityScores;
  return 'AbilityScores(strength: ${_this.strength}, dexterity: ${_this.dexterity}, constitution: ${_this.constitution}, intelligence: ${_this.intelligence}, wisdom: ${_this.wisdom}, charisma: ${_this.charisma})';
}


}

/// @nodoc
abstract mixin class $AbilityScoresCopyWith<$Res>  {
  factory $AbilityScoresCopyWith(AbilityScores value, $Res Function(AbilityScores) _then) = _$AbilityScoresCopyWithImpl;
@useResult
$Res call({
 int strength, int dexterity, int constitution, int intelligence, int wisdom, int charisma
});




}
/// @nodoc
class _$AbilityScoresCopyWithImpl<$Res>
    implements $AbilityScoresCopyWith<$Res> {
  _$AbilityScoresCopyWithImpl(this._self, this._then);

  final AbilityScores _self;
  final $Res Function(AbilityScores) _then;

/// Create a copy of AbilityScores
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? strength = null,Object? dexterity = null,Object? constitution = null,Object? intelligence = null,Object? wisdom = null,Object? charisma = null,}) {
  return _then(AbilityScores(
strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,dexterity: null == dexterity ? _self.dexterity : dexterity // ignore: cast_nullable_to_non_nullable
as int,constitution: null == constitution ? _self.constitution : constitution // ignore: cast_nullable_to_non_nullable
as int,intelligence: null == intelligence ? _self.intelligence : intelligence // ignore: cast_nullable_to_non_nullable
as int,wisdom: null == wisdom ? _self.wisdom : wisdom // ignore: cast_nullable_to_non_nullable
as int,charisma: null == charisma ? _self.charisma : charisma // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AbilityScores].
extension AbilityScoresPatterns on AbilityScores {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AbilityScores value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AbilityScores() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AbilityScores value)  $default,){
final _that = this;
switch (_that) {
case _AbilityScores():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AbilityScores value)?  $default,){
final _that = this;
switch (_that) {
case _AbilityScores() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int strength,  int dexterity,  int constitution,  int intelligence,  int wisdom,  int charisma)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AbilityScores() when $default != null:
return $default(_that.strength,_that.dexterity,_that.constitution,_that.intelligence,_that.wisdom,_that.charisma);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int strength,  int dexterity,  int constitution,  int intelligence,  int wisdom,  int charisma)  $default,) {final _that = this;
switch (_that) {
case _AbilityScores():
return $default(_that.strength,_that.dexterity,_that.constitution,_that.intelligence,_that.wisdom,_that.charisma);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int strength,  int dexterity,  int constitution,  int intelligence,  int wisdom,  int charisma)?  $default,) {final _that = this;
switch (_that) {
case _AbilityScores() when $default != null:
return $default(_that.strength,_that.dexterity,_that.constitution,_that.intelligence,_that.wisdom,_that.charisma);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AbilityScores extends AbilityScores {
  const _AbilityScores({required this.strength, required this.dexterity, required this.constitution, required this.intelligence, required this.wisdom, required this.charisma}): super._();
  factory _AbilityScores.fromJson(Map<String, dynamic> json) => _$AbilityScoresFromJson(json);

@override final  int strength;
@override final  int dexterity;
@override final  int constitution;
@override final  int intelligence;
@override final  int wisdom;
@override final  int charisma;

/// Create a copy of AbilityScores
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AbilityScoresCopyWith<_AbilityScores> get copyWith => __$AbilityScoresCopyWithImpl<_AbilityScores>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AbilityScoresToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AbilityScores&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.dexterity, dexterity) || other.dexterity == dexterity)&&(identical(other.constitution, constitution) || other.constitution == constitution)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.wisdom, wisdom) || other.wisdom == wisdom)&&(identical(other.charisma, charisma) || other.charisma == charisma));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,strength,dexterity,constitution,intelligence,wisdom,charisma);
}

@override
String toString() {
    return 'AbilityScores(strength: $strength, dexterity: $dexterity, constitution: $constitution, intelligence: $intelligence, wisdom: $wisdom, charisma: $charisma)';
}


}

/// @nodoc
abstract mixin class _$AbilityScoresCopyWith<$Res> implements $AbilityScoresCopyWith<$Res> {
  factory _$AbilityScoresCopyWith(_AbilityScores value, $Res Function(_AbilityScores) _then) = __$AbilityScoresCopyWithImpl;
@override @useResult
$Res call({
 int strength, int dexterity, int constitution, int intelligence, int wisdom, int charisma
});




}
/// @nodoc
class __$AbilityScoresCopyWithImpl<$Res>
    implements _$AbilityScoresCopyWith<$Res> {
  __$AbilityScoresCopyWithImpl(this._self, this._then);

  final _AbilityScores _self;
  final $Res Function(_AbilityScores) _then;

/// Create a copy of AbilityScores
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? strength = null,Object? dexterity = null,Object? constitution = null,Object? intelligence = null,Object? wisdom = null,Object? charisma = null,}) {
  return _then(_AbilityScores(
strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,dexterity: null == dexterity ? _self.dexterity : dexterity // ignore: cast_nullable_to_non_nullable
as int,constitution: null == constitution ? _self.constitution : constitution // ignore: cast_nullable_to_non_nullable
as int,intelligence: null == intelligence ? _self.intelligence : intelligence // ignore: cast_nullable_to_non_nullable
as int,wisdom: null == wisdom ? _self.wisdom : wisdom // ignore: cast_nullable_to_non_nullable
as int,charisma: null == charisma ? _self.charisma : charisma // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
