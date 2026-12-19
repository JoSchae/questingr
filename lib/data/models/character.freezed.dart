// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Character {

 String get id; String get name; String? get portraitKey; SrdRef? get race; SrdRef? get subrace; SrdRef get characterClass; SrdRef? get background; String? get alignment; int get level; int get xp; AbilityScores get abilityScores; bool get inspiration; HitPoints get hitPoints; int get armorClass; int get speed; List<SkillEntry> get skills; Spellcasting? get spellcasting; List<SrdRef> get feats; List<InventoryItem> get equipment; Currency get currency; String get backstory; String get notes; int get schemaVersion; DateTime get createdAt; DateTime get updatedAt; int get version; SyncStatus get syncStatus;
/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterCopyWith<Character> get copyWith => _$CharacterCopyWithImpl<Character>(this as Character, _$identity);

  /// Serializes this Character to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Character;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Character&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.portraitKey, _this.portraitKey) || other.portraitKey == _this.portraitKey)&&(identical(other.race, _this.race) || other.race == _this.race)&&(identical(other.subrace, _this.subrace) || other.subrace == _this.subrace)&&(identical(other.characterClass, _this.characterClass) || other.characterClass == _this.characterClass)&&(identical(other.background, _this.background) || other.background == _this.background)&&(identical(other.alignment, _this.alignment) || other.alignment == _this.alignment)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.xp, _this.xp) || other.xp == _this.xp)&&(identical(other.abilityScores, _this.abilityScores) || other.abilityScores == _this.abilityScores)&&(identical(other.inspiration, _this.inspiration) || other.inspiration == _this.inspiration)&&(identical(other.hitPoints, _this.hitPoints) || other.hitPoints == _this.hitPoints)&&(identical(other.armorClass, _this.armorClass) || other.armorClass == _this.armorClass)&&(identical(other.speed, _this.speed) || other.speed == _this.speed)&&const DeepCollectionEquality().equals(other.skills, _this.skills)&&(identical(other.spellcasting, _this.spellcasting) || other.spellcasting == _this.spellcasting)&&const DeepCollectionEquality().equals(other.feats, _this.feats)&&const DeepCollectionEquality().equals(other.equipment, _this.equipment)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.backstory, _this.backstory) || other.backstory == _this.backstory)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.syncStatus, _this.syncStatus) || other.syncStatus == _this.syncStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Character;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.portraitKey,_this.race,_this.subrace,_this.characterClass,_this.background,_this.alignment,_this.level,_this.xp,_this.abilityScores,_this.inspiration,_this.hitPoints,_this.armorClass,_this.speed,const DeepCollectionEquality().hash(_this.skills),_this.spellcasting,const DeepCollectionEquality().hash(_this.feats),const DeepCollectionEquality().hash(_this.equipment),_this.currency,_this.backstory,_this.notes,_this.schemaVersion,_this.createdAt,_this.updatedAt,_this.version,_this.syncStatus]);
}

@override
String toString() {
  final _this = this as Character;
  return 'Character(id: ${_this.id}, name: ${_this.name}, portraitKey: ${_this.portraitKey}, race: ${_this.race}, subrace: ${_this.subrace}, characterClass: ${_this.characterClass}, background: ${_this.background}, alignment: ${_this.alignment}, level: ${_this.level}, xp: ${_this.xp}, abilityScores: ${_this.abilityScores}, inspiration: ${_this.inspiration}, hitPoints: ${_this.hitPoints}, armorClass: ${_this.armorClass}, speed: ${_this.speed}, skills: ${_this.skills}, spellcasting: ${_this.spellcasting}, feats: ${_this.feats}, equipment: ${_this.equipment}, currency: ${_this.currency}, backstory: ${_this.backstory}, notes: ${_this.notes}, schemaVersion: ${_this.schemaVersion}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, version: ${_this.version}, syncStatus: ${_this.syncStatus})';
}


}

