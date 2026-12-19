// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'spellcasting.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SpellSlotTrack {

 int get level; int get total; int get used;
/// Create a copy of SpellSlotTrack
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpellSlotTrackCopyWith<SpellSlotTrack> get copyWith => _$SpellSlotTrackCopyWithImpl<SpellSlotTrack>(this as SpellSlotTrack, _$identity);

  /// Serializes this SpellSlotTrack to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SpellSlotTrack;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpellSlotTrack&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.used, _this.used) || other.used == _this.used));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SpellSlotTrack;
  return Object.hash(runtimeType,_this.level,_this.total,_this.used);
}

@override
String toString() {
  final _this = this as SpellSlotTrack;
  return 'SpellSlotTrack(level: ${_this.level}, total: ${_this.total}, used: ${_this.used})';
}


}

/// @nodoc
abstract mixin class $SpellSlotTrackCopyWith<$Res>  {
  factory $SpellSlotTrackCopyWith(SpellSlotTrack value, $Res Function(SpellSlotTrack) _then) = _$SpellSlotTrackCopyWithImpl;
@useResult
$Res call({
 int level, int total, int used
});




}
/// @nodoc
class _$SpellSlotTrackCopyWithImpl<$Res>
    implements $SpellSlotTrackCopyWith<$Res> {
  _$SpellSlotTrackCopyWithImpl(this._self, this._then);

  final SpellSlotTrack _self;
  final $Res Function(SpellSlotTrack) _then;

/// Create a copy of SpellSlotTrack
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? level = null,Object? total = null,Object? used = null,}) {
  return _then(SpellSlotTrack(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SpellSlotTrack].
extension SpellSlotTrackPatterns on SpellSlotTrack {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpellSlotTrack value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpellSlotTrack() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpellSlotTrack value)  $default,){
final _that = this;
switch (_that) {
case _SpellSlotTrack():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpellSlotTrack value)?  $default,){
final _that = this;
switch (_that) {
case _SpellSlotTrack() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int level,  int total,  int used)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpellSlotTrack() when $default != null:
return $default(_that.level,_that.total,_that.used);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int level,  int total,  int used)  $default,) {final _that = this;
switch (_that) {
case _SpellSlotTrack():
return $default(_that.level,_that.total,_that.used);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int level,  int total,  int used)?  $default,) {final _that = this;
switch (_that) {
case _SpellSlotTrack() when $default != null:
return $default(_that.level,_that.total,_that.used);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpellSlotTrack extends SpellSlotTrack {
  const _SpellSlotTrack({required this.level, this.total = 0, this.used = 0}): super._();
  factory _SpellSlotTrack.fromJson(Map<String, dynamic> json) => _$SpellSlotTrackFromJson(json);

@override final  int level;
@override@JsonKey() final  int total;
@override@JsonKey() final  int used;

/// Create a copy of SpellSlotTrack
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpellSlotTrackCopyWith<_SpellSlotTrack> get copyWith => __$SpellSlotTrackCopyWithImpl<_SpellSlotTrack>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpellSlotTrackToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpellSlotTrack&&(identical(other.level, level) || other.level == level)&&(identical(other.total, total) || other.total == total)&&(identical(other.used, used) || other.used == used));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,level,total,used);
}

@override
String toString() {
    return 'SpellSlotTrack(level: $level, total: $total, used: $used)';
}


}

