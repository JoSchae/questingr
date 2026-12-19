// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CharacterRowsTable extends CharacterRows
    with TableInfo<$CharacterRowsTable, CharacterRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharacterRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _classIndexMeta = const VerificationMeta(
    'classIndex',
  );
  @override
  late final GeneratedColumn<String> classIndex = GeneratedColumn<String>(
    'class_index',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    level,
    classIndex,
    data,
    createdAt,
    updatedAt,
    version,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'character_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<CharacterRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('class_index')) {
      context.handle(
        _classIndexMeta,
        classIndex.isAcceptableOrUnknown(data['class_index']!, _classIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_classIndexMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    } else if (isInserting) {
      context.missing(_syncStatusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CharacterRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CharacterRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      classIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}class_index'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
    );
  }

  @override
  $CharacterRowsTable createAlias(String alias) {
    return $CharacterRowsTable(attachedDatabase, alias);
  }
}

class CharacterRow extends DataClass implements Insertable<CharacterRow> {
  final String id;
  final String name;
  final int level;
  final String classIndex;
  final String data;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int version;
  final String syncStatus;
  const CharacterRow({
    required this.id,
    required this.name,
    required this.level,
    required this.classIndex,
    required this.data,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['level'] = Variable<int>(level);
    map['class_index'] = Variable<String>(classIndex);
    map['data'] = Variable<String>(data);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['version'] = Variable<int>(version);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  CharacterRowsCompanion toCompanion(bool nullToAbsent) {
    return CharacterRowsCompanion(
      id: Value(id),
      name: Value(name),
      level: Value(level),
      classIndex: Value(classIndex),
      data: Value(data),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      version: Value(version),
      syncStatus: Value(syncStatus),
    );
  }

  factory CharacterRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CharacterRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      level: serializer.fromJson<int>(json['level']),
      classIndex: serializer.fromJson<String>(json['classIndex']),
      data: serializer.fromJson<String>(json['data']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      version: serializer.fromJson<int>(json['version']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'level': serializer.toJson<int>(level),
      'classIndex': serializer.toJson<String>(classIndex),
      'data': serializer.toJson<String>(data),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'version': serializer.toJson<int>(version),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  CharacterRow copyWith({
    String? id,
    String? name,
    int? level,
    String? classIndex,
    String? data,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? version,
    String? syncStatus,
  }) => CharacterRow(
    id: id ?? this.id,
    name: name ?? this.name,
    level: level ?? this.level,
    classIndex: classIndex ?? this.classIndex,
    data: data ?? this.data,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    version: version ?? this.version,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  CharacterRow copyWithCompanion(CharacterRowsCompanion data) {
    return CharacterRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      level: data.level.present ? data.level.value : this.level,
      classIndex: data.classIndex.present
          ? data.classIndex.value
          : this.classIndex,
      data: data.data.present ? data.data.value : this.data,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      version: data.version.present ? data.version.value : this.version,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CharacterRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('level: $level, ')
          ..write('classIndex: $classIndex, ')
          ..write('data: $data, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('version: $version, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    level,
    classIndex,
    data,
    createdAt,
    updatedAt,
    version,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CharacterRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.level == this.level &&
          other.classIndex == this.classIndex &&
          other.data == this.data &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.version == this.version &&
          other.syncStatus == this.syncStatus);
}

class CharacterRowsCompanion extends UpdateCompanion<CharacterRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> level;
  final Value<String> classIndex;
  final Value<String> data;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> version;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const CharacterRowsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.level = const Value.absent(),
    this.classIndex = const Value.absent(),
    this.data = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CharacterRowsCompanion.insert({
    required String id,
    required String name,
    required int level,
    required String classIndex,
    required String data,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int version,
    required String syncStatus,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       level = Value(level),
       classIndex = Value(classIndex),
       data = Value(data),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       version = Value(version),
       syncStatus = Value(syncStatus);
  static Insertable<CharacterRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? level,
    Expression<String>? classIndex,
    Expression<String>? data,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? version,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (level != null) 'level': level,
      if (classIndex != null) 'class_index': classIndex,
      if (data != null) 'data': data,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (version != null) 'version': version,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CharacterRowsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? level,
    Value<String>? classIndex,
    Value<String>? data,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? version,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return CharacterRowsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      level: level ?? this.level,
      classIndex: classIndex ?? this.classIndex,
      data: data ?? this.data,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      version: version ?? this.version,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (classIndex.present) {
      map['class_index'] = Variable<String>(classIndex.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharacterRowsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('level: $level, ')
          ..write('classIndex: $classIndex, ')
          ..write('data: $data, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('version: $version, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InventoryItemRowsTable extends InventoryItemRows
    with TableInfo<$InventoryItemRowsTable, InventoryItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryItemRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<String> characterId = GeneratedColumn<String>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES character_rows (id)',
    ),
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, characterId, data, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_item_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<InventoryItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}character_id'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $InventoryItemRowsTable createAlias(String alias) {
    return $InventoryItemRowsTable(attachedDatabase, alias);
  }
}

class InventoryItemRow extends DataClass
    implements Insertable<InventoryItemRow> {
  final String id;
  final String characterId;
  final String data;
  final DateTime updatedAt;
  const InventoryItemRow({
    required this.id,
    required this.characterId,
    required this.data,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['character_id'] = Variable<String>(characterId);
    map['data'] = Variable<String>(data);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  InventoryItemRowsCompanion toCompanion(bool nullToAbsent) {
    return InventoryItemRowsCompanion(
      id: Value(id),
      characterId: Value(characterId),
      data: Value(data),
      updatedAt: Value(updatedAt),
    );
  }

  factory InventoryItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryItemRow(
      id: serializer.fromJson<String>(json['id']),
      characterId: serializer.fromJson<String>(json['characterId']),
      data: serializer.fromJson<String>(json['data']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'characterId': serializer.toJson<String>(characterId),
      'data': serializer.toJson<String>(data),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  InventoryItemRow copyWith({
    String? id,
    String? characterId,
    String? data,
    DateTime? updatedAt,
  }) => InventoryItemRow(
    id: id ?? this.id,
    characterId: characterId ?? this.characterId,
    data: data ?? this.data,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  InventoryItemRow copyWithCompanion(InventoryItemRowsCompanion data) {
    return InventoryItemRow(
      id: data.id.present ? data.id.value : this.id,
      characterId: data.characterId.present
          ? data.characterId.value
          : this.characterId,
      data: data.data.present ? data.data.value : this.data,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryItemRow(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('data: $data, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, characterId, data, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryItemRow &&
          other.id == this.id &&
          other.characterId == this.characterId &&
          other.data == this.data &&
          other.updatedAt == this.updatedAt);
}

class InventoryItemRowsCompanion extends UpdateCompanion<InventoryItemRow> {
  final Value<String> id;
  final Value<String> characterId;
  final Value<String> data;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const InventoryItemRowsCompanion({
    this.id = const Value.absent(),
    this.characterId = const Value.absent(),
    this.data = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InventoryItemRowsCompanion.insert({
    required String id,
    required String characterId,
    required String data,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       characterId = Value(characterId),
       data = Value(data),
       updatedAt = Value(updatedAt);
  static Insertable<InventoryItemRow> custom({
    Expression<String>? id,
    Expression<String>? characterId,
    Expression<String>? data,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (characterId != null) 'character_id': characterId,
      if (data != null) 'data': data,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InventoryItemRowsCompanion copyWith({
    Value<String>? id,
    Value<String>? characterId,
    Value<String>? data,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return InventoryItemRowsCompanion(
      id: id ?? this.id,
      characterId: characterId ?? this.characterId,
      data: data ?? this.data,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<String>(characterId.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryItemRowsCompanion(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('data: $data, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SrdEntryRowsTable extends SrdEntryRows
    with TableInfo<$SrdEntryRowsTable, SrdEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SrdEntryRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _srdIndexMeta = const VerificationMeta(
    'srdIndex',
  );
  @override
  late final GeneratedColumn<String> srdIndex = GeneratedColumn<String>(
    'srd_index',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _srdVersionMeta = const VerificationMeta(
    'srdVersion',
  );
  @override
  late final GeneratedColumn<String> srdVersion = GeneratedColumn<String>(
    'srd_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    category,
    srdIndex,
    name,
    payload,
    srdVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'srd_entry_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<SrdEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('srd_index')) {
      context.handle(
        _srdIndexMeta,
        srdIndex.isAcceptableOrUnknown(data['srd_index']!, _srdIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_srdIndexMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('srd_version')) {
      context.handle(
        _srdVersionMeta,
        srdVersion.isAcceptableOrUnknown(data['srd_version']!, _srdVersionMeta),
      );
    } else if (isInserting) {
      context.missing(_srdVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {category, srdIndex};
  @override
  SrdEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SrdEntryRow(
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      srdIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}srd_index'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      srdVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}srd_version'],
      )!,
    );
  }

  @override
  $SrdEntryRowsTable createAlias(String alias) {
    return $SrdEntryRowsTable(attachedDatabase, alias);
  }
}

class SrdEntryRow extends DataClass implements Insertable<SrdEntryRow> {
  final String category;
  final String srdIndex;
  final String name;
  final String payload;
  final String srdVersion;
  const SrdEntryRow({
    required this.category,
    required this.srdIndex,
    required this.name,
    required this.payload,
    required this.srdVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['category'] = Variable<String>(category);
    map['srd_index'] = Variable<String>(srdIndex);
    map['name'] = Variable<String>(name);
    map['payload'] = Variable<String>(payload);
    map['srd_version'] = Variable<String>(srdVersion);
    return map;
  }

  SrdEntryRowsCompanion toCompanion(bool nullToAbsent) {
    return SrdEntryRowsCompanion(
      category: Value(category),
      srdIndex: Value(srdIndex),
      name: Value(name),
      payload: Value(payload),
      srdVersion: Value(srdVersion),
    );
  }

  factory SrdEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SrdEntryRow(
      category: serializer.fromJson<String>(json['category']),
      srdIndex: serializer.fromJson<String>(json['srdIndex']),
      name: serializer.fromJson<String>(json['name']),
      payload: serializer.fromJson<String>(json['payload']),
      srdVersion: serializer.fromJson<String>(json['srdVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'category': serializer.toJson<String>(category),
      'srdIndex': serializer.toJson<String>(srdIndex),
      'name': serializer.toJson<String>(name),
      'payload': serializer.toJson<String>(payload),
      'srdVersion': serializer.toJson<String>(srdVersion),
    };
  }

  SrdEntryRow copyWith({
    String? category,
    String? srdIndex,
    String? name,
    String? payload,
    String? srdVersion,
  }) => SrdEntryRow(
    category: category ?? this.category,
    srdIndex: srdIndex ?? this.srdIndex,
    name: name ?? this.name,
    payload: payload ?? this.payload,
    srdVersion: srdVersion ?? this.srdVersion,
  );
  SrdEntryRow copyWithCompanion(SrdEntryRowsCompanion data) {
    return SrdEntryRow(
      category: data.category.present ? data.category.value : this.category,
      srdIndex: data.srdIndex.present ? data.srdIndex.value : this.srdIndex,
      name: data.name.present ? data.name.value : this.name,
      payload: data.payload.present ? data.payload.value : this.payload,
      srdVersion: data.srdVersion.present
          ? data.srdVersion.value
          : this.srdVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SrdEntryRow(')
          ..write('category: $category, ')
          ..write('srdIndex: $srdIndex, ')
          ..write('name: $name, ')
          ..write('payload: $payload, ')
          ..write('srdVersion: $srdVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(category, srdIndex, name, payload, srdVersion);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SrdEntryRow &&
          other.category == this.category &&
          other.srdIndex == this.srdIndex &&
          other.name == this.name &&
          other.payload == this.payload &&
          other.srdVersion == this.srdVersion);
}

class SrdEntryRowsCompanion extends UpdateCompanion<SrdEntryRow> {
  final Value<String> category;
  final Value<String> srdIndex;
  final Value<String> name;
  final Value<String> payload;
  final Value<String> srdVersion;
  final Value<int> rowid;
  const SrdEntryRowsCompanion({
    this.category = const Value.absent(),
    this.srdIndex = const Value.absent(),
    this.name = const Value.absent(),
    this.payload = const Value.absent(),
    this.srdVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SrdEntryRowsCompanion.insert({
    required String category,
    required String srdIndex,
    required String name,
    required String payload,
    required String srdVersion,
    this.rowid = const Value.absent(),
  }) : category = Value(category),
       srdIndex = Value(srdIndex),
       name = Value(name),
       payload = Value(payload),
       srdVersion = Value(srdVersion);
  static Insertable<SrdEntryRow> custom({
    Expression<String>? category,
    Expression<String>? srdIndex,
    Expression<String>? name,
    Expression<String>? payload,
    Expression<String>? srdVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (category != null) 'category': category,
      if (srdIndex != null) 'srd_index': srdIndex,
      if (name != null) 'name': name,
      if (payload != null) 'payload': payload,
      if (srdVersion != null) 'srd_version': srdVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SrdEntryRowsCompanion copyWith({
    Value<String>? category,
    Value<String>? srdIndex,
    Value<String>? name,
    Value<String>? payload,
    Value<String>? srdVersion,
    Value<int>? rowid,
  }) {
    return SrdEntryRowsCompanion(
      category: category ?? this.category,
      srdIndex: srdIndex ?? this.srdIndex,
      name: name ?? this.name,
      payload: payload ?? this.payload,
      srdVersion: srdVersion ?? this.srdVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (srdIndex.present) {
      map['srd_index'] = Variable<String>(srdIndex.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (srdVersion.present) {
      map['srd_version'] = Variable<String>(srdVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SrdEntryRowsCompanion(')
          ..write('category: $category, ')
          ..write('srdIndex: $srdIndex, ')
          ..write('name: $name, ')
          ..write('payload: $payload, ')
          ..write('srdVersion: $srdVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CharacterRowsTable characterRows = $CharacterRowsTable(this);
  late final $InventoryItemRowsTable inventoryItemRows =
      $InventoryItemRowsTable(this);
  late final $SrdEntryRowsTable srdEntryRows = $SrdEntryRowsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    characterRows,
    inventoryItemRows,
    srdEntryRows,
  ];
}

typedef $$CharacterRowsTableCreateCompanionBuilder =
    CharacterRowsCompanion Function({
      required String id,
      required String name,
      required int level,
      required String classIndex,
      required String data,
      required DateTime createdAt,
      required DateTime updatedAt,
      required int version,
      required String syncStatus,
      Value<int> rowid,
    });
typedef $$CharacterRowsTableUpdateCompanionBuilder =
    CharacterRowsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> level,
      Value<String> classIndex,
      Value<String> data,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> version,
      Value<String> syncStatus,
      Value<int> rowid,
    });

final class $$CharacterRowsTableReferences
    extends BaseReferences<_$AppDatabase, $CharacterRowsTable, CharacterRow> {
  $$CharacterRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$InventoryItemRowsTable, List<InventoryItemRow>>
  _inventoryItemRowsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.inventoryItemRows,
        aliasName: 'character_rows__id__inventory_item_rows__character_id',
      );

  $$InventoryItemRowsTableProcessedTableManager get inventoryItemRowsRefs {
    final manager = $$InventoryItemRowsTableTableManager(
      $_db,
      $_db.inventoryItemRows,
    ).filter((f) => f.characterId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _inventoryItemRowsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CharacterRowsTableFilterComposer
    extends Composer<_$AppDatabase, $CharacterRowsTable> {
  $$CharacterRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get classIndex => $composableBuilder(
    column: $table.classIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> inventoryItemRowsRefs(
    Expression<bool> Function($$InventoryItemRowsTableFilterComposer f) f,
  ) {
    final $$InventoryItemRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inventoryItemRows,
      getReferencedColumn: (t) => t.characterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryItemRowsTableFilterComposer(
            $db: $db,
            $table: $db.inventoryItemRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CharacterRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $CharacterRowsTable> {
  $$CharacterRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get classIndex => $composableBuilder(
    column: $table.classIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CharacterRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CharacterRowsTable> {
  $$CharacterRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get classIndex => $composableBuilder(
    column: $table.classIndex,
    builder: (column) => column,
  );

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  Expression<T> inventoryItemRowsRefs<T extends Object>(
    Expression<T> Function($$InventoryItemRowsTableAnnotationComposer a) f,
  ) {
    final $$InventoryItemRowsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.inventoryItemRows,
          getReferencedColumn: (t) => t.characterId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InventoryItemRowsTableAnnotationComposer(
                $db: $db,
                $table: $db.inventoryItemRows,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CharacterRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CharacterRowsTable,
          CharacterRow,
          $$CharacterRowsTableFilterComposer,
          $$CharacterRowsTableOrderingComposer,
          $$CharacterRowsTableAnnotationComposer,
          $$CharacterRowsTableCreateCompanionBuilder,
          $$CharacterRowsTableUpdateCompanionBuilder,
          (CharacterRow, $$CharacterRowsTableReferences),
          CharacterRow,
          PrefetchHooks Function({bool inventoryItemRowsRefs})
        > {
  $$CharacterRowsTableTableManager(_$AppDatabase db, $CharacterRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharacterRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharacterRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharacterRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<String> classIndex = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CharacterRowsCompanion(
                id: id,
                name: name,
                level: level,
                classIndex: classIndex,
                data: data,
                createdAt: createdAt,
                updatedAt: updatedAt,
                version: version,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int level,
                required String classIndex,
                required String data,
                required DateTime createdAt,
                required DateTime updatedAt,
                required int version,
                required String syncStatus,
                Value<int> rowid = const Value.absent(),
              }) => CharacterRowsCompanion.insert(
                id: id,
                name: name,
                level: level,
                classIndex: classIndex,
                data: data,
                createdAt: createdAt,
                updatedAt: updatedAt,
                version: version,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CharacterRowsTable, CharacterRow>(table),
                  $$CharacterRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({inventoryItemRowsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (inventoryItemRowsRefs) db.inventoryItemRows,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (inventoryItemRowsRefs)
                    await $_getPrefetchedDataByColumns<
                      CharacterRow,
                      $CharacterRowsTable,
                      InventoryItemRow,
                      $InventoryItemRowsTable
                    >(
                      currentTable: table,
                      referencedTable: $$CharacterRowsTableReferences
                          ._inventoryItemRowsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CharacterRowsTableReferences(
                            db,
                            table,
                            p0,
                          ).inventoryItemRowsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'character_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CharacterRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CharacterRowsTable,
      CharacterRow,
      $$CharacterRowsTableFilterComposer,
      $$CharacterRowsTableOrderingComposer,
      $$CharacterRowsTableAnnotationComposer,
      $$CharacterRowsTableCreateCompanionBuilder,
      $$CharacterRowsTableUpdateCompanionBuilder,
      (CharacterRow, $$CharacterRowsTableReferences),
      CharacterRow,
      PrefetchHooks Function({bool inventoryItemRowsRefs})
    >;
typedef $$InventoryItemRowsTableCreateCompanionBuilder =
    InventoryItemRowsCompanion Function({
      required String id,
      required String characterId,
      required String data,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$InventoryItemRowsTableUpdateCompanionBuilder =
    InventoryItemRowsCompanion Function({
      Value<String> id,
      Value<String> characterId,
      Value<String> data,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$InventoryItemRowsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InventoryItemRowsTable,
          InventoryItemRow
        > {
  $$InventoryItemRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CharacterRowsTable _characterIdTable(_$AppDatabase db) => db
      .characterRows
      .createAlias('inventory_item_rows__character_id__character_rows__id');

  $$CharacterRowsTableProcessedTableManager get characterId {
    final $_column = $_itemColumn<String>('character_id')!;

    final manager = $$CharacterRowsTableTableManager(
      $_db,
      $_db.characterRows,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_characterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InventoryItemRowsTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryItemRowsTable> {
  $$InventoryItemRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CharacterRowsTableFilterComposer get characterId {
    final $$CharacterRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characterRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharacterRowsTableFilterComposer(
            $db: $db,
            $table: $db.characterRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InventoryItemRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryItemRowsTable> {
  $$InventoryItemRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CharacterRowsTableOrderingComposer get characterId {
    final $$CharacterRowsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characterRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharacterRowsTableOrderingComposer(
            $db: $db,
            $table: $db.characterRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InventoryItemRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryItemRowsTable> {
  $$InventoryItemRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CharacterRowsTableAnnotationComposer get characterId {
    final $$CharacterRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.characterId,
      referencedTable: $db.characterRows,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CharacterRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.characterRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InventoryItemRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InventoryItemRowsTable,
          InventoryItemRow,
          $$InventoryItemRowsTableFilterComposer,
          $$InventoryItemRowsTableOrderingComposer,
          $$InventoryItemRowsTableAnnotationComposer,
          $$InventoryItemRowsTableCreateCompanionBuilder,
          $$InventoryItemRowsTableUpdateCompanionBuilder,
          (InventoryItemRow, $$InventoryItemRowsTableReferences),
          InventoryItemRow,
          PrefetchHooks Function({bool characterId})
        > {
  $$InventoryItemRowsTableTableManager(
    _$AppDatabase db,
    $InventoryItemRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryItemRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryItemRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryItemRowsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> characterId = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InventoryItemRowsCompanion(
                id: id,
                characterId: characterId,
                data: data,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String characterId,
                required String data,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => InventoryItemRowsCompanion.insert(
                id: id,
                characterId: characterId,
                data: data,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InventoryItemRowsTable, InventoryItemRow>(table),
                  $$InventoryItemRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({characterId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (characterId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.characterId,
                        referencedTable: $$InventoryItemRowsTableReferences
                            ._characterIdTable(db),
                        referencedColumn: $$InventoryItemRowsTableReferences
                            ._characterIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$InventoryItemRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InventoryItemRowsTable,
      InventoryItemRow,
      $$InventoryItemRowsTableFilterComposer,
      $$InventoryItemRowsTableOrderingComposer,
      $$InventoryItemRowsTableAnnotationComposer,
      $$InventoryItemRowsTableCreateCompanionBuilder,
      $$InventoryItemRowsTableUpdateCompanionBuilder,
      (InventoryItemRow, $$InventoryItemRowsTableReferences),
      InventoryItemRow,
      PrefetchHooks Function({bool characterId})
    >;
typedef $$SrdEntryRowsTableCreateCompanionBuilder =
    SrdEntryRowsCompanion Function({
      required String category,
      required String srdIndex,
      required String name,
      required String payload,
      required String srdVersion,
      Value<int> rowid,
    });
typedef $$SrdEntryRowsTableUpdateCompanionBuilder =
    SrdEntryRowsCompanion Function({
      Value<String> category,
      Value<String> srdIndex,
      Value<String> name,
      Value<String> payload,
      Value<String> srdVersion,
      Value<int> rowid,
    });

class $$SrdEntryRowsTableFilterComposer
    extends Composer<_$AppDatabase, $SrdEntryRowsTable> {
  $$SrdEntryRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get srdIndex => $composableBuilder(
    column: $table.srdIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get srdVersion => $composableBuilder(
    column: $table.srdVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SrdEntryRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $SrdEntryRowsTable> {
  $$SrdEntryRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get srdIndex => $composableBuilder(
    column: $table.srdIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get srdVersion => $composableBuilder(
    column: $table.srdVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SrdEntryRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SrdEntryRowsTable> {
  $$SrdEntryRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get srdIndex =>
      $composableBuilder(column: $table.srdIndex, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get srdVersion => $composableBuilder(
    column: $table.srdVersion,
    builder: (column) => column,
  );
}

class $$SrdEntryRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SrdEntryRowsTable,
          SrdEntryRow,
          $$SrdEntryRowsTableFilterComposer,
          $$SrdEntryRowsTableOrderingComposer,
          $$SrdEntryRowsTableAnnotationComposer,
          $$SrdEntryRowsTableCreateCompanionBuilder,
          $$SrdEntryRowsTableUpdateCompanionBuilder,
          (
            SrdEntryRow,
            BaseReferences<_$AppDatabase, $SrdEntryRowsTable, SrdEntryRow>,
          ),
          SrdEntryRow,
          PrefetchHooks Function()
        > {
  $$SrdEntryRowsTableTableManager(_$AppDatabase db, $SrdEntryRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SrdEntryRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SrdEntryRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SrdEntryRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> category = const Value.absent(),
                Value<String> srdIndex = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String> srdVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SrdEntryRowsCompanion(
                category: category,
                srdIndex: srdIndex,
                name: name,
                payload: payload,
                srdVersion: srdVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String category,
                required String srdIndex,
                required String name,
                required String payload,
                required String srdVersion,
                Value<int> rowid = const Value.absent(),
              }) => SrdEntryRowsCompanion.insert(
                category: category,
                srdIndex: srdIndex,
                name: name,
                payload: payload,
                srdVersion: srdVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SrdEntryRowsTable, SrdEntryRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SrdEntryRowsTable,
                    SrdEntryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SrdEntryRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SrdEntryRowsTable,
      SrdEntryRow,
      $$SrdEntryRowsTableFilterComposer,
      $$SrdEntryRowsTableOrderingComposer,
      $$SrdEntryRowsTableAnnotationComposer,
      $$SrdEntryRowsTableCreateCompanionBuilder,
      $$SrdEntryRowsTableUpdateCompanionBuilder,
      (
        SrdEntryRow,
        BaseReferences<_$AppDatabase, $SrdEntryRowsTable, SrdEntryRow>,
      ),
      SrdEntryRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CharacterRowsTableTableManager get characterRows =>
      $$CharacterRowsTableTableManager(_db, _db.characterRows);
  $$InventoryItemRowsTableTableManager get inventoryItemRows =>
      $$InventoryItemRowsTableTableManager(_db, _db.inventoryItemRows);
  $$SrdEntryRowsTableTableManager get srdEntryRows =>
      $$SrdEntryRowsTableTableManager(_db, _db.srdEntryRows);
}