/// @nodoc
abstract mixin class $CharacterCopyWith<$Res>  {
  factory $CharacterCopyWith(Character value, $Res Function(Character) _then) = _$CharacterCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? portraitKey, SrdRef? race, SrdRef? subrace, SrdRef characterClass, SrdRef? background, String? alignment, int level, int xp, AbilityScores abilityScores, bool inspiration, HitPoints hitPoints, int armorClass, int speed, List<SkillEntry> skills, Spellcasting? spellcasting, List<SrdRef> feats, List<InventoryItem> equipment, Currency currency, String backstory, String notes, int schemaVersion, DateTime createdAt, DateTime updatedAt, int version, SyncStatus syncStatus
});


$SrdRefCopyWith<$Res>? get race;$SrdRefCopyWith<$Res>? get subrace;$SrdRefCopyWith<$Res> get characterClass;$SrdRefCopyWith<$Res>? get background;$AbilityScoresCopyWith<$Res> get abilityScores;$HitPointsCopyWith<$Res> get hitPoints;$SpellcastingCopyWith<$Res>? get spellcasting;$CurrencyCopyWith<$Res> get currency;

}
/// @nodoc
class _$CharacterCopyWithImpl<$Res>
    implements $CharacterCopyWith<$Res> {
  _$CharacterCopyWithImpl(this._self, this._then);

  final Character _self;
  final $Res Function(Character) _then;

/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? portraitKey = freezed,Object? race = freezed,Object? subrace = freezed,Object? characterClass = null,Object? background = freezed,Object? alignment = freezed,Object? level = null,Object? xp = null,Object? abilityScores = null,Object? inspiration = null,Object? hitPoints = null,Object? armorClass = null,Object? speed = null,Object? skills = null,Object? spellcasting = freezed,Object? feats = null,Object? equipment = null,Object? currency = null,Object? backstory = null,Object? notes = null,Object? schemaVersion = null,Object? createdAt = null,Object? updatedAt = null,Object? version = null,Object? syncStatus = null,}) {
  return _then(Character(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,portraitKey: freezed == portraitKey ? _self.portraitKey : portraitKey // ignore: cast_nullable_to_non_nullable
as String?,race: freezed == race ? _self.race : race // ignore: cast_nullable_to_non_nullable
as SrdRef?,subrace: freezed == subrace ? _self.subrace : subrace // ignore: cast_nullable_to_non_nullable
as SrdRef?,characterClass: null == characterClass ? _self.characterClass : characterClass // ignore: cast_nullable_to_non_nullable
as SrdRef,background: freezed == background ? _self.background : background // ignore: cast_nullable_to_non_nullable
as SrdRef?,alignment: freezed == alignment ? _self.alignment : alignment // ignore: cast_nullable_to_non_nullable
as String?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as int,abilityScores: null == abilityScores ? _self.abilityScores : abilityScores // ignore: cast_nullable_to_non_nullable
as AbilityScores,inspiration: null == inspiration ? _self.inspiration : inspiration // ignore: cast_nullable_to_non_nullable
as bool,hitPoints: null == hitPoints ? _self.hitPoints : hitPoints // ignore: cast_nullable_to_non_nullable
as HitPoints,armorClass: null == armorClass ? _self.armorClass : armorClass // ignore: cast_nullable_to_non_nullable
as int,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as int,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<SkillEntry>,spellcasting: freezed == spellcasting ? _self.spellcasting : spellcasting // ignore: cast_nullable_to_non_nullable
as Spellcasting?,feats: null == feats ? _self.feats : feats // ignore: cast_nullable_to_non_nullable
as List<SrdRef>,equipment: null == equipment ? _self.equipment : equipment // ignore: cast_nullable_to_non_nullable
as List<InventoryItem>,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,backstory: null == backstory ? _self.backstory : backstory // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,
  ));
}
/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SrdRefCopyWith<$Res>? get race {
    if (_self.race == null) {
    return null;
  }

  return $SrdRefCopyWith<$Res>(_self.race!, (value) {
    return _then(_self.copyWith(race: value));
  });
}/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SrdRefCopyWith<$Res>? get subrace {
    if (_self.subrace == null) {
    return null;
  }

  return $SrdRefCopyWith<$Res>(_self.subrace!, (value) {
    return _then(_self.copyWith(subrace: value));
  });
}/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SrdRefCopyWith<$Res> get characterClass {
  
  return $SrdRefCopyWith<$Res>(_self.characterClass, (value) {
    return _then(_self.copyWith(characterClass: value));
  });
}/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SrdRefCopyWith<$Res>? get background {
    if (_self.background == null) {
    return null;
  }

  return $SrdRefCopyWith<$Res>(_self.background!, (value) {
    return _then(_self.copyWith(background: value));
  });
}/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbilityScoresCopyWith<$Res> get abilityScores {
  
  return $AbilityScoresCopyWith<$Res>(_self.abilityScores, (value) {
    return _then(_self.copyWith(abilityScores: value));
  });
}/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HitPointsCopyWith<$Res> get hitPoints {
  
  return $HitPointsCopyWith<$Res>(_self.hitPoints, (value) {
    return _then(_self.copyWith(hitPoints: value));
  });
}/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpellcastingCopyWith<$Res>? get spellcasting {
    if (_self.spellcasting == null) {
    return null;
  }

  return $SpellcastingCopyWith<$Res>(_self.spellcasting!, (value) {
    return _then(_self.copyWith(spellcasting: value));
  });
}/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrencyCopyWith<$Res> get currency {
  
  return $CurrencyCopyWith<$Res>(_self.currency, (value) {
    return _then(_self.copyWith(currency: value));
  });
}
}