/// @nodoc
abstract mixin class _$SpellSlotTrackCopyWith<$Res> implements $SpellSlotTrackCopyWith<$Res> {
  factory _$SpellSlotTrackCopyWith(_SpellSlotTrack value, $Res Function(_SpellSlotTrack) _then) = __$SpellSlotTrackCopyWithImpl;
@override @useResult
$Res call({
 int level, int total, int used
});




}
/// @nodoc
class __$SpellSlotTrackCopyWithImpl<$Res>
    implements _$SpellSlotTrackCopyWith<$Res> {
  __$SpellSlotTrackCopyWithImpl(this._self, this._then);

  final _SpellSlotTrack _self;
  final $Res Function(_SpellSlotTrack) _then;

/// Create a copy of SpellSlotTrack
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,Object? total = null,Object? used = null,}) {
  return _then(_SpellSlotTrack(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Spellcasting {

 String get ability; List<SpellSlotTrack> get slots; List<String> get knownSpells; List<String> get preparedSpells;
/// Create a copy of Spellcasting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpellcastingCopyWith<Spellcasting> get copyWith => _$SpellcastingCopyWithImpl<Spellcasting>(this as Spellcasting, _$identity);

  /// Serializes this Spellcasting to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Spellcasting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Spellcasting&&(identical(other.ability, _this.ability) || other.ability == _this.ability)&&const DeepCollectionEquality().equals(other.slots, _this.slots)&&const DeepCollectionEquality().equals(other.knownSpells, _this.knownSpells)&&const DeepCollectionEquality().equals(other.preparedSpells, _this.preparedSpells));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Spellcasting;
  return Object.hash(runtimeType,_this.ability,const DeepCollectionEquality().hash(_this.slots),const DeepCollectionEquality().hash(_this.knownSpells),const DeepCollectionEquality().hash(_this.preparedSpells));
}

@override
String toString() {
  final _this = this as Spellcasting;
  return 'Spellcasting(ability: ${_this.ability}, slots: ${_this.slots}, knownSpells: ${_this.knownSpells}, preparedSpells: ${_this.preparedSpells})';
}


}

/// @nodoc
abstract mixin class $SpellcastingCopyWith<$Res>  {
  factory $SpellcastingCopyWith(Spellcasting value, $Res Function(Spellcasting) _then) = _$SpellcastingCopyWithImpl;
@useResult
$Res call({
 String ability, List<SpellSlotTrack> slots, List<String> knownSpells, List<String> preparedSpells
});




}
/// @nodoc
class _$SpellcastingCopyWithImpl<$Res>
    implements $SpellcastingCopyWith<$Res> {
  _$SpellcastingCopyWithImpl(this._self, this._then);

  final Spellcasting _self;
  final $Res Function(Spellcasting) _then;

/// Create a copy of Spellcasting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ability = null,Object? slots = null,Object? knownSpells = null,Object? preparedSpells = null,}) {
  return _then(Spellcasting(
ability: null == ability ? _self.ability : ability // ignore: cast_nullable_to_non_nullable
as String,slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as List<SpellSlotTrack>,knownSpells: null == knownSpells ? _self.knownSpells : knownSpells // ignore: cast_nullable_to_non_nullable
as List<String>,preparedSpells: null == preparedSpells ? _self.preparedSpells : preparedSpells // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Spellcasting].
extension SpellcastingPatterns on Spellcasting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Spellcasting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Spellcasting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Spellcasting value)  $default,){
final _that = this;
switch (_that) {
case _Spellcasting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Spellcasting value)?  $default,){
final _that = this;
switch (_that) {
case _Spellcasting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ability,  List<SpellSlotTrack> slots,  List<String> knownSpells,  List<String> preparedSpells)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Spellcasting() when $default != null:
return $default(_that.ability,_that.slots,_that.knownSpells,_that.preparedSpells);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ability,  List<SpellSlotTrack> slots,  List<String> knownSpells,  List<String> preparedSpells)  $default,) {final _that = this;
switch (_that) {
case _Spellcasting():
return $default(_that.ability,_that.slots,_that.knownSpells,_that.preparedSpells);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ability,  List<SpellSlotTrack> slots,  List<String> knownSpells,  List<String> preparedSpells)?  $default,) {final _that = this;
switch (_that) {
case _Spellcasting() when $default != null:
return $default(_that.ability,_that.slots,_that.knownSpells,_that.preparedSpells);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Spellcasting implements Spellcasting {
  const _Spellcasting({required this.ability,  List<SpellSlotTrack> slots = const [],  List<String> knownSpells = const [],  List<String> preparedSpells = const []}): _slots = slots,_knownSpells = knownSpells,_preparedSpells = preparedSpells;
  factory _Spellcasting.fromJson(Map<String, dynamic> json) => _$SpellcastingFromJson(json);

@override final  String ability;
 final  List<SpellSlotTrack> _slots;
@override@JsonKey() List<SpellSlotTrack> get slots {
  if (_slots is EqualUnmodifiableListView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slots);
}

 final  List<String> _knownSpells;
@override@JsonKey() List<String> get knownSpells {
  if (_knownSpells is EqualUnmodifiableListView) return _knownSpells;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_knownSpells);
}

 final  List<String> _preparedSpells;
@override@JsonKey() List<String> get preparedSpells {
  if (_preparedSpells is EqualUnmodifiableListView) return _preparedSpells;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_preparedSpells);
}


/// Create a copy of Spellcasting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpellcastingCopyWith<_Spellcasting> get copyWith => __$SpellcastingCopyWithImpl<_Spellcasting>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpellcastingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Spellcasting&&(identical(other.ability, ability) || other.ability == ability)&&const DeepCollectionEquality().equals(other.slots, _slots)&&const DeepCollectionEquality().equals(other.knownSpells, _knownSpells)&&const DeepCollectionEquality().equals(other.preparedSpells, _preparedSpells));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ability,const DeepCollectionEquality().hash(_slots),const DeepCollectionEquality().hash(_knownSpells),const DeepCollectionEquality().hash(_preparedSpells));
}

@override
String toString() {
    return 'Spellcasting(ability: $ability, slots: $slots, knownSpells: $knownSpells, preparedSpells: $preparedSpells)';
}


}

/// @nodoc
abstract mixin class _$SpellcastingCopyWith<$Res> implements $SpellcastingCopyWith<$Res> {
  factory _$SpellcastingCopyWith(_Spellcasting value, $Res Function(_Spellcasting) _then) = __$SpellcastingCopyWithImpl;
@override @useResult
$Res call({
 String ability, List<SpellSlotTrack> slots, List<String> knownSpells, List<String> preparedSpells
});




}
/// @nodoc
class __$SpellcastingCopyWithImpl<$Res>
    implements _$SpellcastingCopyWith<$Res> {
  __$SpellcastingCopyWithImpl(this._self, this._then);

  final _Spellcasting _self;
  final $Res Function(_Spellcasting) _then;

/// Create a copy of Spellcasting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ability = null,Object? slots = null,Object? knownSpells = null,Object? preparedSpells = null,}) {
  return _then(_Spellcasting(
ability: null == ability ? _self.ability : ability // ignore: cast_nullable_to_non_nullable
as String,slots: null == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as List<SpellSlotTrack>,knownSpells: null == knownSpells ? _self._knownSpells : knownSpells // ignore: cast_nullable_to_non_nullable
as List<String>,preparedSpells: null == preparedSpells ? _self._preparedSpells : preparedSpells // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