/// Adds pattern-matching-related methods to [Character].
extension CharacterPatterns on Character {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Character value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Character() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Character value)  $default,){
final _that = this;
switch (_that) {
case _Character():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Character value)?  $default,){
final _that = this;
switch (_that) {
case _Character() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? portraitKey,  SrdRef? race,  SrdRef? subrace,  SrdRef characterClass,  SrdRef? background,  String? alignment,  int level,  int xp,  AbilityScores abilityScores,  bool inspiration,  HitPoints hitPoints,  int armorClass,  int speed,  List<SkillEntry> skills,  Spellcasting? spellcasting,  List<SrdRef> feats,  List<InventoryItem> equipment,  Currency currency,  String backstory,  String notes,  int schemaVersion,  DateTime createdAt,  DateTime updatedAt,  int version,  SyncStatus syncStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Character() when $default != null:
return $default(_that.id,_that.name,_that.portraitKey,_that.race,_that.subrace,_that.characterClass,_that.background,_that.alignment,_that.level,_that.xp,_that.abilityScores,_that.inspiration,_that.hitPoints,_that.armorClass,_that.speed,_that.skills,_that.spellcasting,_that.feats,_that.equipment,_that.currency,_that.backstory,_that.notes,_that.schemaVersion,_that.createdAt,_that.updatedAt,_that.version,_that.syncStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? portraitKey,  SrdRef? race,  SrdRef? subrace,  SrdRef characterClass,  SrdRef? background,  String? alignment,  int level,  int xp,  AbilityScores abilityScores,  bool inspiration,  HitPoints hitPoints,  int armorClass,  int speed,  List<SkillEntry> skills,  Spellcasting? spellcasting,  List<SrdRef> feats,  List<InventoryItem> equipment,  Currency currency,  String backstory,  String notes,  int schemaVersion,  DateTime createdAt,  DateTime updatedAt,  int version,  SyncStatus syncStatus)  $default,) {final _that = this;
switch (_that) {
case _Character():
return $default(_that.id,_that.name,_that.portraitKey,_that.race,_that.subrace,_that.characterClass,_that.background,_that.alignment,_that.level,_that.xp,_that.abilityScores,_that.inspiration,_that.hitPoints,_that.armorClass,_that.speed,_that.skills,_that.spellcasting,_that.feats,_that.equipment,_that.currency,_that.backstory,_that.notes,_that.schemaVersion,_that.createdAt,_that.updatedAt,_that.version,_that.syncStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? portraitKey,  SrdRef? race,  SrdRef? subrace,  SrdRef characterClass,  SrdRef? background,  String? alignment,  int level,  int xp,  AbilityScores abilityScores,  bool inspiration,  HitPoints hitPoints,  int armorClass,  int speed,  List<SkillEntry> skills,  Spellcasting? spellcasting,  List<SrdRef> feats,  List<InventoryItem> equipment,  Currency currency,  String backstory,  String notes,  int schemaVersion,  DateTime createdAt,  DateTime updatedAt,  int version,  SyncStatus syncStatus)?  $default,) {final _that = this;
switch (_that) {
case _Character() when $default != null:
return $default(_that.id,_that.name,_that.portraitKey,_that.race,_that.subrace,_that.characterClass,_that.background,_that.alignment,_that.level,_that.xp,_that.abilityScores,_that.inspiration,_that.hitPoints,_that.armorClass,_that.speed,_that.skills,_that.spellcasting,_that.feats,_that.equipment,_that.currency,_that.backstory,_that.notes,_that.schemaVersion,_that.createdAt,_that.updatedAt,_that.version,_that.syncStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Character extends Character {
  const _Character({required this.id, required this.name, this.portraitKey, this.race, this.subrace, required this.characterClass, this.background, this.alignment, this.level = 1, this.xp = 0, required this.abilityScores, this.inspiration = false, required this.hitPoints, this.armorClass = 10, this.speed = 30,  List<SkillEntry> skills = const [], this.spellcasting,  List<SrdRef> feats = const [],  List<InventoryItem> equipment = const [], this.currency = const Currency(), this.backstory = '', this.notes = '', this.schemaVersion = characterSchemaVersion, required this.createdAt, required this.updatedAt, this.version = 1, this.syncStatus = SyncStatus.clean}): _skills = skills,_feats = feats,_equipment = equipment,super._();
  factory _Character.fromJson(Map<String, dynamic> json) => _$CharacterFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? portraitKey;
@override final  SrdRef? race;
@override final  SrdRef? subrace;
@override final  SrdRef characterClass;
@override final  SrdRef? background;
@override final  String? alignment;
@override@JsonKey() final  int level;
@override@JsonKey() final  int xp;
@override final  AbilityScores abilityScores;
@override@JsonKey() final  bool inspiration;
@override final  HitPoints hitPoints;
@override@JsonKey() final  int armorClass;
@override@JsonKey() final  int speed;
 final  List<SkillEntry> _skills;
@override@JsonKey() List<SkillEntry> get skills {
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skills);
}

@override final  Spellcasting? spellcasting;
 final  List<SrdRef> _feats;
@override@JsonKey() List<SrdRef> get feats {
  if (_feats is EqualUnmodifiableListView) return _feats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_feats);
}

 final  List<InventoryItem> _equipment;
@override@JsonKey() List<InventoryItem> get equipment {
  if (_equipment is EqualUnmodifiableListView) return _equipment;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_equipment);
}

@override@JsonKey() final  Currency currency;
@override@JsonKey() final  String backstory;
@override@JsonKey() final  String notes;
@override@JsonKey() final  int schemaVersion;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey() final  int version;
@override@JsonKey() final  SyncStatus syncStatus;

/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterCopyWith<_Character> get copyWith => __$CharacterCopyWithImpl<_Character>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CharacterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Character&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.portraitKey, portraitKey) || other.portraitKey == portraitKey)&&(identical(other.race, race) || other.race == race)&&(identical(other.subrace, subrace) || other.subrace == subrace)&&(identical(other.characterClass, characterClass) || other.characterClass == characterClass)&&(identical(other.background, background) || other.background == background)&&(identical(other.alignment, alignment) || other.alignment == alignment)&&(identical(other.level, level) || other.level == level)&&(identical(other.xp, xp) || other.xp == xp)&&(identical(other.abilityScores, abilityScores) || other.abilityScores == abilityScores)&&(identical(other.inspiration, inspiration) || other.inspiration == inspiration)&&(identical(other.hitPoints, hitPoints) || other.hitPoints == hitPoints)&&(identical(other.armorClass, armorClass) || other.armorClass == armorClass)&&(identical(other.speed, speed) || other.speed == speed)&&const DeepCollectionEquality().equals(other.skills, _skills)&&(identical(other.spellcasting, spellcasting) || other.spellcasting == spellcasting)&&const DeepCollectionEquality().equals(other.feats, _feats)&&const DeepCollectionEquality().equals(other.equipment, _equipment)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.backstory, backstory) || other.backstory == backstory)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,portraitKey,race,subrace,characterClass,background,alignment,level,xp,abilityScores,inspiration,hitPoints,armorClass,speed,const DeepCollectionEquality().hash(_skills),spellcasting,const DeepCollectionEquality().hash(_feats),const DeepCollectionEquality().hash(_equipment),currency,backstory,notes,schemaVersion,createdAt,updatedAt,version,syncStatus]);
}

@override
String toString() {
    return 'Character(id: $id, name: $name, portraitKey: $portraitKey, race: $race, subrace: $subrace, characterClass: $characterClass, background: $background, alignment: $alignment, level: $level, xp: $xp, abilityScores: $abilityScores, inspiration: $inspiration, hitPoints: $hitPoints, armorClass: $armorClass, speed: $speed, skills: $skills, spellcasting: $spellcasting, feats: $feats, equipment: $equipment, currency: $currency, backstory: $backstory, notes: $notes, schemaVersion: $schemaVersion, createdAt: $createdAt, updatedAt: $updatedAt, version: $version, syncStatus: $syncStatus)';
}


}

/// @nodoc
abstract mixin class _$CharacterCopyWith<$Res> implements $CharacterCopyWith<$Res> {
  factory _$CharacterCopyWith(_Character value, $Res Function(_Character) _then) = __$CharacterCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? portraitKey, SrdRef? race, SrdRef? subrace, SrdRef characterClass, SrdRef? background, String? alignment, int level, int xp, AbilityScores abilityScores, bool inspiration, HitPoints hitPoints, int armorClass, int speed, List<SkillEntry> skills, Spellcasting? spellcasting, List<SrdRef> feats, List<InventoryItem> equipment, Currency currency, String backstory, String notes, int schemaVersion, DateTime createdAt, DateTime updatedAt, int version, SyncStatus syncStatus
});


@override $SrdRefCopyWith<$Res>? get race;@override $SrdRefCopyWith<$Res>? get subrace;@override $SrdRefCopyWith<$Res> get characterClass;@override $SrdRefCopyWith<$Res>? get background;@override $AbilityScoresCopyWith<$Res> get abilityScores;@override $HitPointsCopyWith<$Res> get hitPoints;@override $SpellcastingCopyWith<$Res>? get spellcasting;@override $CurrencyCopyWith<$Res> get currency;

}
/// @nodoc
class __$CharacterCopyWithImpl<$Res>
    implements _$CharacterCopyWith<$Res> {
  __$CharacterCopyWithImpl(this._self, this._then);

  final _Character _self;
  final $Res Function(_Character) _then;

/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? portraitKey = freezed,Object? race = freezed,Object? subrace = freezed,Object? characterClass = null,Object? background = freezed,Object? alignment = freezed,Object? level = null,Object? xp = null,Object? abilityScores = null,Object? inspiration = null,Object? hitPoints = null,Object? armorClass = null,Object? speed = null,Object? skills = null,Object? spellcasting = freezed,Object? feats = null,Object? equipment = null,Object? currency = null,Object? backstory = null,Object? notes = null,Object? schemaVersion = null,Object? createdAt = null,Object? updatedAt = null,Object? version = null,Object? syncStatus = null,}) {
  return _then(_Character(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,portraitKey: freezed == portraitKey ? _self.portraitKey : portraitKey // ignore: cast_nullable_to_non_nullable
as String?,race: freezed == race ? _self.race : race // ignore: cast_nullable_to_non_nullable
as SrdRef?,subrace: freezed == subrace ? _self.subrace : subrace // ignore: cast_nullable_to_non_nullable
as SrdRef?,characterClass: null == characterClass ? _self.characterClass : characterClass // ignore: cast_nullable_to_non_nullable
as SrdRef,background: freezed == background ? _self.background : background // ignore: cast_nullable_to_non_nullable
as SrdRef?,alignment: freezed == alignment ? _self.alignment : alignment // ignore: cast_nullable_to_non_nullable
as String?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as int,abilityScores: null == abilityScores ? _self.abilityScores : abilityScores // ignore: cast_nullable_to_non_nullable
as AbilityScores,inspiration: null == inspiration ? _self.inspiration : inspiration // ignore: cast_nullable_to_non_nullable
as bool,hitPoints: null == hitPoints ? _self.hitPoints : hitPoints // ignore: cast_nullable_to_non_nullable
as HitPoints,armorClass: null == armorClass ? _self.armorClass : armorClass // ignore: cast_nullable_to_non_nullable
as int,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as int,skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<SkillEntry>,spellcasting: freezed == spellcasting ? _self.spellcasting : spellcasting // ignore: cast_nullable_to_non_nullable
as Spellcasting?,feats: null == feats ? _self._feats : feats // ignore: cast_nullable_to_non_nullable
as List<SrdRef>,equipment: null == equipment ? _self._equipment : equipment // ignore: cast_nullable_to_non_nullable
as List<InventoryItem>,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,backstory: null == backstory ? _self.backstory : backstory // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,
  ));
}

/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SrdRefCopyWith<$Res>? get race {
    if (_self.race == null) {
    return null;
  }

  return $SrdRefCopyWith<$Res>(_self.race!, (value) {
    return _then(_self.copyWith(race: value));
  });
}/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SrdRefCopyWith<$Res>? get subrace {
    if (_self.subrace == null) {
    return null;
  }

  return $SrdRefCopyWith<$Res>(_self.subrace!, (value) {
    return _then(_self.copyWith(subrace: value));
  });
}/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SrdRefCopyWith<$Res> get characterClass {
  
  return $SrdRefCopyWith<$Res>(_self.characterClass, (value) {
    return _then(_self.copyWith(characterClass: value));
  });
}/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SrdRefCopyWith<$Res>? get background {
    if (_self.background == null) {
    return null;
  }

  return $SrdRefCopyWith<$Res>(_self.background!, (value) {
    return _then(_self.copyWith(background: value));
  });
}/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AbilityScoresCopyWith<$Res> get abilityScores {
  
  return $AbilityScoresCopyWith<$Res>(_self.abilityScores, (value) {
    return _then(_self.copyWith(abilityScores: value));
  });
}/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HitPointsCopyWith<$Res> get hitPoints {
  
  return $HitPointsCopyWith<$Res>(_self.hitPoints, (value) {
    return _then(_self.copyWith(hitPoints: value));
  });
}/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpellcastingCopyWith<$Res>? get spellcasting {
    if (_self.spellcasting == null) {
    return null;
  }

  return $SpellcastingCopyWith<$Res>(_self.spellcasting!, (value) {
    return _then(_self.copyWith(spellcasting: value));
  });
}/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrencyCopyWith<$Res> get currency {
  
  return $CurrencyCopyWith<$Res>(_self.currency, (value) {
    return _then(_self.copyWith(currency: value));
  });
}
}

// dart format on
