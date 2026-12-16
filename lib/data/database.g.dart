// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String key;
  final String value;
  const AppSetting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppSetting copyWith({String? key, String? value}) =>
      AppSetting(key: key ?? this.key, value: value ?? this.value);
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppSetting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AthletesTable extends Athletes with TableInfo<$AthletesTable, Athlete> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AthletesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: newSyncId,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: nowMs,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _firstNameMeta = const VerificationMeta(
    'firstName',
  );
  @override
  late final GeneratedColumn<String> firstName = GeneratedColumn<String>(
    'first_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastNameMeta = const VerificationMeta(
    'lastName',
  );
  @override
  late final GeneratedColumn<String> lastName = GeneratedColumn<String>(
    'last_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
    'birth_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sportIdMeta = const VerificationMeta(
    'sportId',
  );
  @override
  late final GeneratedColumn<String> sportId = GeneratedColumn<String>(
    'sport_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('baseball'),
  );
  static const VerificationMeta _positionsMeta = const VerificationMeta(
    'positions',
  );
  @override
  late final GeneratedColumn<String> positions = GeneratedColumn<String>(
    'positions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _batsMeta = const VerificationMeta('bats');
  @override
  late final GeneratedColumn<String> bats = GeneratedColumn<String>(
    'bats',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _throwsMeta = const VerificationMeta('throws');
  @override
  late final GeneratedColumn<String> throws = GeneratedColumn<String>(
    'throws',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _teamMeta = const VerificationMeta('team');
  @override
  late final GeneratedColumn<String> team = GeneratedColumn<String>(
    'team',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _schoolMeta = const VerificationMeta('school');
  @override
  late final GeneratedColumn<String> school = GeneratedColumn<String>(
    'school',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _guardianNameMeta = const VerificationMeta(
    'guardianName',
  );
  @override
  late final GeneratedColumn<String> guardianName = GeneratedColumn<String>(
    'guardian_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _guardianPhoneMeta = const VerificationMeta(
    'guardianPhone',
  );
  @override
  late final GeneratedColumn<String> guardianPhone = GeneratedColumn<String>(
    'guardian_phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _guardianEmailMeta = const VerificationMeta(
    'guardianEmail',
  );
  @override
  late final GeneratedColumn<String> guardianEmail = GeneratedColumn<String>(
    'guardian_email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _sexMeta = const VerificationMeta('sex');
  @override
  late final GeneratedColumn<String> sex = GeneratedColumn<String>(
    'sex',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clientStatusMeta = const VerificationMeta(
    'clientStatus',
  );
  @override
  late final GeneratedColumn<String> clientStatus = GeneratedColumn<String>(
    'client_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    syncId,
    changedAt,
    deleted,
    id,
    firstName,
    lastName,
    birthDate,
    sportId,
    positions,
    bats,
    throws,
    team,
    school,
    phone,
    email,
    guardianName,
    guardianPhone,
    guardianEmail,
    notes,
    sex,
    clientStatus,
    archived,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'athletes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Athlete> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('first_name')) {
      context.handle(
        _firstNameMeta,
        firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta),
      );
    } else if (isInserting) {
      context.missing(_firstNameMeta);
    }
    if (data.containsKey('last_name')) {
      context.handle(
        _lastNameMeta,
        lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta),
      );
    } else if (isInserting) {
      context.missing(_lastNameMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    }
    if (data.containsKey('sport_id')) {
      context.handle(
        _sportIdMeta,
        sportId.isAcceptableOrUnknown(data['sport_id']!, _sportIdMeta),
      );
    }
    if (data.containsKey('positions')) {
      context.handle(
        _positionsMeta,
        positions.isAcceptableOrUnknown(data['positions']!, _positionsMeta),
      );
    }
    if (data.containsKey('bats')) {
      context.handle(
        _batsMeta,
        bats.isAcceptableOrUnknown(data['bats']!, _batsMeta),
      );
    }
    if (data.containsKey('throws')) {
      context.handle(
        _throwsMeta,
        throws.isAcceptableOrUnknown(data['throws']!, _throwsMeta),
      );
    }
    if (data.containsKey('team')) {
      context.handle(
        _teamMeta,
        team.isAcceptableOrUnknown(data['team']!, _teamMeta),
      );
    }
    if (data.containsKey('school')) {
      context.handle(
        _schoolMeta,
        school.isAcceptableOrUnknown(data['school']!, _schoolMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('guardian_name')) {
      context.handle(
        _guardianNameMeta,
        guardianName.isAcceptableOrUnknown(
          data['guardian_name']!,
          _guardianNameMeta,
        ),
      );
    }
    if (data.containsKey('guardian_phone')) {
      context.handle(
        _guardianPhoneMeta,
        guardianPhone.isAcceptableOrUnknown(
          data['guardian_phone']!,
          _guardianPhoneMeta,
        ),
      );
    }
    if (data.containsKey('guardian_email')) {
      context.handle(
        _guardianEmailMeta,
        guardianEmail.isAcceptableOrUnknown(
          data['guardian_email']!,
          _guardianEmailMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('sex')) {
      context.handle(
        _sexMeta,
        sex.isAcceptableOrUnknown(data['sex']!, _sexMeta),
      );
    }
    if (data.containsKey('client_status')) {
      context.handle(
        _clientStatusMeta,
        clientStatus.isAcceptableOrUnknown(
          data['client_status']!,
          _clientStatusMeta,
        ),
      );
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Athlete map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Athlete(
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      firstName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_name'],
      )!,
      lastName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_name'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}birth_date'],
      ),
      sportId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sport_id'],
      )!,
      positions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}positions'],
      )!,
      bats: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bats'],
      ),
      throws: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}throws'],
      ),
      team: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}team'],
      )!,
      school: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}school'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      guardianName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}guardian_name'],
      )!,
      guardianPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}guardian_phone'],
      )!,
      guardianEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}guardian_email'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      sex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sex'],
      ),
      clientStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_status'],
      ),
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AthletesTable createAlias(String alias) {
    return $AthletesTable(attachedDatabase, alias);
  }
}

class Athlete extends DataClass implements Insertable<Athlete> {
  /// Same id on every device. See [newSyncId].
  final String syncId;

  /// When this record last changed, in milliseconds. The newest change wins.
  final int changedAt;

  /// Deleted records are kept (hidden) so the delete can reach other devices.
  final bool deleted;
  final int id;
  final String firstName;
  final String lastName;
  final DateTime? birthDate;
  final String sportId;

  /// Comma-separated position codes, for example "SS,P".
  final String positions;

  /// R, L or S (switch).
  final String? bats;

  /// R or L.
  final String? throws;
  final String team;
  final String school;
  final String phone;
  final String email;
  final String guardianName;
  final String guardianPhone;
  final String guardianEmail;
  final String notes;

  /// 'M', 'F' or null (not set). Added in database version 5.
  final String? sex;

  /// Client status: lead, current, paused or former. Null means "not set":
  /// archived athletes then count as former and everyone else as current.
  /// Added in database version 6. See lib/clients/clients.dart.
  final String? clientStatus;
  final bool archived;
  final DateTime createdAt;
  const Athlete({
    required this.syncId,
    required this.changedAt,
    required this.deleted,
    required this.id,
    required this.firstName,
    required this.lastName,
    this.birthDate,
    required this.sportId,
    required this.positions,
    this.bats,
    this.throws,
    required this.team,
    required this.school,
    required this.phone,
    required this.email,
    required this.guardianName,
    required this.guardianPhone,
    required this.guardianEmail,
    required this.notes,
    this.sex,
    this.clientStatus,
    required this.archived,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_id'] = Variable<String>(syncId);
    map['changed_at'] = Variable<int>(changedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['id'] = Variable<int>(id);
    map['first_name'] = Variable<String>(firstName);
    map['last_name'] = Variable<String>(lastName);
    if (!nullToAbsent || birthDate != null) {
      map['birth_date'] = Variable<DateTime>(birthDate);
    }
    map['sport_id'] = Variable<String>(sportId);
    map['positions'] = Variable<String>(positions);
    if (!nullToAbsent || bats != null) {
      map['bats'] = Variable<String>(bats);
    }
    if (!nullToAbsent || throws != null) {
      map['throws'] = Variable<String>(throws);
    }
    map['team'] = Variable<String>(team);
    map['school'] = Variable<String>(school);
    map['phone'] = Variable<String>(phone);
    map['email'] = Variable<String>(email);
    map['guardian_name'] = Variable<String>(guardianName);
    map['guardian_phone'] = Variable<String>(guardianPhone);
    map['guardian_email'] = Variable<String>(guardianEmail);
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || sex != null) {
      map['sex'] = Variable<String>(sex);
    }
    if (!nullToAbsent || clientStatus != null) {
      map['client_status'] = Variable<String>(clientStatus);
    }
    map['archived'] = Variable<bool>(archived);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AthletesCompanion toCompanion(bool nullToAbsent) {
    return AthletesCompanion(
      syncId: Value(syncId),
      changedAt: Value(changedAt),
      deleted: Value(deleted),
      id: Value(id),
      firstName: Value(firstName),
      lastName: Value(lastName),
      birthDate: birthDate == null && nullToAbsent
          ? const Value.absent()
          : Value(birthDate),
      sportId: Value(sportId),
      positions: Value(positions),
      bats: bats == null && nullToAbsent ? const Value.absent() : Value(bats),
      throws: throws == null && nullToAbsent
          ? const Value.absent()
          : Value(throws),
      team: Value(team),
      school: Value(school),
      phone: Value(phone),
      email: Value(email),
      guardianName: Value(guardianName),
      guardianPhone: Value(guardianPhone),
      guardianEmail: Value(guardianEmail),
      notes: Value(notes),
      sex: sex == null && nullToAbsent ? const Value.absent() : Value(sex),
      clientStatus: clientStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(clientStatus),
      archived: Value(archived),
      createdAt: Value(createdAt),
    );
  }

  factory Athlete.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Athlete(
      syncId: serializer.fromJson<String>(json['syncId']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      id: serializer.fromJson<int>(json['id']),
      firstName: serializer.fromJson<String>(json['firstName']),
      lastName: serializer.fromJson<String>(json['lastName']),
      birthDate: serializer.fromJson<DateTime?>(json['birthDate']),
      sportId: serializer.fromJson<String>(json['sportId']),
      positions: serializer.fromJson<String>(json['positions']),
      bats: serializer.fromJson<String?>(json['bats']),
      throws: serializer.fromJson<String?>(json['throws']),
      team: serializer.fromJson<String>(json['team']),
      school: serializer.fromJson<String>(json['school']),
      phone: serializer.fromJson<String>(json['phone']),
      email: serializer.fromJson<String>(json['email']),
      guardianName: serializer.fromJson<String>(json['guardianName']),
      guardianPhone: serializer.fromJson<String>(json['guardianPhone']),
      guardianEmail: serializer.fromJson<String>(json['guardianEmail']),
      notes: serializer.fromJson<String>(json['notes']),
      sex: serializer.fromJson<String?>(json['sex']),
      clientStatus: serializer.fromJson<String?>(json['clientStatus']),
      archived: serializer.fromJson<bool>(json['archived']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncId': serializer.toJson<String>(syncId),
      'changedAt': serializer.toJson<int>(changedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'id': serializer.toJson<int>(id),
      'firstName': serializer.toJson<String>(firstName),
      'lastName': serializer.toJson<String>(lastName),
      'birthDate': serializer.toJson<DateTime?>(birthDate),
      'sportId': serializer.toJson<String>(sportId),
      'positions': serializer.toJson<String>(positions),
      'bats': serializer.toJson<String?>(bats),
      'throws': serializer.toJson<String?>(throws),
      'team': serializer.toJson<String>(team),
      'school': serializer.toJson<String>(school),
      'phone': serializer.toJson<String>(phone),
      'email': serializer.toJson<String>(email),
      'guardianName': serializer.toJson<String>(guardianName),
      'guardianPhone': serializer.toJson<String>(guardianPhone),
      'guardianEmail': serializer.toJson<String>(guardianEmail),
      'notes': serializer.toJson<String>(notes),
      'sex': serializer.toJson<String?>(sex),
      'clientStatus': serializer.toJson<String?>(clientStatus),
      'archived': serializer.toJson<bool>(archived),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Athlete copyWith({
    String? syncId,
    int? changedAt,
    bool? deleted,
    int? id,
    String? firstName,
    String? lastName,
    Value<DateTime?> birthDate = const Value.absent(),
    String? sportId,
    String? positions,
    Value<String?> bats = const Value.absent(),
    Value<String?> throws = const Value.absent(),
    String? team,
    String? school,
    String? phone,
    String? email,
    String? guardianName,
    String? guardianPhone,
    String? guardianEmail,
    String? notes,
    Value<String?> sex = const Value.absent(),
    Value<String?> clientStatus = const Value.absent(),
    bool? archived,
    DateTime? createdAt,
  }) => Athlete(
    syncId: syncId ?? this.syncId,
    changedAt: changedAt ?? this.changedAt,
    deleted: deleted ?? this.deleted,
    id: id ?? this.id,
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    birthDate: birthDate.present ? birthDate.value : this.birthDate,
    sportId: sportId ?? this.sportId,
    positions: positions ?? this.positions,
    bats: bats.present ? bats.value : this.bats,
    throws: throws.present ? throws.value : this.throws,
    team: team ?? this.team,
    school: school ?? this.school,
    phone: phone ?? this.phone,
    email: email ?? this.email,
    guardianName: guardianName ?? this.guardianName,
    guardianPhone: guardianPhone ?? this.guardianPhone,
    guardianEmail: guardianEmail ?? this.guardianEmail,
    notes: notes ?? this.notes,
    sex: sex.present ? sex.value : this.sex,
    clientStatus: clientStatus.present ? clientStatus.value : this.clientStatus,
    archived: archived ?? this.archived,
    createdAt: createdAt ?? this.createdAt,
  );
  Athlete copyWithCompanion(AthletesCompanion data) {
    return Athlete(
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      id: data.id.present ? data.id.value : this.id,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      sportId: data.sportId.present ? data.sportId.value : this.sportId,
      positions: data.positions.present ? data.positions.value : this.positions,
      bats: data.bats.present ? data.bats.value : this.bats,
      throws: data.throws.present ? data.throws.value : this.throws,
      team: data.team.present ? data.team.value : this.team,
      school: data.school.present ? data.school.value : this.school,
      phone: data.phone.present ? data.phone.value : this.phone,
      email: data.email.present ? data.email.value : this.email,
      guardianName: data.guardianName.present
          ? data.guardianName.value
          : this.guardianName,
      guardianPhone: data.guardianPhone.present
          ? data.guardianPhone.value
          : this.guardianPhone,
      guardianEmail: data.guardianEmail.present
          ? data.guardianEmail.value
          : this.guardianEmail,
      notes: data.notes.present ? data.notes.value : this.notes,
      sex: data.sex.present ? data.sex.value : this.sex,
      clientStatus: data.clientStatus.present
          ? data.clientStatus.value
          : this.clientStatus,
      archived: data.archived.present ? data.archived.value : this.archived,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Athlete(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('birthDate: $birthDate, ')
          ..write('sportId: $sportId, ')
          ..write('positions: $positions, ')
          ..write('bats: $bats, ')
          ..write('throws: $throws, ')
          ..write('team: $team, ')
          ..write('school: $school, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('guardianName: $guardianName, ')
          ..write('guardianPhone: $guardianPhone, ')
          ..write('guardianEmail: $guardianEmail, ')
          ..write('notes: $notes, ')
          ..write('sex: $sex, ')
          ..write('clientStatus: $clientStatus, ')
          ..write('archived: $archived, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    syncId,
    changedAt,
    deleted,
    id,
    firstName,
    lastName,
    birthDate,
    sportId,
    positions,
    bats,
    throws,
    team,
    school,
    phone,
    email,
    guardianName,
    guardianPhone,
    guardianEmail,
    notes,
    sex,
    clientStatus,
    archived,
    createdAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Athlete &&
          other.syncId == this.syncId &&
          other.changedAt == this.changedAt &&
          other.deleted == this.deleted &&
          other.id == this.id &&
          other.firstName == this.firstName &&
          other.lastName == this.lastName &&
          other.birthDate == this.birthDate &&
          other.sportId == this.sportId &&
          other.positions == this.positions &&
          other.bats == this.bats &&
          other.throws == this.throws &&
          other.team == this.team &&
          other.school == this.school &&
          other.phone == this.phone &&
          other.email == this.email &&
          other.guardianName == this.guardianName &&
          other.guardianPhone == this.guardianPhone &&
          other.guardianEmail == this.guardianEmail &&
          other.notes == this.notes &&
          other.sex == this.sex &&
          other.clientStatus == this.clientStatus &&
          other.archived == this.archived &&
          other.createdAt == this.createdAt);
}

class AthletesCompanion extends UpdateCompanion<Athlete> {
  final Value<String> syncId;
  final Value<int> changedAt;
  final Value<bool> deleted;
  final Value<int> id;
  final Value<String> firstName;
  final Value<String> lastName;
  final Value<DateTime?> birthDate;
  final Value<String> sportId;
  final Value<String> positions;
  final Value<String?> bats;
  final Value<String?> throws;
  final Value<String> team;
  final Value<String> school;
  final Value<String> phone;
  final Value<String> email;
  final Value<String> guardianName;
  final Value<String> guardianPhone;
  final Value<String> guardianEmail;
  final Value<String> notes;
  final Value<String?> sex;
  final Value<String?> clientStatus;
  final Value<bool> archived;
  final Value<DateTime> createdAt;
  const AthletesCompanion({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    this.firstName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.sportId = const Value.absent(),
    this.positions = const Value.absent(),
    this.bats = const Value.absent(),
    this.throws = const Value.absent(),
    this.team = const Value.absent(),
    this.school = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.guardianName = const Value.absent(),
    this.guardianPhone = const Value.absent(),
    this.guardianEmail = const Value.absent(),
    this.notes = const Value.absent(),
    this.sex = const Value.absent(),
    this.clientStatus = const Value.absent(),
    this.archived = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AthletesCompanion.insert({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    required String firstName,
    required String lastName,
    this.birthDate = const Value.absent(),
    this.sportId = const Value.absent(),
    this.positions = const Value.absent(),
    this.bats = const Value.absent(),
    this.throws = const Value.absent(),
    this.team = const Value.absent(),
    this.school = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.guardianName = const Value.absent(),
    this.guardianPhone = const Value.absent(),
    this.guardianEmail = const Value.absent(),
    this.notes = const Value.absent(),
    this.sex = const Value.absent(),
    this.clientStatus = const Value.absent(),
    this.archived = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : firstName = Value(firstName),
       lastName = Value(lastName);
  static Insertable<Athlete> custom({
    Expression<String>? syncId,
    Expression<int>? changedAt,
    Expression<bool>? deleted,
    Expression<int>? id,
    Expression<String>? firstName,
    Expression<String>? lastName,
    Expression<DateTime>? birthDate,
    Expression<String>? sportId,
    Expression<String>? positions,
    Expression<String>? bats,
    Expression<String>? throws,
    Expression<String>? team,
    Expression<String>? school,
    Expression<String>? phone,
    Expression<String>? email,
    Expression<String>? guardianName,
    Expression<String>? guardianPhone,
    Expression<String>? guardianEmail,
    Expression<String>? notes,
    Expression<String>? sex,
    Expression<String>? clientStatus,
    Expression<bool>? archived,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (syncId != null) 'sync_id': syncId,
      if (changedAt != null) 'changed_at': changedAt,
      if (deleted != null) 'deleted': deleted,
      if (id != null) 'id': id,
      if (firstName != null) 'first_name': firstName,
      if (lastName != null) 'last_name': lastName,
      if (birthDate != null) 'birth_date': birthDate,
      if (sportId != null) 'sport_id': sportId,
      if (positions != null) 'positions': positions,
      if (bats != null) 'bats': bats,
      if (throws != null) 'throws': throws,
      if (team != null) 'team': team,
      if (school != null) 'school': school,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (guardianName != null) 'guardian_name': guardianName,
      if (guardianPhone != null) 'guardian_phone': guardianPhone,
      if (guardianEmail != null) 'guardian_email': guardianEmail,
      if (notes != null) 'notes': notes,
      if (sex != null) 'sex': sex,
      if (clientStatus != null) 'client_status': clientStatus,
      if (archived != null) 'archived': archived,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AthletesCompanion copyWith({
    Value<String>? syncId,
    Value<int>? changedAt,
    Value<bool>? deleted,
    Value<int>? id,
    Value<String>? firstName,
    Value<String>? lastName,
    Value<DateTime?>? birthDate,
    Value<String>? sportId,
    Value<String>? positions,
    Value<String?>? bats,
    Value<String?>? throws,
    Value<String>? team,
    Value<String>? school,
    Value<String>? phone,
    Value<String>? email,
    Value<String>? guardianName,
    Value<String>? guardianPhone,
    Value<String>? guardianEmail,
    Value<String>? notes,
    Value<String?>? sex,
    Value<String?>? clientStatus,
    Value<bool>? archived,
    Value<DateTime>? createdAt,
  }) {
    return AthletesCompanion(
      syncId: syncId ?? this.syncId,
      changedAt: changedAt ?? this.changedAt,
      deleted: deleted ?? this.deleted,
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      birthDate: birthDate ?? this.birthDate,
      sportId: sportId ?? this.sportId,
      positions: positions ?? this.positions,
      bats: bats ?? this.bats,
      throws: throws ?? this.throws,
      team: team ?? this.team,
      school: school ?? this.school,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      guardianName: guardianName ?? this.guardianName,
      guardianPhone: guardianPhone ?? this.guardianPhone,
      guardianEmail: guardianEmail ?? this.guardianEmail,
      notes: notes ?? this.notes,
      sex: sex ?? this.sex,
      clientStatus: clientStatus ?? this.clientStatus,
      archived: archived ?? this.archived,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (sportId.present) {
      map['sport_id'] = Variable<String>(sportId.value);
    }
    if (positions.present) {
      map['positions'] = Variable<String>(positions.value);
    }
    if (bats.present) {
      map['bats'] = Variable<String>(bats.value);
    }
    if (throws.present) {
      map['throws'] = Variable<String>(throws.value);
    }
    if (team.present) {
      map['team'] = Variable<String>(team.value);
    }
    if (school.present) {
      map['school'] = Variable<String>(school.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (guardianName.present) {
      map['guardian_name'] = Variable<String>(guardianName.value);
    }
    if (guardianPhone.present) {
      map['guardian_phone'] = Variable<String>(guardianPhone.value);
    }
    if (guardianEmail.present) {
      map['guardian_email'] = Variable<String>(guardianEmail.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (sex.present) {
      map['sex'] = Variable<String>(sex.value);
    }
    if (clientStatus.present) {
      map['client_status'] = Variable<String>(clientStatus.value);
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AthletesCompanion(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('birthDate: $birthDate, ')
          ..write('sportId: $sportId, ')
          ..write('positions: $positions, ')
          ..write('bats: $bats, ')
          ..write('throws: $throws, ')
          ..write('team: $team, ')
          ..write('school: $school, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('guardianName: $guardianName, ')
          ..write('guardianPhone: $guardianPhone, ')
          ..write('guardianEmail: $guardianEmail, ')
          ..write('notes: $notes, ')
          ..write('sex: $sex, ')
          ..write('clientStatus: $clientStatus, ')
          ..write('archived: $archived, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $TestResultsTable extends TestResults
    with TableInfo<$TestResultsTable, TestResult> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TestResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: newSyncId,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: nowMs,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _athleteIdMeta = const VerificationMeta(
    'athleteId',
  );
  @override
  late final GeneratedColumn<int> athleteId = GeneratedColumn<int>(
    'athlete_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES athletes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _testIdMeta = const VerificationMeta('testId');
  @override
  late final GeneratedColumn<String> testId = GeneratedColumn<String>(
    'test_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _testedOnMeta = const VerificationMeta(
    'testedOn',
  );
  @override
  late final GeneratedColumn<DateTime> testedOn = GeneratedColumn<DateTime>(
    'tested_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    testId,
    value,
    testedOn,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'test_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<TestResult> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('athlete_id')) {
      context.handle(
        _athleteIdMeta,
        athleteId.isAcceptableOrUnknown(data['athlete_id']!, _athleteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_athleteIdMeta);
    }
    if (data.containsKey('test_id')) {
      context.handle(
        _testIdMeta,
        testId.isAcceptableOrUnknown(data['test_id']!, _testIdMeta),
      );
    } else if (isInserting) {
      context.missing(_testIdMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('tested_on')) {
      context.handle(
        _testedOnMeta,
        testedOn.isAcceptableOrUnknown(data['tested_on']!, _testedOnMeta),
      );
    } else if (isInserting) {
      context.missing(_testedOnMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TestResult map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TestResult(
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      athleteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}athlete_id'],
      )!,
      testId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}test_id'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      )!,
      testedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tested_on'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
    );
  }

  @override
  $TestResultsTable createAlias(String alias) {
    return $TestResultsTable(attachedDatabase, alias);
  }
}

class TestResult extends DataClass implements Insertable<TestResult> {
  /// Same id on every device. See [newSyncId].
  final String syncId;

  /// When this record last changed, in milliseconds. The newest change wins.
  final int changedAt;

  /// Deleted records are kept (hidden) so the delete can reach other devices.
  final bool deleted;
  final int id;
  final int athleteId;

  /// Id from lib/config/test_library.dart.
  final String testId;
  final double value;
  final DateTime testedOn;
  final String note;
  const TestResult({
    required this.syncId,
    required this.changedAt,
    required this.deleted,
    required this.id,
    required this.athleteId,
    required this.testId,
    required this.value,
    required this.testedOn,
    required this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_id'] = Variable<String>(syncId);
    map['changed_at'] = Variable<int>(changedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['id'] = Variable<int>(id);
    map['athlete_id'] = Variable<int>(athleteId);
    map['test_id'] = Variable<String>(testId);
    map['value'] = Variable<double>(value);
    map['tested_on'] = Variable<DateTime>(testedOn);
    map['note'] = Variable<String>(note);
    return map;
  }

  TestResultsCompanion toCompanion(bool nullToAbsent) {
    return TestResultsCompanion(
      syncId: Value(syncId),
      changedAt: Value(changedAt),
      deleted: Value(deleted),
      id: Value(id),
      athleteId: Value(athleteId),
      testId: Value(testId),
      value: Value(value),
      testedOn: Value(testedOn),
      note: Value(note),
    );
  }

  factory TestResult.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TestResult(
      syncId: serializer.fromJson<String>(json['syncId']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      id: serializer.fromJson<int>(json['id']),
      athleteId: serializer.fromJson<int>(json['athleteId']),
      testId: serializer.fromJson<String>(json['testId']),
      value: serializer.fromJson<double>(json['value']),
      testedOn: serializer.fromJson<DateTime>(json['testedOn']),
      note: serializer.fromJson<String>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncId': serializer.toJson<String>(syncId),
      'changedAt': serializer.toJson<int>(changedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'id': serializer.toJson<int>(id),
      'athleteId': serializer.toJson<int>(athleteId),
      'testId': serializer.toJson<String>(testId),
      'value': serializer.toJson<double>(value),
      'testedOn': serializer.toJson<DateTime>(testedOn),
      'note': serializer.toJson<String>(note),
    };
  }

  TestResult copyWith({
    String? syncId,
    int? changedAt,
    bool? deleted,
    int? id,
    int? athleteId,
    String? testId,
    double? value,
    DateTime? testedOn,
    String? note,
  }) => TestResult(
    syncId: syncId ?? this.syncId,
    changedAt: changedAt ?? this.changedAt,
    deleted: deleted ?? this.deleted,
    id: id ?? this.id,
    athleteId: athleteId ?? this.athleteId,
    testId: testId ?? this.testId,
    value: value ?? this.value,
    testedOn: testedOn ?? this.testedOn,
    note: note ?? this.note,
  );
  TestResult copyWithCompanion(TestResultsCompanion data) {
    return TestResult(
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      id: data.id.present ? data.id.value : this.id,
      athleteId: data.athleteId.present ? data.athleteId.value : this.athleteId,
      testId: data.testId.present ? data.testId.value : this.testId,
      value: data.value.present ? data.value.value : this.value,
      testedOn: data.testedOn.present ? data.testedOn.value : this.testedOn,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TestResult(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('testId: $testId, ')
          ..write('value: $value, ')
          ..write('testedOn: $testedOn, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    testId,
    value,
    testedOn,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TestResult &&
          other.syncId == this.syncId &&
          other.changedAt == this.changedAt &&
          other.deleted == this.deleted &&
          other.id == this.id &&
          other.athleteId == this.athleteId &&
          other.testId == this.testId &&
          other.value == this.value &&
          other.testedOn == this.testedOn &&
          other.note == this.note);
}

class TestResultsCompanion extends UpdateCompanion<TestResult> {
  final Value<String> syncId;
  final Value<int> changedAt;
  final Value<bool> deleted;
  final Value<int> id;
  final Value<int> athleteId;
  final Value<String> testId;
  final Value<double> value;
  final Value<DateTime> testedOn;
  final Value<String> note;
  const TestResultsCompanion({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    this.athleteId = const Value.absent(),
    this.testId = const Value.absent(),
    this.value = const Value.absent(),
    this.testedOn = const Value.absent(),
    this.note = const Value.absent(),
  });
  TestResultsCompanion.insert({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    required int athleteId,
    required String testId,
    required double value,
    required DateTime testedOn,
    this.note = const Value.absent(),
  }) : athleteId = Value(athleteId),
       testId = Value(testId),
       value = Value(value),
       testedOn = Value(testedOn);
  static Insertable<TestResult> custom({
    Expression<String>? syncId,
    Expression<int>? changedAt,
    Expression<bool>? deleted,
    Expression<int>? id,
    Expression<int>? athleteId,
    Expression<String>? testId,
    Expression<double>? value,
    Expression<DateTime>? testedOn,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (syncId != null) 'sync_id': syncId,
      if (changedAt != null) 'changed_at': changedAt,
      if (deleted != null) 'deleted': deleted,
      if (id != null) 'id': id,
      if (athleteId != null) 'athlete_id': athleteId,
      if (testId != null) 'test_id': testId,
      if (value != null) 'value': value,
      if (testedOn != null) 'tested_on': testedOn,
      if (note != null) 'note': note,
    });
  }

  TestResultsCompanion copyWith({
    Value<String>? syncId,
    Value<int>? changedAt,
    Value<bool>? deleted,
    Value<int>? id,
    Value<int>? athleteId,
    Value<String>? testId,
    Value<double>? value,
    Value<DateTime>? testedOn,
    Value<String>? note,
  }) {
    return TestResultsCompanion(
      syncId: syncId ?? this.syncId,
      changedAt: changedAt ?? this.changedAt,
      deleted: deleted ?? this.deleted,
      id: id ?? this.id,
      athleteId: athleteId ?? this.athleteId,
      testId: testId ?? this.testId,
      value: value ?? this.value,
      testedOn: testedOn ?? this.testedOn,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (athleteId.present) {
      map['athlete_id'] = Variable<int>(athleteId.value);
    }
    if (testId.present) {
      map['test_id'] = Variable<String>(testId.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (testedOn.present) {
      map['tested_on'] = Variable<DateTime>(testedOn.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TestResultsCompanion(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('testId: $testId, ')
          ..write('value: $value, ')
          ..write('testedOn: $testedOn, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $FmsScreensTable extends FmsScreens
    with TableInfo<$FmsScreensTable, FmsScreen> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FmsScreensTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: newSyncId,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: nowMs,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _athleteIdMeta = const VerificationMeta(
    'athleteId',
  );
  @override
  late final GeneratedColumn<int> athleteId = GeneratedColumn<int>(
    'athlete_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES athletes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _screenedOnMeta = const VerificationMeta(
    'screenedOn',
  );
  @override
  late final GeneratedColumn<DateTime> screenedOn = GeneratedColumn<DateTime>(
    'screened_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deepSquatMeta = const VerificationMeta(
    'deepSquat',
  );
  @override
  late final GeneratedColumn<int> deepSquat = GeneratedColumn<int>(
    'deep_squat',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hurdleStepLMeta = const VerificationMeta(
    'hurdleStepL',
  );
  @override
  late final GeneratedColumn<int> hurdleStepL = GeneratedColumn<int>(
    'hurdle_step_l',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hurdleStepRMeta = const VerificationMeta(
    'hurdleStepR',
  );
  @override
  late final GeneratedColumn<int> hurdleStepR = GeneratedColumn<int>(
    'hurdle_step_r',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inlineLungeLMeta = const VerificationMeta(
    'inlineLungeL',
  );
  @override
  late final GeneratedColumn<int> inlineLungeL = GeneratedColumn<int>(
    'inline_lunge_l',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inlineLungeRMeta = const VerificationMeta(
    'inlineLungeR',
  );
  @override
  late final GeneratedColumn<int> inlineLungeR = GeneratedColumn<int>(
    'inline_lunge_r',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shoulderMobilityLMeta = const VerificationMeta(
    'shoulderMobilityL',
  );
  @override
  late final GeneratedColumn<int> shoulderMobilityL = GeneratedColumn<int>(
    'shoulder_mobility_l',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shoulderMobilityRMeta = const VerificationMeta(
    'shoulderMobilityR',
  );
  @override
  late final GeneratedColumn<int> shoulderMobilityR = GeneratedColumn<int>(
    'shoulder_mobility_r',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aslrLMeta = const VerificationMeta('aslrL');
  @override
  late final GeneratedColumn<int> aslrL = GeneratedColumn<int>(
    'aslr_l',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aslrRMeta = const VerificationMeta('aslrR');
  @override
  late final GeneratedColumn<int> aslrR = GeneratedColumn<int>(
    'aslr_r',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trunkStabilityPushUpMeta =
      const VerificationMeta('trunkStabilityPushUp');
  @override
  late final GeneratedColumn<int> trunkStabilityPushUp = GeneratedColumn<int>(
    'trunk_stability_push_up',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rotaryStabilityLMeta = const VerificationMeta(
    'rotaryStabilityL',
  );
  @override
  late final GeneratedColumn<int> rotaryStabilityL = GeneratedColumn<int>(
    'rotary_stability_l',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rotaryStabilityRMeta = const VerificationMeta(
    'rotaryStabilityR',
  );
  @override
  late final GeneratedColumn<int> rotaryStabilityR = GeneratedColumn<int>(
    'rotary_stability_r',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shoulderClearingPainMeta =
      const VerificationMeta('shoulderClearingPain');
  @override
  late final GeneratedColumn<bool> shoulderClearingPain = GeneratedColumn<bool>(
    'shoulder_clearing_pain',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("shoulder_clearing_pain" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _extensionClearingPainMeta =
      const VerificationMeta('extensionClearingPain');
  @override
  late final GeneratedColumn<bool> extensionClearingPain =
      GeneratedColumn<bool>(
        'extension_clearing_pain',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("extension_clearing_pain" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _flexionClearingPainMeta =
      const VerificationMeta('flexionClearingPain');
  @override
  late final GeneratedColumn<bool> flexionClearingPain = GeneratedColumn<bool>(
    'flexion_clearing_pain',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("flexion_clearing_pain" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _tibiaHeightMeta = const VerificationMeta(
    'tibiaHeight',
  );
  @override
  late final GeneratedColumn<double> tibiaHeight = GeneratedColumn<double>(
    'tibia_height',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _handLengthMeta = const VerificationMeta(
    'handLength',
  );
  @override
  late final GeneratedColumn<double> handLength = GeneratedColumn<double>(
    'hand_length',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _shoulderClearingPainLMeta =
      const VerificationMeta('shoulderClearingPainL');
  @override
  late final GeneratedColumn<bool> shoulderClearingPainL =
      GeneratedColumn<bool>(
        'shoulder_clearing_pain_l',
        aliasedName,
        true,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("shoulder_clearing_pain_l" IN (0, 1))',
        ),
      );
  static const VerificationMeta _shoulderClearingPainRMeta =
      const VerificationMeta('shoulderClearingPainR');
  @override
  late final GeneratedColumn<bool> shoulderClearingPainR =
      GeneratedColumn<bool>(
        'shoulder_clearing_pain_r',
        aliasedName,
        true,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("shoulder_clearing_pain_r" IN (0, 1))',
        ),
      );
  static const VerificationMeta _ankleClearingPainLMeta =
      const VerificationMeta('ankleClearingPainL');
  @override
  late final GeneratedColumn<bool> ankleClearingPainL = GeneratedColumn<bool>(
    'ankle_clearing_pain_l',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ankle_clearing_pain_l" IN (0, 1))',
    ),
  );
  static const VerificationMeta _ankleClearingPainRMeta =
      const VerificationMeta('ankleClearingPainR');
  @override
  late final GeneratedColumn<bool> ankleClearingPainR = GeneratedColumn<bool>(
    'ankle_clearing_pain_r',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ankle_clearing_pain_r" IN (0, 1))',
    ),
  );
  static const VerificationMeta _ankleMobilityLMeta = const VerificationMeta(
    'ankleMobilityL',
  );
  @override
  late final GeneratedColumn<String> ankleMobilityL = GeneratedColumn<String>(
    'ankle_mobility_l',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ankleMobilityRMeta = const VerificationMeta(
    'ankleMobilityR',
  );
  @override
  late final GeneratedColumn<String> ankleMobilityR = GeneratedColumn<String>(
    'ankle_mobility_r',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _commentDeepSquatMeta = const VerificationMeta(
    'commentDeepSquat',
  );
  @override
  late final GeneratedColumn<String> commentDeepSquat = GeneratedColumn<String>(
    'comment_deep_squat',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _commentHurdleStepMeta = const VerificationMeta(
    'commentHurdleStep',
  );
  @override
  late final GeneratedColumn<String> commentHurdleStep =
      GeneratedColumn<String>(
        'comment_hurdle_step',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _commentInlineLungeMeta =
      const VerificationMeta('commentInlineLunge');
  @override
  late final GeneratedColumn<String> commentInlineLunge =
      GeneratedColumn<String>(
        'comment_inline_lunge',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _commentShoulderMobilityMeta =
      const VerificationMeta('commentShoulderMobility');
  @override
  late final GeneratedColumn<String> commentShoulderMobility =
      GeneratedColumn<String>(
        'comment_shoulder_mobility',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _commentAslrMeta = const VerificationMeta(
    'commentAslr',
  );
  @override
  late final GeneratedColumn<String> commentAslr = GeneratedColumn<String>(
    'comment_aslr',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _commentPushUpMeta = const VerificationMeta(
    'commentPushUp',
  );
  @override
  late final GeneratedColumn<String> commentPushUp = GeneratedColumn<String>(
    'comment_push_up',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _commentRotaryStabilityMeta =
      const VerificationMeta('commentRotaryStability');
  @override
  late final GeneratedColumn<String> commentRotaryStability =
      GeneratedColumn<String>(
        'comment_rotary_stability',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  @override
  List<GeneratedColumn> get $columns => [
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    screenedOn,
    deepSquat,
    hurdleStepL,
    hurdleStepR,
    inlineLungeL,
    inlineLungeR,
    shoulderMobilityL,
    shoulderMobilityR,
    aslrL,
    aslrR,
    trunkStabilityPushUp,
    rotaryStabilityL,
    rotaryStabilityR,
    shoulderClearingPain,
    extensionClearingPain,
    flexionClearingPain,
    notes,
    tibiaHeight,
    handLength,
    shoulderClearingPainL,
    shoulderClearingPainR,
    ankleClearingPainL,
    ankleClearingPainR,
    ankleMobilityL,
    ankleMobilityR,
    commentDeepSquat,
    commentHurdleStep,
    commentInlineLunge,
    commentShoulderMobility,
    commentAslr,
    commentPushUp,
    commentRotaryStability,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fms_screens';
  @override
  VerificationContext validateIntegrity(
    Insertable<FmsScreen> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('athlete_id')) {
      context.handle(
        _athleteIdMeta,
        athleteId.isAcceptableOrUnknown(data['athlete_id']!, _athleteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_athleteIdMeta);
    }
    if (data.containsKey('screened_on')) {
      context.handle(
        _screenedOnMeta,
        screenedOn.isAcceptableOrUnknown(data['screened_on']!, _screenedOnMeta),
      );
    } else if (isInserting) {
      context.missing(_screenedOnMeta);
    }
    if (data.containsKey('deep_squat')) {
      context.handle(
        _deepSquatMeta,
        deepSquat.isAcceptableOrUnknown(data['deep_squat']!, _deepSquatMeta),
      );
    } else if (isInserting) {
      context.missing(_deepSquatMeta);
    }
    if (data.containsKey('hurdle_step_l')) {
      context.handle(
        _hurdleStepLMeta,
        hurdleStepL.isAcceptableOrUnknown(
          data['hurdle_step_l']!,
          _hurdleStepLMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hurdleStepLMeta);
    }
    if (data.containsKey('hurdle_step_r')) {
      context.handle(
        _hurdleStepRMeta,
        hurdleStepR.isAcceptableOrUnknown(
          data['hurdle_step_r']!,
          _hurdleStepRMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hurdleStepRMeta);
    }
    if (data.containsKey('inline_lunge_l')) {
      context.handle(
        _inlineLungeLMeta,
        inlineLungeL.isAcceptableOrUnknown(
          data['inline_lunge_l']!,
          _inlineLungeLMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inlineLungeLMeta);
    }
    if (data.containsKey('inline_lunge_r')) {
      context.handle(
        _inlineLungeRMeta,
        inlineLungeR.isAcceptableOrUnknown(
          data['inline_lunge_r']!,
          _inlineLungeRMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inlineLungeRMeta);
    }
    if (data.containsKey('shoulder_mobility_l')) {
      context.handle(
        _shoulderMobilityLMeta,
        shoulderMobilityL.isAcceptableOrUnknown(
          data['shoulder_mobility_l']!,
          _shoulderMobilityLMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shoulderMobilityLMeta);
    }
    if (data.containsKey('shoulder_mobility_r')) {
      context.handle(
        _shoulderMobilityRMeta,
        shoulderMobilityR.isAcceptableOrUnknown(
          data['shoulder_mobility_r']!,
          _shoulderMobilityRMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shoulderMobilityRMeta);
    }
    if (data.containsKey('aslr_l')) {
      context.handle(
        _aslrLMeta,
        aslrL.isAcceptableOrUnknown(data['aslr_l']!, _aslrLMeta),
      );
    } else if (isInserting) {
      context.missing(_aslrLMeta);
    }
    if (data.containsKey('aslr_r')) {
      context.handle(
        _aslrRMeta,
        aslrR.isAcceptableOrUnknown(data['aslr_r']!, _aslrRMeta),
      );
    } else if (isInserting) {
      context.missing(_aslrRMeta);
    }
    if (data.containsKey('trunk_stability_push_up')) {
      context.handle(
        _trunkStabilityPushUpMeta,
        trunkStabilityPushUp.isAcceptableOrUnknown(
          data['trunk_stability_push_up']!,
          _trunkStabilityPushUpMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_trunkStabilityPushUpMeta);
    }
    if (data.containsKey('rotary_stability_l')) {
      context.handle(
        _rotaryStabilityLMeta,
        rotaryStabilityL.isAcceptableOrUnknown(
          data['rotary_stability_l']!,
          _rotaryStabilityLMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rotaryStabilityLMeta);
    }
    if (data.containsKey('rotary_stability_r')) {
      context.handle(
        _rotaryStabilityRMeta,
        rotaryStabilityR.isAcceptableOrUnknown(
          data['rotary_stability_r']!,
          _rotaryStabilityRMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rotaryStabilityRMeta);
    }
    if (data.containsKey('shoulder_clearing_pain')) {
      context.handle(
        _shoulderClearingPainMeta,
        shoulderClearingPain.isAcceptableOrUnknown(
          data['shoulder_clearing_pain']!,
          _shoulderClearingPainMeta,
        ),
      );
    }
    if (data.containsKey('extension_clearing_pain')) {
      context.handle(
        _extensionClearingPainMeta,
        extensionClearingPain.isAcceptableOrUnknown(
          data['extension_clearing_pain']!,
          _extensionClearingPainMeta,
        ),
      );
    }
    if (data.containsKey('flexion_clearing_pain')) {
      context.handle(
        _flexionClearingPainMeta,
        flexionClearingPain.isAcceptableOrUnknown(
          data['flexion_clearing_pain']!,
          _flexionClearingPainMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('tibia_height')) {
      context.handle(
        _tibiaHeightMeta,
        tibiaHeight.isAcceptableOrUnknown(
          data['tibia_height']!,
          _tibiaHeightMeta,
        ),
      );
    }
    if (data.containsKey('hand_length')) {
      context.handle(
        _handLengthMeta,
        handLength.isAcceptableOrUnknown(data['hand_length']!, _handLengthMeta),
      );
    }
    if (data.containsKey('shoulder_clearing_pain_l')) {
      context.handle(
        _shoulderClearingPainLMeta,
        shoulderClearingPainL.isAcceptableOrUnknown(
          data['shoulder_clearing_pain_l']!,
          _shoulderClearingPainLMeta,
        ),
      );
    }
    if (data.containsKey('shoulder_clearing_pain_r')) {
      context.handle(
        _shoulderClearingPainRMeta,
        shoulderClearingPainR.isAcceptableOrUnknown(
          data['shoulder_clearing_pain_r']!,
          _shoulderClearingPainRMeta,
        ),
      );
    }
    if (data.containsKey('ankle_clearing_pain_l')) {
      context.handle(
        _ankleClearingPainLMeta,
        ankleClearingPainL.isAcceptableOrUnknown(
          data['ankle_clearing_pain_l']!,
          _ankleClearingPainLMeta,
        ),
      );
    }
    if (data.containsKey('ankle_clearing_pain_r')) {
      context.handle(
        _ankleClearingPainRMeta,
        ankleClearingPainR.isAcceptableOrUnknown(
          data['ankle_clearing_pain_r']!,
          _ankleClearingPainRMeta,
        ),
      );
    }
    if (data.containsKey('ankle_mobility_l')) {
      context.handle(
        _ankleMobilityLMeta,
        ankleMobilityL.isAcceptableOrUnknown(
          data['ankle_mobility_l']!,
          _ankleMobilityLMeta,
        ),
      );
    }
    if (data.containsKey('ankle_mobility_r')) {
      context.handle(
        _ankleMobilityRMeta,
        ankleMobilityR.isAcceptableOrUnknown(
          data['ankle_mobility_r']!,
          _ankleMobilityRMeta,
        ),
      );
    }
    if (data.containsKey('comment_deep_squat')) {
      context.handle(
        _commentDeepSquatMeta,
        commentDeepSquat.isAcceptableOrUnknown(
          data['comment_deep_squat']!,
          _commentDeepSquatMeta,
        ),
      );
    }
    if (data.containsKey('comment_hurdle_step')) {
      context.handle(
        _commentHurdleStepMeta,
        commentHurdleStep.isAcceptableOrUnknown(
          data['comment_hurdle_step']!,
          _commentHurdleStepMeta,
        ),
      );
    }
    if (data.containsKey('comment_inline_lunge')) {
      context.handle(
        _commentInlineLungeMeta,
        commentInlineLunge.isAcceptableOrUnknown(
          data['comment_inline_lunge']!,
          _commentInlineLungeMeta,
        ),
      );
    }
    if (data.containsKey('comment_shoulder_mobility')) {
      context.handle(
        _commentShoulderMobilityMeta,
        commentShoulderMobility.isAcceptableOrUnknown(
          data['comment_shoulder_mobility']!,
          _commentShoulderMobilityMeta,
        ),
      );
    }
    if (data.containsKey('comment_aslr')) {
      context.handle(
        _commentAslrMeta,
        commentAslr.isAcceptableOrUnknown(
          data['comment_aslr']!,
          _commentAslrMeta,
        ),
      );
    }
    if (data.containsKey('comment_push_up')) {
      context.handle(
        _commentPushUpMeta,
        commentPushUp.isAcceptableOrUnknown(
          data['comment_push_up']!,
          _commentPushUpMeta,
        ),
      );
    }
    if (data.containsKey('comment_rotary_stability')) {
      context.handle(
        _commentRotaryStabilityMeta,
        commentRotaryStability.isAcceptableOrUnknown(
          data['comment_rotary_stability']!,
          _commentRotaryStabilityMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FmsScreen map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FmsScreen(
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      athleteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}athlete_id'],
      )!,
      screenedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}screened_on'],
      )!,
      deepSquat: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deep_squat'],
      )!,
      hurdleStepL: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hurdle_step_l'],
      )!,
      hurdleStepR: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hurdle_step_r'],
      )!,
      inlineLungeL: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}inline_lunge_l'],
      )!,
      inlineLungeR: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}inline_lunge_r'],
      )!,
      shoulderMobilityL: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}shoulder_mobility_l'],
      )!,
      shoulderMobilityR: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}shoulder_mobility_r'],
      )!,
      aslrL: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}aslr_l'],
      )!,
      aslrR: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}aslr_r'],
      )!,
      trunkStabilityPushUp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trunk_stability_push_up'],
      )!,
      rotaryStabilityL: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rotary_stability_l'],
      )!,
      rotaryStabilityR: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rotary_stability_r'],
      )!,
      shoulderClearingPain: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}shoulder_clearing_pain'],
      )!,
      extensionClearingPain: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}extension_clearing_pain'],
      )!,
      flexionClearingPain: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}flexion_clearing_pain'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      tibiaHeight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tibia_height'],
      ),
      handLength: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}hand_length'],
      ),
      shoulderClearingPainL: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}shoulder_clearing_pain_l'],
      ),
      shoulderClearingPainR: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}shoulder_clearing_pain_r'],
      ),
      ankleClearingPainL: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ankle_clearing_pain_l'],
      ),
      ankleClearingPainR: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ankle_clearing_pain_r'],
      ),
      ankleMobilityL: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ankle_mobility_l'],
      ),
      ankleMobilityR: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ankle_mobility_r'],
      ),
      commentDeepSquat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comment_deep_squat'],
      )!,
      commentHurdleStep: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comment_hurdle_step'],
      )!,
      commentInlineLunge: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comment_inline_lunge'],
      )!,
      commentShoulderMobility: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comment_shoulder_mobility'],
      )!,
      commentAslr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comment_aslr'],
      )!,
      commentPushUp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comment_push_up'],
      )!,
      commentRotaryStability: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comment_rotary_stability'],
      )!,
    );
  }

  @override
  $FmsScreensTable createAlias(String alias) {
    return $FmsScreensTable(attachedDatabase, alias);
  }
}

class FmsScreen extends DataClass implements Insertable<FmsScreen> {
  /// Same id on every device. See [newSyncId].
  final String syncId;

  /// When this record last changed, in milliseconds. The newest change wins.
  final int changedAt;

  /// Deleted records are kept (hidden) so the delete can reach other devices.
  final bool deleted;
  final int id;
  final int athleteId;
  final DateTime screenedOn;
  final int deepSquat;
  final int hurdleStepL;
  final int hurdleStepR;
  final int inlineLungeL;
  final int inlineLungeR;
  final int shoulderMobilityL;
  final int shoulderMobilityR;
  final int aslrL;
  final int aslrR;
  final int trunkStabilityPushUp;
  final int rotaryStabilityL;
  final int rotaryStabilityR;
  final bool shoulderClearingPain;
  final bool extensionClearingPain;
  final bool flexionClearingPain;
  final String notes;

  /// Inches, measured for the hurdle step and inline lunge set-up.
  final double? tibiaHeight;

  /// Inches, used for the shoulder mobility score.
  final double? handLength;

  /// Shoulder clearing pain per side. [shoulderClearingPain] stays true if
  /// either side was painful, so older app versions still score it right.
  final bool? shoulderClearingPainL;
  final bool? shoulderClearingPainR;
  final bool? ankleClearingPainL;
  final bool? ankleClearingPainR;

  /// 'red', 'yellow' or 'green'.
  final String? ankleMobilityL;
  final String? ankleMobilityR;

  /// Comments per test, as on the score sheet.
  final String commentDeepSquat;
  final String commentHurdleStep;
  final String commentInlineLunge;
  final String commentShoulderMobility;
  final String commentAslr;
  final String commentPushUp;
  final String commentRotaryStability;
  const FmsScreen({
    required this.syncId,
    required this.changedAt,
    required this.deleted,
    required this.id,
    required this.athleteId,
    required this.screenedOn,
    required this.deepSquat,
    required this.hurdleStepL,
    required this.hurdleStepR,
    required this.inlineLungeL,
    required this.inlineLungeR,
    required this.shoulderMobilityL,
    required this.shoulderMobilityR,
    required this.aslrL,
    required this.aslrR,
    required this.trunkStabilityPushUp,
    required this.rotaryStabilityL,
    required this.rotaryStabilityR,
    required this.shoulderClearingPain,
    required this.extensionClearingPain,
    required this.flexionClearingPain,
    required this.notes,
    this.tibiaHeight,
    this.handLength,
    this.shoulderClearingPainL,
    this.shoulderClearingPainR,
    this.ankleClearingPainL,
    this.ankleClearingPainR,
    this.ankleMobilityL,
    this.ankleMobilityR,
    required this.commentDeepSquat,
    required this.commentHurdleStep,
    required this.commentInlineLunge,
    required this.commentShoulderMobility,
    required this.commentAslr,
    required this.commentPushUp,
    required this.commentRotaryStability,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_id'] = Variable<String>(syncId);
    map['changed_at'] = Variable<int>(changedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['id'] = Variable<int>(id);
    map['athlete_id'] = Variable<int>(athleteId);
    map['screened_on'] = Variable<DateTime>(screenedOn);
    map['deep_squat'] = Variable<int>(deepSquat);
    map['hurdle_step_l'] = Variable<int>(hurdleStepL);
    map['hurdle_step_r'] = Variable<int>(hurdleStepR);
    map['inline_lunge_l'] = Variable<int>(inlineLungeL);
    map['inline_lunge_r'] = Variable<int>(inlineLungeR);
    map['shoulder_mobility_l'] = Variable<int>(shoulderMobilityL);
    map['shoulder_mobility_r'] = Variable<int>(shoulderMobilityR);
    map['aslr_l'] = Variable<int>(aslrL);
    map['aslr_r'] = Variable<int>(aslrR);
    map['trunk_stability_push_up'] = Variable<int>(trunkStabilityPushUp);
    map['rotary_stability_l'] = Variable<int>(rotaryStabilityL);
    map['rotary_stability_r'] = Variable<int>(rotaryStabilityR);
    map['shoulder_clearing_pain'] = Variable<bool>(shoulderClearingPain);
    map['extension_clearing_pain'] = Variable<bool>(extensionClearingPain);
    map['flexion_clearing_pain'] = Variable<bool>(flexionClearingPain);
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || tibiaHeight != null) {
      map['tibia_height'] = Variable<double>(tibiaHeight);
    }
    if (!nullToAbsent || handLength != null) {
      map['hand_length'] = Variable<double>(handLength);
    }
    if (!nullToAbsent || shoulderClearingPainL != null) {
      map['shoulder_clearing_pain_l'] = Variable<bool>(shoulderClearingPainL);
    }
    if (!nullToAbsent || shoulderClearingPainR != null) {
      map['shoulder_clearing_pain_r'] = Variable<bool>(shoulderClearingPainR);
    }
    if (!nullToAbsent || ankleClearingPainL != null) {
      map['ankle_clearing_pain_l'] = Variable<bool>(ankleClearingPainL);
    }
    if (!nullToAbsent || ankleClearingPainR != null) {
      map['ankle_clearing_pain_r'] = Variable<bool>(ankleClearingPainR);
    }
    if (!nullToAbsent || ankleMobilityL != null) {
      map['ankle_mobility_l'] = Variable<String>(ankleMobilityL);
    }
    if (!nullToAbsent || ankleMobilityR != null) {
      map['ankle_mobility_r'] = Variable<String>(ankleMobilityR);
    }
    map['comment_deep_squat'] = Variable<String>(commentDeepSquat);
    map['comment_hurdle_step'] = Variable<String>(commentHurdleStep);
    map['comment_inline_lunge'] = Variable<String>(commentInlineLunge);
    map['comment_shoulder_mobility'] = Variable<String>(
      commentShoulderMobility,
    );
    map['comment_aslr'] = Variable<String>(commentAslr);
    map['comment_push_up'] = Variable<String>(commentPushUp);
    map['comment_rotary_stability'] = Variable<String>(commentRotaryStability);
    return map;
  }

  FmsScreensCompanion toCompanion(bool nullToAbsent) {
    return FmsScreensCompanion(
      syncId: Value(syncId),
      changedAt: Value(changedAt),
      deleted: Value(deleted),
      id: Value(id),
      athleteId: Value(athleteId),
      screenedOn: Value(screenedOn),
      deepSquat: Value(deepSquat),
      hurdleStepL: Value(hurdleStepL),
      hurdleStepR: Value(hurdleStepR),
      inlineLungeL: Value(inlineLungeL),
      inlineLungeR: Value(inlineLungeR),
      shoulderMobilityL: Value(shoulderMobilityL),
      shoulderMobilityR: Value(shoulderMobilityR),
      aslrL: Value(aslrL),
      aslrR: Value(aslrR),
      trunkStabilityPushUp: Value(trunkStabilityPushUp),
      rotaryStabilityL: Value(rotaryStabilityL),
      rotaryStabilityR: Value(rotaryStabilityR),
      shoulderClearingPain: Value(shoulderClearingPain),
      extensionClearingPain: Value(extensionClearingPain),
      flexionClearingPain: Value(flexionClearingPain),
      notes: Value(notes),
      tibiaHeight: tibiaHeight == null && nullToAbsent
          ? const Value.absent()
          : Value(tibiaHeight),
      handLength: handLength == null && nullToAbsent
          ? const Value.absent()
          : Value(handLength),
      shoulderClearingPainL: shoulderClearingPainL == null && nullToAbsent
          ? const Value.absent()
          : Value(shoulderClearingPainL),
      shoulderClearingPainR: shoulderClearingPainR == null && nullToAbsent
          ? const Value.absent()
          : Value(shoulderClearingPainR),
      ankleClearingPainL: ankleClearingPainL == null && nullToAbsent
          ? const Value.absent()
          : Value(ankleClearingPainL),
      ankleClearingPainR: ankleClearingPainR == null && nullToAbsent
          ? const Value.absent()
          : Value(ankleClearingPainR),
      ankleMobilityL: ankleMobilityL == null && nullToAbsent
          ? const Value.absent()
          : Value(ankleMobilityL),
      ankleMobilityR: ankleMobilityR == null && nullToAbsent
          ? const Value.absent()
          : Value(ankleMobilityR),
      commentDeepSquat: Value(commentDeepSquat),
      commentHurdleStep: Value(commentHurdleStep),
      commentInlineLunge: Value(commentInlineLunge),
      commentShoulderMobility: Value(commentShoulderMobility),
      commentAslr: Value(commentAslr),
      commentPushUp: Value(commentPushUp),
      commentRotaryStability: Value(commentRotaryStability),
    );
  }

  factory FmsScreen.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FmsScreen(
      syncId: serializer.fromJson<String>(json['syncId']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      id: serializer.fromJson<int>(json['id']),
      athleteId: serializer.fromJson<int>(json['athleteId']),
      screenedOn: serializer.fromJson<DateTime>(json['screenedOn']),
      deepSquat: serializer.fromJson<int>(json['deepSquat']),
      hurdleStepL: serializer.fromJson<int>(json['hurdleStepL']),
      hurdleStepR: serializer.fromJson<int>(json['hurdleStepR']),
      inlineLungeL: serializer.fromJson<int>(json['inlineLungeL']),
      inlineLungeR: serializer.fromJson<int>(json['inlineLungeR']),
      shoulderMobilityL: serializer.fromJson<int>(json['shoulderMobilityL']),
      shoulderMobilityR: serializer.fromJson<int>(json['shoulderMobilityR']),
      aslrL: serializer.fromJson<int>(json['aslrL']),
      aslrR: serializer.fromJson<int>(json['aslrR']),
      trunkStabilityPushUp: serializer.fromJson<int>(
        json['trunkStabilityPushUp'],
      ),
      rotaryStabilityL: serializer.fromJson<int>(json['rotaryStabilityL']),
      rotaryStabilityR: serializer.fromJson<int>(json['rotaryStabilityR']),
      shoulderClearingPain: serializer.fromJson<bool>(
        json['shoulderClearingPain'],
      ),
      extensionClearingPain: serializer.fromJson<bool>(
        json['extensionClearingPain'],
      ),
      flexionClearingPain: serializer.fromJson<bool>(
        json['flexionClearingPain'],
      ),
      notes: serializer.fromJson<String>(json['notes']),
      tibiaHeight: serializer.fromJson<double?>(json['tibiaHeight']),
      handLength: serializer.fromJson<double?>(json['handLength']),
      shoulderClearingPainL: serializer.fromJson<bool?>(
        json['shoulderClearingPainL'],
      ),
      shoulderClearingPainR: serializer.fromJson<bool?>(
        json['shoulderClearingPainR'],
      ),
      ankleClearingPainL: serializer.fromJson<bool?>(
        json['ankleClearingPainL'],
      ),
      ankleClearingPainR: serializer.fromJson<bool?>(
        json['ankleClearingPainR'],
      ),
      ankleMobilityL: serializer.fromJson<String?>(json['ankleMobilityL']),
      ankleMobilityR: serializer.fromJson<String?>(json['ankleMobilityR']),
      commentDeepSquat: serializer.fromJson<String>(json['commentDeepSquat']),
      commentHurdleStep: serializer.fromJson<String>(json['commentHurdleStep']),
      commentInlineLunge: serializer.fromJson<String>(
        json['commentInlineLunge'],
      ),
      commentShoulderMobility: serializer.fromJson<String>(
        json['commentShoulderMobility'],
      ),
      commentAslr: serializer.fromJson<String>(json['commentAslr']),
      commentPushUp: serializer.fromJson<String>(json['commentPushUp']),
      commentRotaryStability: serializer.fromJson<String>(
        json['commentRotaryStability'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncId': serializer.toJson<String>(syncId),
      'changedAt': serializer.toJson<int>(changedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'id': serializer.toJson<int>(id),
      'athleteId': serializer.toJson<int>(athleteId),
      'screenedOn': serializer.toJson<DateTime>(screenedOn),
      'deepSquat': serializer.toJson<int>(deepSquat),
      'hurdleStepL': serializer.toJson<int>(hurdleStepL),
      'hurdleStepR': serializer.toJson<int>(hurdleStepR),
      'inlineLungeL': serializer.toJson<int>(inlineLungeL),
      'inlineLungeR': serializer.toJson<int>(inlineLungeR),
      'shoulderMobilityL': serializer.toJson<int>(shoulderMobilityL),
      'shoulderMobilityR': serializer.toJson<int>(shoulderMobilityR),
      'aslrL': serializer.toJson<int>(aslrL),
      'aslrR': serializer.toJson<int>(aslrR),
      'trunkStabilityPushUp': serializer.toJson<int>(trunkStabilityPushUp),
      'rotaryStabilityL': serializer.toJson<int>(rotaryStabilityL),
      'rotaryStabilityR': serializer.toJson<int>(rotaryStabilityR),
      'shoulderClearingPain': serializer.toJson<bool>(shoulderClearingPain),
      'extensionClearingPain': serializer.toJson<bool>(extensionClearingPain),
      'flexionClearingPain': serializer.toJson<bool>(flexionClearingPain),
      'notes': serializer.toJson<String>(notes),
      'tibiaHeight': serializer.toJson<double?>(tibiaHeight),
      'handLength': serializer.toJson<double?>(handLength),
      'shoulderClearingPainL': serializer.toJson<bool?>(shoulderClearingPainL),
      'shoulderClearingPainR': serializer.toJson<bool?>(shoulderClearingPainR),
      'ankleClearingPainL': serializer.toJson<bool?>(ankleClearingPainL),
      'ankleClearingPainR': serializer.toJson<bool?>(ankleClearingPainR),
      'ankleMobilityL': serializer.toJson<String?>(ankleMobilityL),
      'ankleMobilityR': serializer.toJson<String?>(ankleMobilityR),
      'commentDeepSquat': serializer.toJson<String>(commentDeepSquat),
      'commentHurdleStep': serializer.toJson<String>(commentHurdleStep),
      'commentInlineLunge': serializer.toJson<String>(commentInlineLunge),
      'commentShoulderMobility': serializer.toJson<String>(
        commentShoulderMobility,
      ),
      'commentAslr': serializer.toJson<String>(commentAslr),
      'commentPushUp': serializer.toJson<String>(commentPushUp),
      'commentRotaryStability': serializer.toJson<String>(
        commentRotaryStability,
      ),
    };
  }

  FmsScreen copyWith({
    String? syncId,
    int? changedAt,
    bool? deleted,
    int? id,
    int? athleteId,
    DateTime? screenedOn,
    int? deepSquat,
    int? hurdleStepL,
    int? hurdleStepR,
    int? inlineLungeL,
    int? inlineLungeR,
    int? shoulderMobilityL,
    int? shoulderMobilityR,
    int? aslrL,
    int? aslrR,
    int? trunkStabilityPushUp,
    int? rotaryStabilityL,
    int? rotaryStabilityR,
    bool? shoulderClearingPain,
    bool? extensionClearingPain,
    bool? flexionClearingPain,
    String? notes,
    Value<double?> tibiaHeight = const Value.absent(),
    Value<double?> handLength = const Value.absent(),
    Value<bool?> shoulderClearingPainL = const Value.absent(),
    Value<bool?> shoulderClearingPainR = const Value.absent(),
    Value<bool?> ankleClearingPainL = const Value.absent(),
    Value<bool?> ankleClearingPainR = const Value.absent(),
    Value<String?> ankleMobilityL = const Value.absent(),
    Value<String?> ankleMobilityR = const Value.absent(),
    String? commentDeepSquat,
    String? commentHurdleStep,
    String? commentInlineLunge,
    String? commentShoulderMobility,
    String? commentAslr,
    String? commentPushUp,
    String? commentRotaryStability,
  }) => FmsScreen(
    syncId: syncId ?? this.syncId,
    changedAt: changedAt ?? this.changedAt,
    deleted: deleted ?? this.deleted,
    id: id ?? this.id,
    athleteId: athleteId ?? this.athleteId,
    screenedOn: screenedOn ?? this.screenedOn,
    deepSquat: deepSquat ?? this.deepSquat,
    hurdleStepL: hurdleStepL ?? this.hurdleStepL,
    hurdleStepR: hurdleStepR ?? this.hurdleStepR,
    inlineLungeL: inlineLungeL ?? this.inlineLungeL,
    inlineLungeR: inlineLungeR ?? this.inlineLungeR,
    shoulderMobilityL: shoulderMobilityL ?? this.shoulderMobilityL,
    shoulderMobilityR: shoulderMobilityR ?? this.shoulderMobilityR,
    aslrL: aslrL ?? this.aslrL,
    aslrR: aslrR ?? this.aslrR,
    trunkStabilityPushUp: trunkStabilityPushUp ?? this.trunkStabilityPushUp,
    rotaryStabilityL: rotaryStabilityL ?? this.rotaryStabilityL,
    rotaryStabilityR: rotaryStabilityR ?? this.rotaryStabilityR,
    shoulderClearingPain: shoulderClearingPain ?? this.shoulderClearingPain,
    extensionClearingPain: extensionClearingPain ?? this.extensionClearingPain,
    flexionClearingPain: flexionClearingPain ?? this.flexionClearingPain,
    notes: notes ?? this.notes,
    tibiaHeight: tibiaHeight.present ? tibiaHeight.value : this.tibiaHeight,
    handLength: handLength.present ? handLength.value : this.handLength,
    shoulderClearingPainL: shoulderClearingPainL.present
        ? shoulderClearingPainL.value
        : this.shoulderClearingPainL,
    shoulderClearingPainR: shoulderClearingPainR.present
        ? shoulderClearingPainR.value
        : this.shoulderClearingPainR,
    ankleClearingPainL: ankleClearingPainL.present
        ? ankleClearingPainL.value
        : this.ankleClearingPainL,
    ankleClearingPainR: ankleClearingPainR.present
        ? ankleClearingPainR.value
        : this.ankleClearingPainR,
    ankleMobilityL: ankleMobilityL.present
        ? ankleMobilityL.value
        : this.ankleMobilityL,
    ankleMobilityR: ankleMobilityR.present
        ? ankleMobilityR.value
        : this.ankleMobilityR,
    commentDeepSquat: commentDeepSquat ?? this.commentDeepSquat,
    commentHurdleStep: commentHurdleStep ?? this.commentHurdleStep,
    commentInlineLunge: commentInlineLunge ?? this.commentInlineLunge,
    commentShoulderMobility:
        commentShoulderMobility ?? this.commentShoulderMobility,
    commentAslr: commentAslr ?? this.commentAslr,
    commentPushUp: commentPushUp ?? this.commentPushUp,
    commentRotaryStability:
        commentRotaryStability ?? this.commentRotaryStability,
  );
  FmsScreen copyWithCompanion(FmsScreensCompanion data) {
    return FmsScreen(
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      id: data.id.present ? data.id.value : this.id,
      athleteId: data.athleteId.present ? data.athleteId.value : this.athleteId,
      screenedOn: data.screenedOn.present
          ? data.screenedOn.value
          : this.screenedOn,
      deepSquat: data.deepSquat.present ? data.deepSquat.value : this.deepSquat,
      hurdleStepL: data.hurdleStepL.present
          ? data.hurdleStepL.value
          : this.hurdleStepL,
      hurdleStepR: data.hurdleStepR.present
          ? data.hurdleStepR.value
          : this.hurdleStepR,
      inlineLungeL: data.inlineLungeL.present
          ? data.inlineLungeL.value
          : this.inlineLungeL,
      inlineLungeR: data.inlineLungeR.present
          ? data.inlineLungeR.value
          : this.inlineLungeR,
      shoulderMobilityL: data.shoulderMobilityL.present
          ? data.shoulderMobilityL.value
          : this.shoulderMobilityL,
      shoulderMobilityR: data.shoulderMobilityR.present
          ? data.shoulderMobilityR.value
          : this.shoulderMobilityR,
      aslrL: data.aslrL.present ? data.aslrL.value : this.aslrL,
      aslrR: data.aslrR.present ? data.aslrR.value : this.aslrR,
      trunkStabilityPushUp: data.trunkStabilityPushUp.present
          ? data.trunkStabilityPushUp.value
          : this.trunkStabilityPushUp,
      rotaryStabilityL: data.rotaryStabilityL.present
          ? data.rotaryStabilityL.value
          : this.rotaryStabilityL,
      rotaryStabilityR: data.rotaryStabilityR.present
          ? data.rotaryStabilityR.value
          : this.rotaryStabilityR,
      shoulderClearingPain: data.shoulderClearingPain.present
          ? data.shoulderClearingPain.value
          : this.shoulderClearingPain,
      extensionClearingPain: data.extensionClearingPain.present
          ? data.extensionClearingPain.value
          : this.extensionClearingPain,
      flexionClearingPain: data.flexionClearingPain.present
          ? data.flexionClearingPain.value
          : this.flexionClearingPain,
      notes: data.notes.present ? data.notes.value : this.notes,
      tibiaHeight: data.tibiaHeight.present
          ? data.tibiaHeight.value
          : this.tibiaHeight,
      handLength: data.handLength.present
          ? data.handLength.value
          : this.handLength,
      shoulderClearingPainL: data.shoulderClearingPainL.present
          ? data.shoulderClearingPainL.value
          : this.shoulderClearingPainL,
      shoulderClearingPainR: data.shoulderClearingPainR.present
          ? data.shoulderClearingPainR.value
          : this.shoulderClearingPainR,
      ankleClearingPainL: data.ankleClearingPainL.present
          ? data.ankleClearingPainL.value
          : this.ankleClearingPainL,
      ankleClearingPainR: data.ankleClearingPainR.present
          ? data.ankleClearingPainR.value
          : this.ankleClearingPainR,
      ankleMobilityL: data.ankleMobilityL.present
          ? data.ankleMobilityL.value
          : this.ankleMobilityL,
      ankleMobilityR: data.ankleMobilityR.present
          ? data.ankleMobilityR.value
          : this.ankleMobilityR,
      commentDeepSquat: data.commentDeepSquat.present
          ? data.commentDeepSquat.value
          : this.commentDeepSquat,
      commentHurdleStep: data.commentHurdleStep.present
          ? data.commentHurdleStep.value
          : this.commentHurdleStep,
      commentInlineLunge: data.commentInlineLunge.present
          ? data.commentInlineLunge.value
          : this.commentInlineLunge,
      commentShoulderMobility: data.commentShoulderMobility.present
          ? data.commentShoulderMobility.value
          : this.commentShoulderMobility,
      commentAslr: data.commentAslr.present
          ? data.commentAslr.value
          : this.commentAslr,
      commentPushUp: data.commentPushUp.present
          ? data.commentPushUp.value
          : this.commentPushUp,
      commentRotaryStability: data.commentRotaryStability.present
          ? data.commentRotaryStability.value
          : this.commentRotaryStability,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FmsScreen(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('screenedOn: $screenedOn, ')
          ..write('deepSquat: $deepSquat, ')
          ..write('hurdleStepL: $hurdleStepL, ')
          ..write('hurdleStepR: $hurdleStepR, ')
          ..write('inlineLungeL: $inlineLungeL, ')
          ..write('inlineLungeR: $inlineLungeR, ')
          ..write('shoulderMobilityL: $shoulderMobilityL, ')
          ..write('shoulderMobilityR: $shoulderMobilityR, ')
          ..write('aslrL: $aslrL, ')
          ..write('aslrR: $aslrR, ')
          ..write('trunkStabilityPushUp: $trunkStabilityPushUp, ')
          ..write('rotaryStabilityL: $rotaryStabilityL, ')
          ..write('rotaryStabilityR: $rotaryStabilityR, ')
          ..write('shoulderClearingPain: $shoulderClearingPain, ')
          ..write('extensionClearingPain: $extensionClearingPain, ')
          ..write('flexionClearingPain: $flexionClearingPain, ')
          ..write('notes: $notes, ')
          ..write('tibiaHeight: $tibiaHeight, ')
          ..write('handLength: $handLength, ')
          ..write('shoulderClearingPainL: $shoulderClearingPainL, ')
          ..write('shoulderClearingPainR: $shoulderClearingPainR, ')
          ..write('ankleClearingPainL: $ankleClearingPainL, ')
          ..write('ankleClearingPainR: $ankleClearingPainR, ')
          ..write('ankleMobilityL: $ankleMobilityL, ')
          ..write('ankleMobilityR: $ankleMobilityR, ')
          ..write('commentDeepSquat: $commentDeepSquat, ')
          ..write('commentHurdleStep: $commentHurdleStep, ')
          ..write('commentInlineLunge: $commentInlineLunge, ')
          ..write('commentShoulderMobility: $commentShoulderMobility, ')
          ..write('commentAslr: $commentAslr, ')
          ..write('commentPushUp: $commentPushUp, ')
          ..write('commentRotaryStability: $commentRotaryStability')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    screenedOn,
    deepSquat,
    hurdleStepL,
    hurdleStepR,
    inlineLungeL,
    inlineLungeR,
    shoulderMobilityL,
    shoulderMobilityR,
    aslrL,
    aslrR,
    trunkStabilityPushUp,
    rotaryStabilityL,
    rotaryStabilityR,
    shoulderClearingPain,
    extensionClearingPain,
    flexionClearingPain,
    notes,
    tibiaHeight,
    handLength,
    shoulderClearingPainL,
    shoulderClearingPainR,
    ankleClearingPainL,
    ankleClearingPainR,
    ankleMobilityL,
    ankleMobilityR,
    commentDeepSquat,
    commentHurdleStep,
    commentInlineLunge,
    commentShoulderMobility,
    commentAslr,
    commentPushUp,
    commentRotaryStability,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FmsScreen &&
          other.syncId == this.syncId &&
          other.changedAt == this.changedAt &&
          other.deleted == this.deleted &&
          other.id == this.id &&
          other.athleteId == this.athleteId &&
          other.screenedOn == this.screenedOn &&
          other.deepSquat == this.deepSquat &&
          other.hurdleStepL == this.hurdleStepL &&
          other.hurdleStepR == this.hurdleStepR &&
          other.inlineLungeL == this.inlineLungeL &&
          other.inlineLungeR == this.inlineLungeR &&
          other.shoulderMobilityL == this.shoulderMobilityL &&
          other.shoulderMobilityR == this.shoulderMobilityR &&
          other.aslrL == this.aslrL &&
          other.aslrR == this.aslrR &&
          other.trunkStabilityPushUp == this.trunkStabilityPushUp &&
          other.rotaryStabilityL == this.rotaryStabilityL &&
          other.rotaryStabilityR == this.rotaryStabilityR &&
          other.shoulderClearingPain == this.shoulderClearingPain &&
          other.extensionClearingPain == this.extensionClearingPain &&
          other.flexionClearingPain == this.flexionClearingPain &&
          other.notes == this.notes &&
          other.tibiaHeight == this.tibiaHeight &&
          other.handLength == this.handLength &&
          other.shoulderClearingPainL == this.shoulderClearingPainL &&
          other.shoulderClearingPainR == this.shoulderClearingPainR &&
          other.ankleClearingPainL == this.ankleClearingPainL &&
          other.ankleClearingPainR == this.ankleClearingPainR &&
          other.ankleMobilityL == this.ankleMobilityL &&
          other.ankleMobilityR == this.ankleMobilityR &&
          other.commentDeepSquat == this.commentDeepSquat &&
          other.commentHurdleStep == this.commentHurdleStep &&
          other.commentInlineLunge == this.commentInlineLunge &&
          other.commentShoulderMobility == this.commentShoulderMobility &&
          other.commentAslr == this.commentAslr &&
          other.commentPushUp == this.commentPushUp &&
          other.commentRotaryStability == this.commentRotaryStability);
}

class FmsScreensCompanion extends UpdateCompanion<FmsScreen> {
  final Value<String> syncId;
  final Value<int> changedAt;
  final Value<bool> deleted;
  final Value<int> id;
  final Value<int> athleteId;
  final Value<DateTime> screenedOn;
  final Value<int> deepSquat;
  final Value<int> hurdleStepL;
  final Value<int> hurdleStepR;
  final Value<int> inlineLungeL;
  final Value<int> inlineLungeR;
  final Value<int> shoulderMobilityL;
  final Value<int> shoulderMobilityR;
  final Value<int> aslrL;
  final Value<int> aslrR;
  final Value<int> trunkStabilityPushUp;
  final Value<int> rotaryStabilityL;
  final Value<int> rotaryStabilityR;
  final Value<bool> shoulderClearingPain;
  final Value<bool> extensionClearingPain;
  final Value<bool> flexionClearingPain;
  final Value<String> notes;
  final Value<double?> tibiaHeight;
  final Value<double?> handLength;
  final Value<bool?> shoulderClearingPainL;
  final Value<bool?> shoulderClearingPainR;
  final Value<bool?> ankleClearingPainL;
  final Value<bool?> ankleClearingPainR;
  final Value<String?> ankleMobilityL;
  final Value<String?> ankleMobilityR;
  final Value<String> commentDeepSquat;
  final Value<String> commentHurdleStep;
  final Value<String> commentInlineLunge;
  final Value<String> commentShoulderMobility;
  final Value<String> commentAslr;
  final Value<String> commentPushUp;
  final Value<String> commentRotaryStability;
  const FmsScreensCompanion({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    this.athleteId = const Value.absent(),
    this.screenedOn = const Value.absent(),
    this.deepSquat = const Value.absent(),
    this.hurdleStepL = const Value.absent(),
    this.hurdleStepR = const Value.absent(),
    this.inlineLungeL = const Value.absent(),
    this.inlineLungeR = const Value.absent(),
    this.shoulderMobilityL = const Value.absent(),
    this.shoulderMobilityR = const Value.absent(),
    this.aslrL = const Value.absent(),
    this.aslrR = const Value.absent(),
    this.trunkStabilityPushUp = const Value.absent(),
    this.rotaryStabilityL = const Value.absent(),
    this.rotaryStabilityR = const Value.absent(),
    this.shoulderClearingPain = const Value.absent(),
    this.extensionClearingPain = const Value.absent(),
    this.flexionClearingPain = const Value.absent(),
    this.notes = const Value.absent(),
    this.tibiaHeight = const Value.absent(),
    this.handLength = const Value.absent(),
    this.shoulderClearingPainL = const Value.absent(),
    this.shoulderClearingPainR = const Value.absent(),
    this.ankleClearingPainL = const Value.absent(),
    this.ankleClearingPainR = const Value.absent(),
    this.ankleMobilityL = const Value.absent(),
    this.ankleMobilityR = const Value.absent(),
    this.commentDeepSquat = const Value.absent(),
    this.commentHurdleStep = const Value.absent(),
    this.commentInlineLunge = const Value.absent(),
    this.commentShoulderMobility = const Value.absent(),
    this.commentAslr = const Value.absent(),
    this.commentPushUp = const Value.absent(),
    this.commentRotaryStability = const Value.absent(),
  });
  FmsScreensCompanion.insert({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    required int athleteId,
    required DateTime screenedOn,
    required int deepSquat,
    required int hurdleStepL,
    required int hurdleStepR,
    required int inlineLungeL,
    required int inlineLungeR,
    required int shoulderMobilityL,
    required int shoulderMobilityR,
    required int aslrL,
    required int aslrR,
    required int trunkStabilityPushUp,
    required int rotaryStabilityL,
    required int rotaryStabilityR,
    this.shoulderClearingPain = const Value.absent(),
    this.extensionClearingPain = const Value.absent(),
    this.flexionClearingPain = const Value.absent(),
    this.notes = const Value.absent(),
    this.tibiaHeight = const Value.absent(),
    this.handLength = const Value.absent(),
    this.shoulderClearingPainL = const Value.absent(),
    this.shoulderClearingPainR = const Value.absent(),
    this.ankleClearingPainL = const Value.absent(),
    this.ankleClearingPainR = const Value.absent(),
    this.ankleMobilityL = const Value.absent(),
    this.ankleMobilityR = const Value.absent(),
    this.commentDeepSquat = const Value.absent(),
    this.commentHurdleStep = const Value.absent(),
    this.commentInlineLunge = const Value.absent(),
    this.commentShoulderMobility = const Value.absent(),
    this.commentAslr = const Value.absent(),
    this.commentPushUp = const Value.absent(),
    this.commentRotaryStability = const Value.absent(),
  }) : athleteId = Value(athleteId),
       screenedOn = Value(screenedOn),
       deepSquat = Value(deepSquat),
       hurdleStepL = Value(hurdleStepL),
       hurdleStepR = Value(hurdleStepR),
       inlineLungeL = Value(inlineLungeL),
       inlineLungeR = Value(inlineLungeR),
       shoulderMobilityL = Value(shoulderMobilityL),
       shoulderMobilityR = Value(shoulderMobilityR),
       aslrL = Value(aslrL),
       aslrR = Value(aslrR),
       trunkStabilityPushUp = Value(trunkStabilityPushUp),
       rotaryStabilityL = Value(rotaryStabilityL),
       rotaryStabilityR = Value(rotaryStabilityR);
  static Insertable<FmsScreen> custom({
    Expression<String>? syncId,
    Expression<int>? changedAt,
    Expression<bool>? deleted,
    Expression<int>? id,
    Expression<int>? athleteId,
    Expression<DateTime>? screenedOn,
    Expression<int>? deepSquat,
    Expression<int>? hurdleStepL,
    Expression<int>? hurdleStepR,
    Expression<int>? inlineLungeL,
    Expression<int>? inlineLungeR,
    Expression<int>? shoulderMobilityL,
    Expression<int>? shoulderMobilityR,
    Expression<int>? aslrL,
    Expression<int>? aslrR,
    Expression<int>? trunkStabilityPushUp,
    Expression<int>? rotaryStabilityL,
    Expression<int>? rotaryStabilityR,
    Expression<bool>? shoulderClearingPain,
    Expression<bool>? extensionClearingPain,
    Expression<bool>? flexionClearingPain,
    Expression<String>? notes,
    Expression<double>? tibiaHeight,
    Expression<double>? handLength,
    Expression<bool>? shoulderClearingPainL,
    Expression<bool>? shoulderClearingPainR,
    Expression<bool>? ankleClearingPainL,
    Expression<bool>? ankleClearingPainR,
    Expression<String>? ankleMobilityL,
    Expression<String>? ankleMobilityR,
    Expression<String>? commentDeepSquat,
    Expression<String>? commentHurdleStep,
    Expression<String>? commentInlineLunge,
    Expression<String>? commentShoulderMobility,
    Expression<String>? commentAslr,
    Expression<String>? commentPushUp,
    Expression<String>? commentRotaryStability,
  }) {
    return RawValuesInsertable({
      if (syncId != null) 'sync_id': syncId,
      if (changedAt != null) 'changed_at': changedAt,
      if (deleted != null) 'deleted': deleted,
      if (id != null) 'id': id,
      if (athleteId != null) 'athlete_id': athleteId,
      if (screenedOn != null) 'screened_on': screenedOn,
      if (deepSquat != null) 'deep_squat': deepSquat,
      if (hurdleStepL != null) 'hurdle_step_l': hurdleStepL,
      if (hurdleStepR != null) 'hurdle_step_r': hurdleStepR,
      if (inlineLungeL != null) 'inline_lunge_l': inlineLungeL,
      if (inlineLungeR != null) 'inline_lunge_r': inlineLungeR,
      if (shoulderMobilityL != null) 'shoulder_mobility_l': shoulderMobilityL,
      if (shoulderMobilityR != null) 'shoulder_mobility_r': shoulderMobilityR,
      if (aslrL != null) 'aslr_l': aslrL,
      if (aslrR != null) 'aslr_r': aslrR,
      if (trunkStabilityPushUp != null)
        'trunk_stability_push_up': trunkStabilityPushUp,
      if (rotaryStabilityL != null) 'rotary_stability_l': rotaryStabilityL,
      if (rotaryStabilityR != null) 'rotary_stability_r': rotaryStabilityR,
      if (shoulderClearingPain != null)
        'shoulder_clearing_pain': shoulderClearingPain,
      if (extensionClearingPain != null)
        'extension_clearing_pain': extensionClearingPain,
      if (flexionClearingPain != null)
        'flexion_clearing_pain': flexionClearingPain,
      if (notes != null) 'notes': notes,
      if (tibiaHeight != null) 'tibia_height': tibiaHeight,
      if (handLength != null) 'hand_length': handLength,
      if (shoulderClearingPainL != null)
        'shoulder_clearing_pain_l': shoulderClearingPainL,
      if (shoulderClearingPainR != null)
        'shoulder_clearing_pain_r': shoulderClearingPainR,
      if (ankleClearingPainL != null)
        'ankle_clearing_pain_l': ankleClearingPainL,
      if (ankleClearingPainR != null)
        'ankle_clearing_pain_r': ankleClearingPainR,
      if (ankleMobilityL != null) 'ankle_mobility_l': ankleMobilityL,
      if (ankleMobilityR != null) 'ankle_mobility_r': ankleMobilityR,
      if (commentDeepSquat != null) 'comment_deep_squat': commentDeepSquat,
      if (commentHurdleStep != null) 'comment_hurdle_step': commentHurdleStep,
      if (commentInlineLunge != null)
        'comment_inline_lunge': commentInlineLunge,
      if (commentShoulderMobility != null)
        'comment_shoulder_mobility': commentShoulderMobility,
      if (commentAslr != null) 'comment_aslr': commentAslr,
      if (commentPushUp != null) 'comment_push_up': commentPushUp,
      if (commentRotaryStability != null)
        'comment_rotary_stability': commentRotaryStability,
    });
  }

  FmsScreensCompanion copyWith({
    Value<String>? syncId,
    Value<int>? changedAt,
    Value<bool>? deleted,
    Value<int>? id,
    Value<int>? athleteId,
    Value<DateTime>? screenedOn,
    Value<int>? deepSquat,
    Value<int>? hurdleStepL,
    Value<int>? hurdleStepR,
    Value<int>? inlineLungeL,
    Value<int>? inlineLungeR,
    Value<int>? shoulderMobilityL,
    Value<int>? shoulderMobilityR,
    Value<int>? aslrL,
    Value<int>? aslrR,
    Value<int>? trunkStabilityPushUp,
    Value<int>? rotaryStabilityL,
    Value<int>? rotaryStabilityR,
    Value<bool>? shoulderClearingPain,
    Value<bool>? extensionClearingPain,
    Value<bool>? flexionClearingPain,
    Value<String>? notes,
    Value<double?>? tibiaHeight,
    Value<double?>? handLength,
    Value<bool?>? shoulderClearingPainL,
    Value<bool?>? shoulderClearingPainR,
    Value<bool?>? ankleClearingPainL,
    Value<bool?>? ankleClearingPainR,
    Value<String?>? ankleMobilityL,
    Value<String?>? ankleMobilityR,
    Value<String>? commentDeepSquat,
    Value<String>? commentHurdleStep,
    Value<String>? commentInlineLunge,
    Value<String>? commentShoulderMobility,
    Value<String>? commentAslr,
    Value<String>? commentPushUp,
    Value<String>? commentRotaryStability,
  }) {
    return FmsScreensCompanion(
      syncId: syncId ?? this.syncId,
      changedAt: changedAt ?? this.changedAt,
      deleted: deleted ?? this.deleted,
      id: id ?? this.id,
      athleteId: athleteId ?? this.athleteId,
      screenedOn: screenedOn ?? this.screenedOn,
      deepSquat: deepSquat ?? this.deepSquat,
      hurdleStepL: hurdleStepL ?? this.hurdleStepL,
      hurdleStepR: hurdleStepR ?? this.hurdleStepR,
      inlineLungeL: inlineLungeL ?? this.inlineLungeL,
      inlineLungeR: inlineLungeR ?? this.inlineLungeR,
      shoulderMobilityL: shoulderMobilityL ?? this.shoulderMobilityL,
      shoulderMobilityR: shoulderMobilityR ?? this.shoulderMobilityR,
      aslrL: aslrL ?? this.aslrL,
      aslrR: aslrR ?? this.aslrR,
      trunkStabilityPushUp: trunkStabilityPushUp ?? this.trunkStabilityPushUp,
      rotaryStabilityL: rotaryStabilityL ?? this.rotaryStabilityL,
      rotaryStabilityR: rotaryStabilityR ?? this.rotaryStabilityR,
      shoulderClearingPain: shoulderClearingPain ?? this.shoulderClearingPain,
      extensionClearingPain:
          extensionClearingPain ?? this.extensionClearingPain,
      flexionClearingPain: flexionClearingPain ?? this.flexionClearingPain,
      notes: notes ?? this.notes,
      tibiaHeight: tibiaHeight ?? this.tibiaHeight,
      handLength: handLength ?? this.handLength,
      shoulderClearingPainL:
          shoulderClearingPainL ?? this.shoulderClearingPainL,
      shoulderClearingPainR:
          shoulderClearingPainR ?? this.shoulderClearingPainR,
      ankleClearingPainL: ankleClearingPainL ?? this.ankleClearingPainL,
      ankleClearingPainR: ankleClearingPainR ?? this.ankleClearingPainR,
      ankleMobilityL: ankleMobilityL ?? this.ankleMobilityL,
      ankleMobilityR: ankleMobilityR ?? this.ankleMobilityR,
      commentDeepSquat: commentDeepSquat ?? this.commentDeepSquat,
      commentHurdleStep: commentHurdleStep ?? this.commentHurdleStep,
      commentInlineLunge: commentInlineLunge ?? this.commentInlineLunge,
      commentShoulderMobility:
          commentShoulderMobility ?? this.commentShoulderMobility,
      commentAslr: commentAslr ?? this.commentAslr,
      commentPushUp: commentPushUp ?? this.commentPushUp,
      commentRotaryStability:
          commentRotaryStability ?? this.commentRotaryStability,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (athleteId.present) {
      map['athlete_id'] = Variable<int>(athleteId.value);
    }
    if (screenedOn.present) {
      map['screened_on'] = Variable<DateTime>(screenedOn.value);
    }
    if (deepSquat.present) {
      map['deep_squat'] = Variable<int>(deepSquat.value);
    }
    if (hurdleStepL.present) {
      map['hurdle_step_l'] = Variable<int>(hurdleStepL.value);
    }
    if (hurdleStepR.present) {
      map['hurdle_step_r'] = Variable<int>(hurdleStepR.value);
    }
    if (inlineLungeL.present) {
      map['inline_lunge_l'] = Variable<int>(inlineLungeL.value);
    }
    if (inlineLungeR.present) {
      map['inline_lunge_r'] = Variable<int>(inlineLungeR.value);
    }
    if (shoulderMobilityL.present) {
      map['shoulder_mobility_l'] = Variable<int>(shoulderMobilityL.value);
    }
    if (shoulderMobilityR.present) {
      map['shoulder_mobility_r'] = Variable<int>(shoulderMobilityR.value);
    }
    if (aslrL.present) {
      map['aslr_l'] = Variable<int>(aslrL.value);
    }
    if (aslrR.present) {
      map['aslr_r'] = Variable<int>(aslrR.value);
    }
    if (trunkStabilityPushUp.present) {
      map['trunk_stability_push_up'] = Variable<int>(
        trunkStabilityPushUp.value,
      );
    }
    if (rotaryStabilityL.present) {
      map['rotary_stability_l'] = Variable<int>(rotaryStabilityL.value);
    }
    if (rotaryStabilityR.present) {
      map['rotary_stability_r'] = Variable<int>(rotaryStabilityR.value);
    }
    if (shoulderClearingPain.present) {
      map['shoulder_clearing_pain'] = Variable<bool>(
        shoulderClearingPain.value,
      );
    }
    if (extensionClearingPain.present) {
      map['extension_clearing_pain'] = Variable<bool>(
        extensionClearingPain.value,
      );
    }
    if (flexionClearingPain.present) {
      map['flexion_clearing_pain'] = Variable<bool>(flexionClearingPain.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (tibiaHeight.present) {
      map['tibia_height'] = Variable<double>(tibiaHeight.value);
    }
    if (handLength.present) {
      map['hand_length'] = Variable<double>(handLength.value);
    }
    if (shoulderClearingPainL.present) {
      map['shoulder_clearing_pain_l'] = Variable<bool>(
        shoulderClearingPainL.value,
      );
    }
    if (shoulderClearingPainR.present) {
      map['shoulder_clearing_pain_r'] = Variable<bool>(
        shoulderClearingPainR.value,
      );
    }
    if (ankleClearingPainL.present) {
      map['ankle_clearing_pain_l'] = Variable<bool>(ankleClearingPainL.value);
    }
    if (ankleClearingPainR.present) {
      map['ankle_clearing_pain_r'] = Variable<bool>(ankleClearingPainR.value);
    }
    if (ankleMobilityL.present) {
      map['ankle_mobility_l'] = Variable<String>(ankleMobilityL.value);
    }
    if (ankleMobilityR.present) {
      map['ankle_mobility_r'] = Variable<String>(ankleMobilityR.value);
    }
    if (commentDeepSquat.present) {
      map['comment_deep_squat'] = Variable<String>(commentDeepSquat.value);
    }
    if (commentHurdleStep.present) {
      map['comment_hurdle_step'] = Variable<String>(commentHurdleStep.value);
    }
    if (commentInlineLunge.present) {
      map['comment_inline_lunge'] = Variable<String>(commentInlineLunge.value);
    }
    if (commentShoulderMobility.present) {
      map['comment_shoulder_mobility'] = Variable<String>(
        commentShoulderMobility.value,
      );
    }
    if (commentAslr.present) {
      map['comment_aslr'] = Variable<String>(commentAslr.value);
    }
    if (commentPushUp.present) {
      map['comment_push_up'] = Variable<String>(commentPushUp.value);
    }
    if (commentRotaryStability.present) {
      map['comment_rotary_stability'] = Variable<String>(
        commentRotaryStability.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FmsScreensCompanion(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('screenedOn: $screenedOn, ')
          ..write('deepSquat: $deepSquat, ')
          ..write('hurdleStepL: $hurdleStepL, ')
          ..write('hurdleStepR: $hurdleStepR, ')
          ..write('inlineLungeL: $inlineLungeL, ')
          ..write('inlineLungeR: $inlineLungeR, ')
          ..write('shoulderMobilityL: $shoulderMobilityL, ')
          ..write('shoulderMobilityR: $shoulderMobilityR, ')
          ..write('aslrL: $aslrL, ')
          ..write('aslrR: $aslrR, ')
          ..write('trunkStabilityPushUp: $trunkStabilityPushUp, ')
          ..write('rotaryStabilityL: $rotaryStabilityL, ')
          ..write('rotaryStabilityR: $rotaryStabilityR, ')
          ..write('shoulderClearingPain: $shoulderClearingPain, ')
          ..write('extensionClearingPain: $extensionClearingPain, ')
          ..write('flexionClearingPain: $flexionClearingPain, ')
          ..write('notes: $notes, ')
          ..write('tibiaHeight: $tibiaHeight, ')
          ..write('handLength: $handLength, ')
          ..write('shoulderClearingPainL: $shoulderClearingPainL, ')
          ..write('shoulderClearingPainR: $shoulderClearingPainR, ')
          ..write('ankleClearingPainL: $ankleClearingPainL, ')
          ..write('ankleClearingPainR: $ankleClearingPainR, ')
          ..write('ankleMobilityL: $ankleMobilityL, ')
          ..write('ankleMobilityR: $ankleMobilityR, ')
          ..write('commentDeepSquat: $commentDeepSquat, ')
          ..write('commentHurdleStep: $commentHurdleStep, ')
          ..write('commentInlineLunge: $commentInlineLunge, ')
          ..write('commentShoulderMobility: $commentShoulderMobility, ')
          ..write('commentAslr: $commentAslr, ')
          ..write('commentPushUp: $commentPushUp, ')
          ..write('commentRotaryStability: $commentRotaryStability')
          ..write(')'))
        .toString();
  }
}

class $InjuriesTable extends Injuries with TableInfo<$InjuriesTable, Injury> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InjuriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: newSyncId,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: nowMs,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _athleteIdMeta = const VerificationMeta(
    'athleteId',
  );
  @override
  late final GeneratedColumn<int> athleteId = GeneratedColumn<int>(
    'athlete_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES athletes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _startedOnMeta = const VerificationMeta(
    'startedOn',
  );
  @override
  late final GeneratedColumn<DateTime> startedOn = GeneratedColumn<DateTime>(
    'started_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyPartMeta = const VerificationMeta(
    'bodyPart',
  );
  @override
  late final GeneratedColumn<String> bodyPart = GeneratedColumn<String>(
    'body_part',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _restrictionsMeta = const VerificationMeta(
    'restrictions',
  );
  @override
  late final GeneratedColumn<String> restrictions = GeneratedColumn<String>(
    'restrictions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _expectedReturnMeta = const VerificationMeta(
    'expectedReturn',
  );
  @override
  late final GeneratedColumn<DateTime> expectedReturn =
      GeneratedColumn<DateTime>(
        'expected_return',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _clearedOnMeta = const VerificationMeta(
    'clearedOn',
  );
  @override
  late final GeneratedColumn<DateTime> clearedOn = GeneratedColumn<DateTime>(
    'cleared_on',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    startedOn,
    bodyPart,
    description,
    status,
    restrictions,
    expectedReturn,
    clearedOn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'injuries';
  @override
  VerificationContext validateIntegrity(
    Insertable<Injury> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('athlete_id')) {
      context.handle(
        _athleteIdMeta,
        athleteId.isAcceptableOrUnknown(data['athlete_id']!, _athleteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_athleteIdMeta);
    }
    if (data.containsKey('started_on')) {
      context.handle(
        _startedOnMeta,
        startedOn.isAcceptableOrUnknown(data['started_on']!, _startedOnMeta),
      );
    } else if (isInserting) {
      context.missing(_startedOnMeta);
    }
    if (data.containsKey('body_part')) {
      context.handle(
        _bodyPartMeta,
        bodyPart.isAcceptableOrUnknown(data['body_part']!, _bodyPartMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyPartMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('restrictions')) {
      context.handle(
        _restrictionsMeta,
        restrictions.isAcceptableOrUnknown(
          data['restrictions']!,
          _restrictionsMeta,
        ),
      );
    }
    if (data.containsKey('expected_return')) {
      context.handle(
        _expectedReturnMeta,
        expectedReturn.isAcceptableOrUnknown(
          data['expected_return']!,
          _expectedReturnMeta,
        ),
      );
    }
    if (data.containsKey('cleared_on')) {
      context.handle(
        _clearedOnMeta,
        clearedOn.isAcceptableOrUnknown(data['cleared_on']!, _clearedOnMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Injury map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Injury(
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      athleteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}athlete_id'],
      )!,
      startedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_on'],
      )!,
      bodyPart: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body_part'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      restrictions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}restrictions'],
      )!,
      expectedReturn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expected_return'],
      ),
      clearedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}cleared_on'],
      ),
    );
  }

  @override
  $InjuriesTable createAlias(String alias) {
    return $InjuriesTable(attachedDatabase, alias);
  }
}

class Injury extends DataClass implements Insertable<Injury> {
  /// Same id on every device. See [newSyncId].
  final String syncId;

  /// When this record last changed, in milliseconds. The newest change wins.
  final int changedAt;

  /// Deleted records are kept (hidden) so the delete can reach other devices.
  final bool deleted;
  final int id;
  final int athleteId;
  final DateTime startedOn;

  /// For example "Right elbow".
  final String bodyPart;
  final String description;

  /// out, limited or cleared. See lib/care/care.dart.
  final String status;

  /// What the athlete should not do while limited, for example "No throwing".
  final String restrictions;
  final DateTime? expectedReturn;
  final DateTime? clearedOn;
  const Injury({
    required this.syncId,
    required this.changedAt,
    required this.deleted,
    required this.id,
    required this.athleteId,
    required this.startedOn,
    required this.bodyPart,
    required this.description,
    required this.status,
    required this.restrictions,
    this.expectedReturn,
    this.clearedOn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_id'] = Variable<String>(syncId);
    map['changed_at'] = Variable<int>(changedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['id'] = Variable<int>(id);
    map['athlete_id'] = Variable<int>(athleteId);
    map['started_on'] = Variable<DateTime>(startedOn);
    map['body_part'] = Variable<String>(bodyPart);
    map['description'] = Variable<String>(description);
    map['status'] = Variable<String>(status);
    map['restrictions'] = Variable<String>(restrictions);
    if (!nullToAbsent || expectedReturn != null) {
      map['expected_return'] = Variable<DateTime>(expectedReturn);
    }
    if (!nullToAbsent || clearedOn != null) {
      map['cleared_on'] = Variable<DateTime>(clearedOn);
    }
    return map;
  }

  InjuriesCompanion toCompanion(bool nullToAbsent) {
    return InjuriesCompanion(
      syncId: Value(syncId),
      changedAt: Value(changedAt),
      deleted: Value(deleted),
      id: Value(id),
      athleteId: Value(athleteId),
      startedOn: Value(startedOn),
      bodyPart: Value(bodyPart),
      description: Value(description),
      status: Value(status),
      restrictions: Value(restrictions),
      expectedReturn: expectedReturn == null && nullToAbsent
          ? const Value.absent()
          : Value(expectedReturn),
      clearedOn: clearedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(clearedOn),
    );
  }

  factory Injury.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Injury(
      syncId: serializer.fromJson<String>(json['syncId']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      id: serializer.fromJson<int>(json['id']),
      athleteId: serializer.fromJson<int>(json['athleteId']),
      startedOn: serializer.fromJson<DateTime>(json['startedOn']),
      bodyPart: serializer.fromJson<String>(json['bodyPart']),
      description: serializer.fromJson<String>(json['description']),
      status: serializer.fromJson<String>(json['status']),
      restrictions: serializer.fromJson<String>(json['restrictions']),
      expectedReturn: serializer.fromJson<DateTime?>(json['expectedReturn']),
      clearedOn: serializer.fromJson<DateTime?>(json['clearedOn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncId': serializer.toJson<String>(syncId),
      'changedAt': serializer.toJson<int>(changedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'id': serializer.toJson<int>(id),
      'athleteId': serializer.toJson<int>(athleteId),
      'startedOn': serializer.toJson<DateTime>(startedOn),
      'bodyPart': serializer.toJson<String>(bodyPart),
      'description': serializer.toJson<String>(description),
      'status': serializer.toJson<String>(status),
      'restrictions': serializer.toJson<String>(restrictions),
      'expectedReturn': serializer.toJson<DateTime?>(expectedReturn),
      'clearedOn': serializer.toJson<DateTime?>(clearedOn),
    };
  }

  Injury copyWith({
    String? syncId,
    int? changedAt,
    bool? deleted,
    int? id,
    int? athleteId,
    DateTime? startedOn,
    String? bodyPart,
    String? description,
    String? status,
    String? restrictions,
    Value<DateTime?> expectedReturn = const Value.absent(),
    Value<DateTime?> clearedOn = const Value.absent(),
  }) => Injury(
    syncId: syncId ?? this.syncId,
    changedAt: changedAt ?? this.changedAt,
    deleted: deleted ?? this.deleted,
    id: id ?? this.id,
    athleteId: athleteId ?? this.athleteId,
    startedOn: startedOn ?? this.startedOn,
    bodyPart: bodyPart ?? this.bodyPart,
    description: description ?? this.description,
    status: status ?? this.status,
    restrictions: restrictions ?? this.restrictions,
    expectedReturn: expectedReturn.present
        ? expectedReturn.value
        : this.expectedReturn,
    clearedOn: clearedOn.present ? clearedOn.value : this.clearedOn,
  );
  Injury copyWithCompanion(InjuriesCompanion data) {
    return Injury(
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      id: data.id.present ? data.id.value : this.id,
      athleteId: data.athleteId.present ? data.athleteId.value : this.athleteId,
      startedOn: data.startedOn.present ? data.startedOn.value : this.startedOn,
      bodyPart: data.bodyPart.present ? data.bodyPart.value : this.bodyPart,
      description: data.description.present
          ? data.description.value
          : this.description,
      status: data.status.present ? data.status.value : this.status,
      restrictions: data.restrictions.present
          ? data.restrictions.value
          : this.restrictions,
      expectedReturn: data.expectedReturn.present
          ? data.expectedReturn.value
          : this.expectedReturn,
      clearedOn: data.clearedOn.present ? data.clearedOn.value : this.clearedOn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Injury(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('startedOn: $startedOn, ')
          ..write('bodyPart: $bodyPart, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('restrictions: $restrictions, ')
          ..write('expectedReturn: $expectedReturn, ')
          ..write('clearedOn: $clearedOn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    startedOn,
    bodyPart,
    description,
    status,
    restrictions,
    expectedReturn,
    clearedOn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Injury &&
          other.syncId == this.syncId &&
          other.changedAt == this.changedAt &&
          other.deleted == this.deleted &&
          other.id == this.id &&
          other.athleteId == this.athleteId &&
          other.startedOn == this.startedOn &&
          other.bodyPart == this.bodyPart &&
          other.description == this.description &&
          other.status == this.status &&
          other.restrictions == this.restrictions &&
          other.expectedReturn == this.expectedReturn &&
          other.clearedOn == this.clearedOn);
}

class InjuriesCompanion extends UpdateCompanion<Injury> {
  final Value<String> syncId;
  final Value<int> changedAt;
  final Value<bool> deleted;
  final Value<int> id;
  final Value<int> athleteId;
  final Value<DateTime> startedOn;
  final Value<String> bodyPart;
  final Value<String> description;
  final Value<String> status;
  final Value<String> restrictions;
  final Value<DateTime?> expectedReturn;
  final Value<DateTime?> clearedOn;
  const InjuriesCompanion({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    this.athleteId = const Value.absent(),
    this.startedOn = const Value.absent(),
    this.bodyPart = const Value.absent(),
    this.description = const Value.absent(),
    this.status = const Value.absent(),
    this.restrictions = const Value.absent(),
    this.expectedReturn = const Value.absent(),
    this.clearedOn = const Value.absent(),
  });
  InjuriesCompanion.insert({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    required int athleteId,
    required DateTime startedOn,
    required String bodyPart,
    this.description = const Value.absent(),
    required String status,
    this.restrictions = const Value.absent(),
    this.expectedReturn = const Value.absent(),
    this.clearedOn = const Value.absent(),
  }) : athleteId = Value(athleteId),
       startedOn = Value(startedOn),
       bodyPart = Value(bodyPart),
       status = Value(status);
  static Insertable<Injury> custom({
    Expression<String>? syncId,
    Expression<int>? changedAt,
    Expression<bool>? deleted,
    Expression<int>? id,
    Expression<int>? athleteId,
    Expression<DateTime>? startedOn,
    Expression<String>? bodyPart,
    Expression<String>? description,
    Expression<String>? status,
    Expression<String>? restrictions,
    Expression<DateTime>? expectedReturn,
    Expression<DateTime>? clearedOn,
  }) {
    return RawValuesInsertable({
      if (syncId != null) 'sync_id': syncId,
      if (changedAt != null) 'changed_at': changedAt,
      if (deleted != null) 'deleted': deleted,
      if (id != null) 'id': id,
      if (athleteId != null) 'athlete_id': athleteId,
      if (startedOn != null) 'started_on': startedOn,
      if (bodyPart != null) 'body_part': bodyPart,
      if (description != null) 'description': description,
      if (status != null) 'status': status,
      if (restrictions != null) 'restrictions': restrictions,
      if (expectedReturn != null) 'expected_return': expectedReturn,
      if (clearedOn != null) 'cleared_on': clearedOn,
    });
  }

  InjuriesCompanion copyWith({
    Value<String>? syncId,
    Value<int>? changedAt,
    Value<bool>? deleted,
    Value<int>? id,
    Value<int>? athleteId,
    Value<DateTime>? startedOn,
    Value<String>? bodyPart,
    Value<String>? description,
    Value<String>? status,
    Value<String>? restrictions,
    Value<DateTime?>? expectedReturn,
    Value<DateTime?>? clearedOn,
  }) {
    return InjuriesCompanion(
      syncId: syncId ?? this.syncId,
      changedAt: changedAt ?? this.changedAt,
      deleted: deleted ?? this.deleted,
      id: id ?? this.id,
      athleteId: athleteId ?? this.athleteId,
      startedOn: startedOn ?? this.startedOn,
      bodyPart: bodyPart ?? this.bodyPart,
      description: description ?? this.description,
      status: status ?? this.status,
      restrictions: restrictions ?? this.restrictions,
      expectedReturn: expectedReturn ?? this.expectedReturn,
      clearedOn: clearedOn ?? this.clearedOn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (athleteId.present) {
      map['athlete_id'] = Variable<int>(athleteId.value);
    }
    if (startedOn.present) {
      map['started_on'] = Variable<DateTime>(startedOn.value);
    }
    if (bodyPart.present) {
      map['body_part'] = Variable<String>(bodyPart.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (restrictions.present) {
      map['restrictions'] = Variable<String>(restrictions.value);
    }
    if (expectedReturn.present) {
      map['expected_return'] = Variable<DateTime>(expectedReturn.value);
    }
    if (clearedOn.present) {
      map['cleared_on'] = Variable<DateTime>(clearedOn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InjuriesCompanion(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('startedOn: $startedOn, ')
          ..write('bodyPart: $bodyPart, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('restrictions: $restrictions, ')
          ..write('expectedReturn: $expectedReturn, ')
          ..write('clearedOn: $clearedOn')
          ..write(')'))
        .toString();
  }
}

class $CoachNotesTable extends CoachNotes
    with TableInfo<$CoachNotesTable, CoachNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CoachNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: newSyncId,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: nowMs,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _athleteIdMeta = const VerificationMeta(
    'athleteId',
  );
  @override
  late final GeneratedColumn<int> athleteId = GeneratedColumn<int>(
    'athlete_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES athletes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _notedOnMeta = const VerificationMeta(
    'notedOn',
  );
  @override
  late final GeneratedColumn<DateTime> notedOn = GeneratedColumn<DateTime>(
    'noted_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('general'),
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    notedOn,
    category,
    body,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'coach_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<CoachNote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('athlete_id')) {
      context.handle(
        _athleteIdMeta,
        athleteId.isAcceptableOrUnknown(data['athlete_id']!, _athleteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_athleteIdMeta);
    }
    if (data.containsKey('noted_on')) {
      context.handle(
        _notedOnMeta,
        notedOn.isAcceptableOrUnknown(data['noted_on']!, _notedOnMeta),
      );
    } else if (isInserting) {
      context.missing(_notedOnMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CoachNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CoachNote(
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      athleteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}athlete_id'],
      )!,
      notedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}noted_on'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
    );
  }

  @override
  $CoachNotesTable createAlias(String alias) {
    return $CoachNotesTable(attachedDatabase, alias);
  }
}

class CoachNote extends DataClass implements Insertable<CoachNote> {
  /// Same id on every device. See [newSyncId].
  final String syncId;

  /// When this record last changed, in milliseconds. The newest change wins.
  final int changedAt;

  /// Deleted records are kept (hidden) so the delete can reach other devices.
  final bool deleted;
  final int id;
  final int athleteId;
  final DateTime notedOn;

  /// general, training, game or parent. See lib/care/care.dart.
  final String category;
  final String body;
  const CoachNote({
    required this.syncId,
    required this.changedAt,
    required this.deleted,
    required this.id,
    required this.athleteId,
    required this.notedOn,
    required this.category,
    required this.body,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_id'] = Variable<String>(syncId);
    map['changed_at'] = Variable<int>(changedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['id'] = Variable<int>(id);
    map['athlete_id'] = Variable<int>(athleteId);
    map['noted_on'] = Variable<DateTime>(notedOn);
    map['category'] = Variable<String>(category);
    map['body'] = Variable<String>(body);
    return map;
  }

  CoachNotesCompanion toCompanion(bool nullToAbsent) {
    return CoachNotesCompanion(
      syncId: Value(syncId),
      changedAt: Value(changedAt),
      deleted: Value(deleted),
      id: Value(id),
      athleteId: Value(athleteId),
      notedOn: Value(notedOn),
      category: Value(category),
      body: Value(body),
    );
  }

  factory CoachNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CoachNote(
      syncId: serializer.fromJson<String>(json['syncId']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      id: serializer.fromJson<int>(json['id']),
      athleteId: serializer.fromJson<int>(json['athleteId']),
      notedOn: serializer.fromJson<DateTime>(json['notedOn']),
      category: serializer.fromJson<String>(json['category']),
      body: serializer.fromJson<String>(json['body']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncId': serializer.toJson<String>(syncId),
      'changedAt': serializer.toJson<int>(changedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'id': serializer.toJson<int>(id),
      'athleteId': serializer.toJson<int>(athleteId),
      'notedOn': serializer.toJson<DateTime>(notedOn),
      'category': serializer.toJson<String>(category),
      'body': serializer.toJson<String>(body),
    };
  }

  CoachNote copyWith({
    String? syncId,
    int? changedAt,
    bool? deleted,
    int? id,
    int? athleteId,
    DateTime? notedOn,
    String? category,
    String? body,
  }) => CoachNote(
    syncId: syncId ?? this.syncId,
    changedAt: changedAt ?? this.changedAt,
    deleted: deleted ?? this.deleted,
    id: id ?? this.id,
    athleteId: athleteId ?? this.athleteId,
    notedOn: notedOn ?? this.notedOn,
    category: category ?? this.category,
    body: body ?? this.body,
  );
  CoachNote copyWithCompanion(CoachNotesCompanion data) {
    return CoachNote(
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      id: data.id.present ? data.id.value : this.id,
      athleteId: data.athleteId.present ? data.athleteId.value : this.athleteId,
      notedOn: data.notedOn.present ? data.notedOn.value : this.notedOn,
      category: data.category.present ? data.category.value : this.category,
      body: data.body.present ? data.body.value : this.body,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CoachNote(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('notedOn: $notedOn, ')
          ..write('category: $category, ')
          ..write('body: $body')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    notedOn,
    category,
    body,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CoachNote &&
          other.syncId == this.syncId &&
          other.changedAt == this.changedAt &&
          other.deleted == this.deleted &&
          other.id == this.id &&
          other.athleteId == this.athleteId &&
          other.notedOn == this.notedOn &&
          other.category == this.category &&
          other.body == this.body);
}

class CoachNotesCompanion extends UpdateCompanion<CoachNote> {
  final Value<String> syncId;
  final Value<int> changedAt;
  final Value<bool> deleted;
  final Value<int> id;
  final Value<int> athleteId;
  final Value<DateTime> notedOn;
  final Value<String> category;
  final Value<String> body;
  const CoachNotesCompanion({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    this.athleteId = const Value.absent(),
    this.notedOn = const Value.absent(),
    this.category = const Value.absent(),
    this.body = const Value.absent(),
  });
  CoachNotesCompanion.insert({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    required int athleteId,
    required DateTime notedOn,
    this.category = const Value.absent(),
    required String body,
  }) : athleteId = Value(athleteId),
       notedOn = Value(notedOn),
       body = Value(body);
  static Insertable<CoachNote> custom({
    Expression<String>? syncId,
    Expression<int>? changedAt,
    Expression<bool>? deleted,
    Expression<int>? id,
    Expression<int>? athleteId,
    Expression<DateTime>? notedOn,
    Expression<String>? category,
    Expression<String>? body,
  }) {
    return RawValuesInsertable({
      if (syncId != null) 'sync_id': syncId,
      if (changedAt != null) 'changed_at': changedAt,
      if (deleted != null) 'deleted': deleted,
      if (id != null) 'id': id,
      if (athleteId != null) 'athlete_id': athleteId,
      if (notedOn != null) 'noted_on': notedOn,
      if (category != null) 'category': category,
      if (body != null) 'body': body,
    });
  }

  CoachNotesCompanion copyWith({
    Value<String>? syncId,
    Value<int>? changedAt,
    Value<bool>? deleted,
    Value<int>? id,
    Value<int>? athleteId,
    Value<DateTime>? notedOn,
    Value<String>? category,
    Value<String>? body,
  }) {
    return CoachNotesCompanion(
      syncId: syncId ?? this.syncId,
      changedAt: changedAt ?? this.changedAt,
      deleted: deleted ?? this.deleted,
      id: id ?? this.id,
      athleteId: athleteId ?? this.athleteId,
      notedOn: notedOn ?? this.notedOn,
      category: category ?? this.category,
      body: body ?? this.body,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (athleteId.present) {
      map['athlete_id'] = Variable<int>(athleteId.value);
    }
    if (notedOn.present) {
      map['noted_on'] = Variable<DateTime>(notedOn.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CoachNotesCompanion(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('notedOn: $notedOn, ')
          ..write('category: $category, ')
          ..write('body: $body')
          ..write(')'))
        .toString();
  }
}

class $SkillGradesTable extends SkillGrades
    with TableInfo<$SkillGradesTable, SkillGrade> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SkillGradesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: newSyncId,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: nowMs,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _athleteIdMeta = const VerificationMeta(
    'athleteId',
  );
  @override
  late final GeneratedColumn<int> athleteId = GeneratedColumn<int>(
    'athlete_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES athletes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _gradedOnMeta = const VerificationMeta(
    'gradedOn',
  );
  @override
  late final GeneratedColumn<DateTime> gradedOn = GeneratedColumn<DateTime>(
    'graded_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _skillIdMeta = const VerificationMeta(
    'skillId',
  );
  @override
  late final GeneratedColumn<String> skillId = GeneratedColumn<String>(
    'skill_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scaleMeta = const VerificationMeta('scale');
  @override
  late final GeneratedColumn<String> scale = GeneratedColumn<String>(
    'scale',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    gradedOn,
    sessionId,
    skillId,
    scale,
    value,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'skill_grades';
  @override
  VerificationContext validateIntegrity(
    Insertable<SkillGrade> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('athlete_id')) {
      context.handle(
        _athleteIdMeta,
        athleteId.isAcceptableOrUnknown(data['athlete_id']!, _athleteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_athleteIdMeta);
    }
    if (data.containsKey('graded_on')) {
      context.handle(
        _gradedOnMeta,
        gradedOn.isAcceptableOrUnknown(data['graded_on']!, _gradedOnMeta),
      );
    } else if (isInserting) {
      context.missing(_gradedOnMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('skill_id')) {
      context.handle(
        _skillIdMeta,
        skillId.isAcceptableOrUnknown(data['skill_id']!, _skillIdMeta),
      );
    } else if (isInserting) {
      context.missing(_skillIdMeta);
    }
    if (data.containsKey('scale')) {
      context.handle(
        _scaleMeta,
        scale.isAcceptableOrUnknown(data['scale']!, _scaleMeta),
      );
    } else if (isInserting) {
      context.missing(_scaleMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SkillGrade map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SkillGrade(
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      athleteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}athlete_id'],
      )!,
      gradedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}graded_on'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      skillId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skill_id'],
      )!,
      scale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scale'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
    );
  }

  @override
  $SkillGradesTable createAlias(String alias) {
    return $SkillGradesTable(attachedDatabase, alias);
  }
}

class SkillGrade extends DataClass implements Insertable<SkillGrade> {
  /// Same id on every device. See [newSyncId].
  final String syncId;

  /// When this record last changed, in milliseconds. The newest change wins.
  final int changedAt;

  /// Deleted records are kept (hidden) so the delete can reach other devices.
  final bool deleted;
  final int id;
  final int athleteId;
  final DateTime gradedOn;

  /// Same for every grade of one grading session, on every device.
  final String sessionId;

  /// Id from lib/skills/skill_library.dart.
  final String skillId;

  /// "20-80" or "1-5". A grade keeps the scale it was given on.
  final String scale;
  final int value;
  final String note;
  const SkillGrade({
    required this.syncId,
    required this.changedAt,
    required this.deleted,
    required this.id,
    required this.athleteId,
    required this.gradedOn,
    required this.sessionId,
    required this.skillId,
    required this.scale,
    required this.value,
    required this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_id'] = Variable<String>(syncId);
    map['changed_at'] = Variable<int>(changedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['id'] = Variable<int>(id);
    map['athlete_id'] = Variable<int>(athleteId);
    map['graded_on'] = Variable<DateTime>(gradedOn);
    map['session_id'] = Variable<String>(sessionId);
    map['skill_id'] = Variable<String>(skillId);
    map['scale'] = Variable<String>(scale);
    map['value'] = Variable<int>(value);
    map['note'] = Variable<String>(note);
    return map;
  }

  SkillGradesCompanion toCompanion(bool nullToAbsent) {
    return SkillGradesCompanion(
      syncId: Value(syncId),
      changedAt: Value(changedAt),
      deleted: Value(deleted),
      id: Value(id),
      athleteId: Value(athleteId),
      gradedOn: Value(gradedOn),
      sessionId: Value(sessionId),
      skillId: Value(skillId),
      scale: Value(scale),
      value: Value(value),
      note: Value(note),
    );
  }

  factory SkillGrade.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SkillGrade(
      syncId: serializer.fromJson<String>(json['syncId']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      id: serializer.fromJson<int>(json['id']),
      athleteId: serializer.fromJson<int>(json['athleteId']),
      gradedOn: serializer.fromJson<DateTime>(json['gradedOn']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      skillId: serializer.fromJson<String>(json['skillId']),
      scale: serializer.fromJson<String>(json['scale']),
      value: serializer.fromJson<int>(json['value']),
      note: serializer.fromJson<String>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncId': serializer.toJson<String>(syncId),
      'changedAt': serializer.toJson<int>(changedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'id': serializer.toJson<int>(id),
      'athleteId': serializer.toJson<int>(athleteId),
      'gradedOn': serializer.toJson<DateTime>(gradedOn),
      'sessionId': serializer.toJson<String>(sessionId),
      'skillId': serializer.toJson<String>(skillId),
      'scale': serializer.toJson<String>(scale),
      'value': serializer.toJson<int>(value),
      'note': serializer.toJson<String>(note),
    };
  }

  SkillGrade copyWith({
    String? syncId,
    int? changedAt,
    bool? deleted,
    int? id,
    int? athleteId,
    DateTime? gradedOn,
    String? sessionId,
    String? skillId,
    String? scale,
    int? value,
    String? note,
  }) => SkillGrade(
    syncId: syncId ?? this.syncId,
    changedAt: changedAt ?? this.changedAt,
    deleted: deleted ?? this.deleted,
    id: id ?? this.id,
    athleteId: athleteId ?? this.athleteId,
    gradedOn: gradedOn ?? this.gradedOn,
    sessionId: sessionId ?? this.sessionId,
    skillId: skillId ?? this.skillId,
    scale: scale ?? this.scale,
    value: value ?? this.value,
    note: note ?? this.note,
  );
  SkillGrade copyWithCompanion(SkillGradesCompanion data) {
    return SkillGrade(
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      id: data.id.present ? data.id.value : this.id,
      athleteId: data.athleteId.present ? data.athleteId.value : this.athleteId,
      gradedOn: data.gradedOn.present ? data.gradedOn.value : this.gradedOn,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      skillId: data.skillId.present ? data.skillId.value : this.skillId,
      scale: data.scale.present ? data.scale.value : this.scale,
      value: data.value.present ? data.value.value : this.value,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SkillGrade(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('gradedOn: $gradedOn, ')
          ..write('sessionId: $sessionId, ')
          ..write('skillId: $skillId, ')
          ..write('scale: $scale, ')
          ..write('value: $value, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    gradedOn,
    sessionId,
    skillId,
    scale,
    value,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SkillGrade &&
          other.syncId == this.syncId &&
          other.changedAt == this.changedAt &&
          other.deleted == this.deleted &&
          other.id == this.id &&
          other.athleteId == this.athleteId &&
          other.gradedOn == this.gradedOn &&
          other.sessionId == this.sessionId &&
          other.skillId == this.skillId &&
          other.scale == this.scale &&
          other.value == this.value &&
          other.note == this.note);
}

class SkillGradesCompanion extends UpdateCompanion<SkillGrade> {
  final Value<String> syncId;
  final Value<int> changedAt;
  final Value<bool> deleted;
  final Value<int> id;
  final Value<int> athleteId;
  final Value<DateTime> gradedOn;
  final Value<String> sessionId;
  final Value<String> skillId;
  final Value<String> scale;
  final Value<int> value;
  final Value<String> note;
  const SkillGradesCompanion({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    this.athleteId = const Value.absent(),
    this.gradedOn = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.skillId = const Value.absent(),
    this.scale = const Value.absent(),
    this.value = const Value.absent(),
    this.note = const Value.absent(),
  });
  SkillGradesCompanion.insert({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    required int athleteId,
    required DateTime gradedOn,
    required String sessionId,
    required String skillId,
    required String scale,
    required int value,
    this.note = const Value.absent(),
  }) : athleteId = Value(athleteId),
       gradedOn = Value(gradedOn),
       sessionId = Value(sessionId),
       skillId = Value(skillId),
       scale = Value(scale),
       value = Value(value);
  static Insertable<SkillGrade> custom({
    Expression<String>? syncId,
    Expression<int>? changedAt,
    Expression<bool>? deleted,
    Expression<int>? id,
    Expression<int>? athleteId,
    Expression<DateTime>? gradedOn,
    Expression<String>? sessionId,
    Expression<String>? skillId,
    Expression<String>? scale,
    Expression<int>? value,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (syncId != null) 'sync_id': syncId,
      if (changedAt != null) 'changed_at': changedAt,
      if (deleted != null) 'deleted': deleted,
      if (id != null) 'id': id,
      if (athleteId != null) 'athlete_id': athleteId,
      if (gradedOn != null) 'graded_on': gradedOn,
      if (sessionId != null) 'session_id': sessionId,
      if (skillId != null) 'skill_id': skillId,
      if (scale != null) 'scale': scale,
      if (value != null) 'value': value,
      if (note != null) 'note': note,
    });
  }

  SkillGradesCompanion copyWith({
    Value<String>? syncId,
    Value<int>? changedAt,
    Value<bool>? deleted,
    Value<int>? id,
    Value<int>? athleteId,
    Value<DateTime>? gradedOn,
    Value<String>? sessionId,
    Value<String>? skillId,
    Value<String>? scale,
    Value<int>? value,
    Value<String>? note,
  }) {
    return SkillGradesCompanion(
      syncId: syncId ?? this.syncId,
      changedAt: changedAt ?? this.changedAt,
      deleted: deleted ?? this.deleted,
      id: id ?? this.id,
      athleteId: athleteId ?? this.athleteId,
      gradedOn: gradedOn ?? this.gradedOn,
      sessionId: sessionId ?? this.sessionId,
      skillId: skillId ?? this.skillId,
      scale: scale ?? this.scale,
      value: value ?? this.value,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (athleteId.present) {
      map['athlete_id'] = Variable<int>(athleteId.value);
    }
    if (gradedOn.present) {
      map['graded_on'] = Variable<DateTime>(gradedOn.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (skillId.present) {
      map['skill_id'] = Variable<String>(skillId.value);
    }
    if (scale.present) {
      map['scale'] = Variable<String>(scale.value);
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SkillGradesCompanion(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('gradedOn: $gradedOn, ')
          ..write('sessionId: $sessionId, ')
          ..write('skillId: $skillId, ')
          ..write('scale: $scale, ')
          ..write('value: $value, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $ClientContactsTable extends ClientContacts
    with TableInfo<$ClientContactsTable, ClientContact> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientContactsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: newSyncId,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: nowMs,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _athleteIdMeta = const VerificationMeta(
    'athleteId',
  );
  @override
  late final GeneratedColumn<int> athleteId = GeneratedColumn<int>(
    'athlete_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES athletes (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _relationMeta = const VerificationMeta(
    'relation',
  );
  @override
  late final GeneratedColumn<String> relation = GeneratedColumn<String>(
    'relation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('parent'),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    name,
    relation,
    phone,
    email,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'client_contacts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClientContact> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('athlete_id')) {
      context.handle(
        _athleteIdMeta,
        athleteId.isAcceptableOrUnknown(data['athlete_id']!, _athleteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_athleteIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('relation')) {
      context.handle(
        _relationMeta,
        relation.isAcceptableOrUnknown(data['relation']!, _relationMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClientContact map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClientContact(
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      athleteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}athlete_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      relation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relation'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $ClientContactsTable createAlias(String alias) {
    return $ClientContactsTable(attachedDatabase, alias);
  }
}

class ClientContact extends DataClass implements Insertable<ClientContact> {
  /// Same id on every device. See [newSyncId].
  final String syncId;

  /// When this record last changed, in milliseconds. The newest change wins.
  final int changedAt;

  /// Deleted records are kept (hidden) so the delete can reach other devices.
  final bool deleted;
  final int id;
  final int athleteId;
  final String name;

  /// parent, guardian, athlete, coach or other. See lib/clients/clients.dart.
  final String relation;
  final String phone;
  final String email;
  final String notes;
  const ClientContact({
    required this.syncId,
    required this.changedAt,
    required this.deleted,
    required this.id,
    required this.athleteId,
    required this.name,
    required this.relation,
    required this.phone,
    required this.email,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_id'] = Variable<String>(syncId);
    map['changed_at'] = Variable<int>(changedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['id'] = Variable<int>(id);
    map['athlete_id'] = Variable<int>(athleteId);
    map['name'] = Variable<String>(name);
    map['relation'] = Variable<String>(relation);
    map['phone'] = Variable<String>(phone);
    map['email'] = Variable<String>(email);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  ClientContactsCompanion toCompanion(bool nullToAbsent) {
    return ClientContactsCompanion(
      syncId: Value(syncId),
      changedAt: Value(changedAt),
      deleted: Value(deleted),
      id: Value(id),
      athleteId: Value(athleteId),
      name: Value(name),
      relation: Value(relation),
      phone: Value(phone),
      email: Value(email),
      notes: Value(notes),
    );
  }

  factory ClientContact.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClientContact(
      syncId: serializer.fromJson<String>(json['syncId']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      id: serializer.fromJson<int>(json['id']),
      athleteId: serializer.fromJson<int>(json['athleteId']),
      name: serializer.fromJson<String>(json['name']),
      relation: serializer.fromJson<String>(json['relation']),
      phone: serializer.fromJson<String>(json['phone']),
      email: serializer.fromJson<String>(json['email']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncId': serializer.toJson<String>(syncId),
      'changedAt': serializer.toJson<int>(changedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'id': serializer.toJson<int>(id),
      'athleteId': serializer.toJson<int>(athleteId),
      'name': serializer.toJson<String>(name),
      'relation': serializer.toJson<String>(relation),
      'phone': serializer.toJson<String>(phone),
      'email': serializer.toJson<String>(email),
      'notes': serializer.toJson<String>(notes),
    };
  }

  ClientContact copyWith({
    String? syncId,
    int? changedAt,
    bool? deleted,
    int? id,
    int? athleteId,
    String? name,
    String? relation,
    String? phone,
    String? email,
    String? notes,
  }) => ClientContact(
    syncId: syncId ?? this.syncId,
    changedAt: changedAt ?? this.changedAt,
    deleted: deleted ?? this.deleted,
    id: id ?? this.id,
    athleteId: athleteId ?? this.athleteId,
    name: name ?? this.name,
    relation: relation ?? this.relation,
    phone: phone ?? this.phone,
    email: email ?? this.email,
    notes: notes ?? this.notes,
  );
  ClientContact copyWithCompanion(ClientContactsCompanion data) {
    return ClientContact(
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      id: data.id.present ? data.id.value : this.id,
      athleteId: data.athleteId.present ? data.athleteId.value : this.athleteId,
      name: data.name.present ? data.name.value : this.name,
      relation: data.relation.present ? data.relation.value : this.relation,
      phone: data.phone.present ? data.phone.value : this.phone,
      email: data.email.present ? data.email.value : this.email,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClientContact(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('name: $name, ')
          ..write('relation: $relation, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    name,
    relation,
    phone,
    email,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientContact &&
          other.syncId == this.syncId &&
          other.changedAt == this.changedAt &&
          other.deleted == this.deleted &&
          other.id == this.id &&
          other.athleteId == this.athleteId &&
          other.name == this.name &&
          other.relation == this.relation &&
          other.phone == this.phone &&
          other.email == this.email &&
          other.notes == this.notes);
}

class ClientContactsCompanion extends UpdateCompanion<ClientContact> {
  final Value<String> syncId;
  final Value<int> changedAt;
  final Value<bool> deleted;
  final Value<int> id;
  final Value<int> athleteId;
  final Value<String> name;
  final Value<String> relation;
  final Value<String> phone;
  final Value<String> email;
  final Value<String> notes;
  const ClientContactsCompanion({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    this.athleteId = const Value.absent(),
    this.name = const Value.absent(),
    this.relation = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.notes = const Value.absent(),
  });
  ClientContactsCompanion.insert({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    required int athleteId,
    required String name,
    this.relation = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.notes = const Value.absent(),
  }) : athleteId = Value(athleteId),
       name = Value(name);
  static Insertable<ClientContact> custom({
    Expression<String>? syncId,
    Expression<int>? changedAt,
    Expression<bool>? deleted,
    Expression<int>? id,
    Expression<int>? athleteId,
    Expression<String>? name,
    Expression<String>? relation,
    Expression<String>? phone,
    Expression<String>? email,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (syncId != null) 'sync_id': syncId,
      if (changedAt != null) 'changed_at': changedAt,
      if (deleted != null) 'deleted': deleted,
      if (id != null) 'id': id,
      if (athleteId != null) 'athlete_id': athleteId,
      if (name != null) 'name': name,
      if (relation != null) 'relation': relation,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (notes != null) 'notes': notes,
    });
  }

  ClientContactsCompanion copyWith({
    Value<String>? syncId,
    Value<int>? changedAt,
    Value<bool>? deleted,
    Value<int>? id,
    Value<int>? athleteId,
    Value<String>? name,
    Value<String>? relation,
    Value<String>? phone,
    Value<String>? email,
    Value<String>? notes,
  }) {
    return ClientContactsCompanion(
      syncId: syncId ?? this.syncId,
      changedAt: changedAt ?? this.changedAt,
      deleted: deleted ?? this.deleted,
      id: id ?? this.id,
      athleteId: athleteId ?? this.athleteId,
      name: name ?? this.name,
      relation: relation ?? this.relation,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (athleteId.present) {
      map['athlete_id'] = Variable<int>(athleteId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (relation.present) {
      map['relation'] = Variable<String>(relation.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientContactsCompanion(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('name: $name, ')
          ..write('relation: $relation, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $FollowUpsTable extends FollowUps
    with TableInfo<$FollowUpsTable, FollowUp> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FollowUpsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: newSyncId,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: nowMs,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _athleteIdMeta = const VerificationMeta(
    'athleteId',
  );
  @override
  late final GeneratedColumn<int> athleteId = GeneratedColumn<int>(
    'athlete_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES athletes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dueOnMeta = const VerificationMeta('dueOn');
  @override
  late final GeneratedColumn<DateTime> dueOn = GeneratedColumn<DateTime>(
    'due_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doneOnMeta = const VerificationMeta('doneOn');
  @override
  late final GeneratedColumn<DateTime> doneOn = GeneratedColumn<DateTime>(
    'done_on',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    dueOn,
    reason,
    doneOn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'follow_ups';
  @override
  VerificationContext validateIntegrity(
    Insertable<FollowUp> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('athlete_id')) {
      context.handle(
        _athleteIdMeta,
        athleteId.isAcceptableOrUnknown(data['athlete_id']!, _athleteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_athleteIdMeta);
    }
    if (data.containsKey('due_on')) {
      context.handle(
        _dueOnMeta,
        dueOn.isAcceptableOrUnknown(data['due_on']!, _dueOnMeta),
      );
    } else if (isInserting) {
      context.missing(_dueOnMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('done_on')) {
      context.handle(
        _doneOnMeta,
        doneOn.isAcceptableOrUnknown(data['done_on']!, _doneOnMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FollowUp map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FollowUp(
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      athleteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}athlete_id'],
      )!,
      dueOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_on'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      doneOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}done_on'],
      ),
    );
  }

  @override
  $FollowUpsTable createAlias(String alias) {
    return $FollowUpsTable(attachedDatabase, alias);
  }
}

class FollowUp extends DataClass implements Insertable<FollowUp> {
  /// Same id on every device. See [newSyncId].
  final String syncId;

  /// When this record last changed, in milliseconds. The newest change wins.
  final int changedAt;

  /// Deleted records are kept (hidden) so the delete can reach other devices.
  final bool deleted;
  final int id;
  final int athleteId;
  final DateTime dueOn;
  final String reason;

  /// Set when the follow-up is done. Null while it is still open.
  final DateTime? doneOn;
  const FollowUp({
    required this.syncId,
    required this.changedAt,
    required this.deleted,
    required this.id,
    required this.athleteId,
    required this.dueOn,
    required this.reason,
    this.doneOn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_id'] = Variable<String>(syncId);
    map['changed_at'] = Variable<int>(changedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['id'] = Variable<int>(id);
    map['athlete_id'] = Variable<int>(athleteId);
    map['due_on'] = Variable<DateTime>(dueOn);
    map['reason'] = Variable<String>(reason);
    if (!nullToAbsent || doneOn != null) {
      map['done_on'] = Variable<DateTime>(doneOn);
    }
    return map;
  }

  FollowUpsCompanion toCompanion(bool nullToAbsent) {
    return FollowUpsCompanion(
      syncId: Value(syncId),
      changedAt: Value(changedAt),
      deleted: Value(deleted),
      id: Value(id),
      athleteId: Value(athleteId),
      dueOn: Value(dueOn),
      reason: Value(reason),
      doneOn: doneOn == null && nullToAbsent
          ? const Value.absent()
          : Value(doneOn),
    );
  }

  factory FollowUp.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FollowUp(
      syncId: serializer.fromJson<String>(json['syncId']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      id: serializer.fromJson<int>(json['id']),
      athleteId: serializer.fromJson<int>(json['athleteId']),
      dueOn: serializer.fromJson<DateTime>(json['dueOn']),
      reason: serializer.fromJson<String>(json['reason']),
      doneOn: serializer.fromJson<DateTime?>(json['doneOn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncId': serializer.toJson<String>(syncId),
      'changedAt': serializer.toJson<int>(changedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'id': serializer.toJson<int>(id),
      'athleteId': serializer.toJson<int>(athleteId),
      'dueOn': serializer.toJson<DateTime>(dueOn),
      'reason': serializer.toJson<String>(reason),
      'doneOn': serializer.toJson<DateTime?>(doneOn),
    };
  }

  FollowUp copyWith({
    String? syncId,
    int? changedAt,
    bool? deleted,
    int? id,
    int? athleteId,
    DateTime? dueOn,
    String? reason,
    Value<DateTime?> doneOn = const Value.absent(),
  }) => FollowUp(
    syncId: syncId ?? this.syncId,
    changedAt: changedAt ?? this.changedAt,
    deleted: deleted ?? this.deleted,
    id: id ?? this.id,
    athleteId: athleteId ?? this.athleteId,
    dueOn: dueOn ?? this.dueOn,
    reason: reason ?? this.reason,
    doneOn: doneOn.present ? doneOn.value : this.doneOn,
  );
  FollowUp copyWithCompanion(FollowUpsCompanion data) {
    return FollowUp(
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      id: data.id.present ? data.id.value : this.id,
      athleteId: data.athleteId.present ? data.athleteId.value : this.athleteId,
      dueOn: data.dueOn.present ? data.dueOn.value : this.dueOn,
      reason: data.reason.present ? data.reason.value : this.reason,
      doneOn: data.doneOn.present ? data.doneOn.value : this.doneOn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FollowUp(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('dueOn: $dueOn, ')
          ..write('reason: $reason, ')
          ..write('doneOn: $doneOn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    dueOn,
    reason,
    doneOn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FollowUp &&
          other.syncId == this.syncId &&
          other.changedAt == this.changedAt &&
          other.deleted == this.deleted &&
          other.id == this.id &&
          other.athleteId == this.athleteId &&
          other.dueOn == this.dueOn &&
          other.reason == this.reason &&
          other.doneOn == this.doneOn);
}

class FollowUpsCompanion extends UpdateCompanion<FollowUp> {
  final Value<String> syncId;
  final Value<int> changedAt;
  final Value<bool> deleted;
  final Value<int> id;
  final Value<int> athleteId;
  final Value<DateTime> dueOn;
  final Value<String> reason;
  final Value<DateTime?> doneOn;
  const FollowUpsCompanion({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    this.athleteId = const Value.absent(),
    this.dueOn = const Value.absent(),
    this.reason = const Value.absent(),
    this.doneOn = const Value.absent(),
  });
  FollowUpsCompanion.insert({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    required int athleteId,
    required DateTime dueOn,
    required String reason,
    this.doneOn = const Value.absent(),
  }) : athleteId = Value(athleteId),
       dueOn = Value(dueOn),
       reason = Value(reason);
  static Insertable<FollowUp> custom({
    Expression<String>? syncId,
    Expression<int>? changedAt,
    Expression<bool>? deleted,
    Expression<int>? id,
    Expression<int>? athleteId,
    Expression<DateTime>? dueOn,
    Expression<String>? reason,
    Expression<DateTime>? doneOn,
  }) {
    return RawValuesInsertable({
      if (syncId != null) 'sync_id': syncId,
      if (changedAt != null) 'changed_at': changedAt,
      if (deleted != null) 'deleted': deleted,
      if (id != null) 'id': id,
      if (athleteId != null) 'athlete_id': athleteId,
      if (dueOn != null) 'due_on': dueOn,
      if (reason != null) 'reason': reason,
      if (doneOn != null) 'done_on': doneOn,
    });
  }

  FollowUpsCompanion copyWith({
    Value<String>? syncId,
    Value<int>? changedAt,
    Value<bool>? deleted,
    Value<int>? id,
    Value<int>? athleteId,
    Value<DateTime>? dueOn,
    Value<String>? reason,
    Value<DateTime?>? doneOn,
  }) {
    return FollowUpsCompanion(
      syncId: syncId ?? this.syncId,
      changedAt: changedAt ?? this.changedAt,
      deleted: deleted ?? this.deleted,
      id: id ?? this.id,
      athleteId: athleteId ?? this.athleteId,
      dueOn: dueOn ?? this.dueOn,
      reason: reason ?? this.reason,
      doneOn: doneOn ?? this.doneOn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (athleteId.present) {
      map['athlete_id'] = Variable<int>(athleteId.value);
    }
    if (dueOn.present) {
      map['due_on'] = Variable<DateTime>(dueOn.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (doneOn.present) {
      map['done_on'] = Variable<DateTime>(doneOn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FollowUpsCompanion(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('dueOn: $dueOn, ')
          ..write('reason: $reason, ')
          ..write('doneOn: $doneOn')
          ..write(')'))
        .toString();
  }
}

class $ContactLogsTable extends ContactLogs
    with TableInfo<$ContactLogsTable, ContactLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContactLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: newSyncId,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: nowMs,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _athleteIdMeta = const VerificationMeta(
    'athleteId',
  );
  @override
  late final GeneratedColumn<int> athleteId = GeneratedColumn<int>(
    'athlete_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES athletes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _loggedOnMeta = const VerificationMeta(
    'loggedOn',
  );
  @override
  late final GeneratedColumn<DateTime> loggedOn = GeneratedColumn<DateTime>(
    'logged_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('call'),
  );
  static const VerificationMeta _withWhomMeta = const VerificationMeta(
    'withWhom',
  );
  @override
  late final GeneratedColumn<String> withWhom = GeneratedColumn<String>(
    'with_whom',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    loggedOn,
    method,
    withWhom,
    summary,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contact_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContactLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('athlete_id')) {
      context.handle(
        _athleteIdMeta,
        athleteId.isAcceptableOrUnknown(data['athlete_id']!, _athleteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_athleteIdMeta);
    }
    if (data.containsKey('logged_on')) {
      context.handle(
        _loggedOnMeta,
        loggedOn.isAcceptableOrUnknown(data['logged_on']!, _loggedOnMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedOnMeta);
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    }
    if (data.containsKey('with_whom')) {
      context.handle(
        _withWhomMeta,
        withWhom.isAcceptableOrUnknown(data['with_whom']!, _withWhomMeta),
      );
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    } else if (isInserting) {
      context.missing(_summaryMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ContactLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContactLog(
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      athleteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}athlete_id'],
      )!,
      loggedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}logged_on'],
      )!,
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      withWhom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}with_whom'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
    );
  }

  @override
  $ContactLogsTable createAlias(String alias) {
    return $ContactLogsTable(attachedDatabase, alias);
  }
}

class ContactLog extends DataClass implements Insertable<ContactLog> {
  /// Same id on every device. See [newSyncId].
  final String syncId;

  /// When this record last changed, in milliseconds. The newest change wins.
  final int changedAt;

  /// Deleted records are kept (hidden) so the delete can reach other devices.
  final bool deleted;
  final int id;
  final int athleteId;
  final DateTime loggedOn;

  /// call, text, email, in_person or other.
  final String method;

  /// Who they talked with, for example "Mom".
  final String withWhom;
  final String summary;
  const ContactLog({
    required this.syncId,
    required this.changedAt,
    required this.deleted,
    required this.id,
    required this.athleteId,
    required this.loggedOn,
    required this.method,
    required this.withWhom,
    required this.summary,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_id'] = Variable<String>(syncId);
    map['changed_at'] = Variable<int>(changedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['id'] = Variable<int>(id);
    map['athlete_id'] = Variable<int>(athleteId);
    map['logged_on'] = Variable<DateTime>(loggedOn);
    map['method'] = Variable<String>(method);
    map['with_whom'] = Variable<String>(withWhom);
    map['summary'] = Variable<String>(summary);
    return map;
  }

  ContactLogsCompanion toCompanion(bool nullToAbsent) {
    return ContactLogsCompanion(
      syncId: Value(syncId),
      changedAt: Value(changedAt),
      deleted: Value(deleted),
      id: Value(id),
      athleteId: Value(athleteId),
      loggedOn: Value(loggedOn),
      method: Value(method),
      withWhom: Value(withWhom),
      summary: Value(summary),
    );
  }

  factory ContactLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContactLog(
      syncId: serializer.fromJson<String>(json['syncId']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      id: serializer.fromJson<int>(json['id']),
      athleteId: serializer.fromJson<int>(json['athleteId']),
      loggedOn: serializer.fromJson<DateTime>(json['loggedOn']),
      method: serializer.fromJson<String>(json['method']),
      withWhom: serializer.fromJson<String>(json['withWhom']),
      summary: serializer.fromJson<String>(json['summary']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncId': serializer.toJson<String>(syncId),
      'changedAt': serializer.toJson<int>(changedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'id': serializer.toJson<int>(id),
      'athleteId': serializer.toJson<int>(athleteId),
      'loggedOn': serializer.toJson<DateTime>(loggedOn),
      'method': serializer.toJson<String>(method),
      'withWhom': serializer.toJson<String>(withWhom),
      'summary': serializer.toJson<String>(summary),
    };
  }

  ContactLog copyWith({
    String? syncId,
    int? changedAt,
    bool? deleted,
    int? id,
    int? athleteId,
    DateTime? loggedOn,
    String? method,
    String? withWhom,
    String? summary,
  }) => ContactLog(
    syncId: syncId ?? this.syncId,
    changedAt: changedAt ?? this.changedAt,
    deleted: deleted ?? this.deleted,
    id: id ?? this.id,
    athleteId: athleteId ?? this.athleteId,
    loggedOn: loggedOn ?? this.loggedOn,
    method: method ?? this.method,
    withWhom: withWhom ?? this.withWhom,
    summary: summary ?? this.summary,
  );
  ContactLog copyWithCompanion(ContactLogsCompanion data) {
    return ContactLog(
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      id: data.id.present ? data.id.value : this.id,
      athleteId: data.athleteId.present ? data.athleteId.value : this.athleteId,
      loggedOn: data.loggedOn.present ? data.loggedOn.value : this.loggedOn,
      method: data.method.present ? data.method.value : this.method,
      withWhom: data.withWhom.present ? data.withWhom.value : this.withWhom,
      summary: data.summary.present ? data.summary.value : this.summary,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContactLog(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('loggedOn: $loggedOn, ')
          ..write('method: $method, ')
          ..write('withWhom: $withWhom, ')
          ..write('summary: $summary')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    loggedOn,
    method,
    withWhom,
    summary,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContactLog &&
          other.syncId == this.syncId &&
          other.changedAt == this.changedAt &&
          other.deleted == this.deleted &&
          other.id == this.id &&
          other.athleteId == this.athleteId &&
          other.loggedOn == this.loggedOn &&
          other.method == this.method &&
          other.withWhom == this.withWhom &&
          other.summary == this.summary);
}

class ContactLogsCompanion extends UpdateCompanion<ContactLog> {
  final Value<String> syncId;
  final Value<int> changedAt;
  final Value<bool> deleted;
  final Value<int> id;
  final Value<int> athleteId;
  final Value<DateTime> loggedOn;
  final Value<String> method;
  final Value<String> withWhom;
  final Value<String> summary;
  const ContactLogsCompanion({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    this.athleteId = const Value.absent(),
    this.loggedOn = const Value.absent(),
    this.method = const Value.absent(),
    this.withWhom = const Value.absent(),
    this.summary = const Value.absent(),
  });
  ContactLogsCompanion.insert({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    required int athleteId,
    required DateTime loggedOn,
    this.method = const Value.absent(),
    this.withWhom = const Value.absent(),
    required String summary,
  }) : athleteId = Value(athleteId),
       loggedOn = Value(loggedOn),
       summary = Value(summary);
  static Insertable<ContactLog> custom({
    Expression<String>? syncId,
    Expression<int>? changedAt,
    Expression<bool>? deleted,
    Expression<int>? id,
    Expression<int>? athleteId,
    Expression<DateTime>? loggedOn,
    Expression<String>? method,
    Expression<String>? withWhom,
    Expression<String>? summary,
  }) {
    return RawValuesInsertable({
      if (syncId != null) 'sync_id': syncId,
      if (changedAt != null) 'changed_at': changedAt,
      if (deleted != null) 'deleted': deleted,
      if (id != null) 'id': id,
      if (athleteId != null) 'athlete_id': athleteId,
      if (loggedOn != null) 'logged_on': loggedOn,
      if (method != null) 'method': method,
      if (withWhom != null) 'with_whom': withWhom,
      if (summary != null) 'summary': summary,
    });
  }

  ContactLogsCompanion copyWith({
    Value<String>? syncId,
    Value<int>? changedAt,
    Value<bool>? deleted,
    Value<int>? id,
    Value<int>? athleteId,
    Value<DateTime>? loggedOn,
    Value<String>? method,
    Value<String>? withWhom,
    Value<String>? summary,
  }) {
    return ContactLogsCompanion(
      syncId: syncId ?? this.syncId,
      changedAt: changedAt ?? this.changedAt,
      deleted: deleted ?? this.deleted,
      id: id ?? this.id,
      athleteId: athleteId ?? this.athleteId,
      loggedOn: loggedOn ?? this.loggedOn,
      method: method ?? this.method,
      withWhom: withWhom ?? this.withWhom,
      summary: summary ?? this.summary,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (athleteId.present) {
      map['athlete_id'] = Variable<int>(athleteId.value);
    }
    if (loggedOn.present) {
      map['logged_on'] = Variable<DateTime>(loggedOn.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (withWhom.present) {
      map['with_whom'] = Variable<String>(withWhom.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContactLogsCompanion(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('loggedOn: $loggedOn, ')
          ..write('method: $method, ')
          ..write('withWhom: $withWhom, ')
          ..write('summary: $summary')
          ..write(')'))
        .toString();
  }
}

class $AssignedProgramsTable extends AssignedPrograms
    with TableInfo<$AssignedProgramsTable, AssignedProgram> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AssignedProgramsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: newSyncId,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: nowMs,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _athleteIdMeta = const VerificationMeta(
    'athleteId',
  );
  @override
  late final GeneratedColumn<int> athleteId = GeneratedColumn<int>(
    'athlete_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES athletes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceRefMeta = const VerificationMeta(
    'sourceRef',
  );
  @override
  late final GeneratedColumn<String> sourceRef = GeneratedColumn<String>(
    'source_ref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedOnMeta = const VerificationMeta(
    'startedOn',
  );
  @override
  late final GeneratedColumn<DateTime> startedOn = GeneratedColumn<DateTime>(
    'started_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weeksMeta = const VerificationMeta('weeks');
  @override
  late final GeneratedColumn<int> weeks = GeneratedColumn<int>(
    'weeks',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(4),
  );
  static const VerificationMeta _sessionsPerWeekMeta = const VerificationMeta(
    'sessionsPerWeek',
  );
  @override
  late final GeneratedColumn<int> sessionsPerWeek = GeneratedColumn<int>(
    'sessions_per_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _sessionsDoneMeta = const VerificationMeta(
    'sessionsDone',
  );
  @override
  late final GeneratedColumn<int> sessionsDone = GeneratedColumn<int>(
    'sessions_done',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _finishedOnMeta = const VerificationMeta(
    'finishedOn',
  );
  @override
  late final GeneratedColumn<DateTime> finishedOn = GeneratedColumn<DateTime>(
    'finished_on',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _coachDrillsMeta = const VerificationMeta(
    'coachDrills',
  );
  @override
  late final GeneratedColumn<String> coachDrills = GeneratedColumn<String>(
    'coach_drills',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    kind,
    sourceRef,
    title,
    startedOn,
    weeks,
    sessionsPerWeek,
    sessionsDone,
    finishedOn,
    coachDrills,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'assigned_programs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AssignedProgram> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('athlete_id')) {
      context.handle(
        _athleteIdMeta,
        athleteId.isAcceptableOrUnknown(data['athlete_id']!, _athleteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_athleteIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('source_ref')) {
      context.handle(
        _sourceRefMeta,
        sourceRef.isAcceptableOrUnknown(data['source_ref']!, _sourceRefMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceRefMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('started_on')) {
      context.handle(
        _startedOnMeta,
        startedOn.isAcceptableOrUnknown(data['started_on']!, _startedOnMeta),
      );
    } else if (isInserting) {
      context.missing(_startedOnMeta);
    }
    if (data.containsKey('weeks')) {
      context.handle(
        _weeksMeta,
        weeks.isAcceptableOrUnknown(data['weeks']!, _weeksMeta),
      );
    }
    if (data.containsKey('sessions_per_week')) {
      context.handle(
        _sessionsPerWeekMeta,
        sessionsPerWeek.isAcceptableOrUnknown(
          data['sessions_per_week']!,
          _sessionsPerWeekMeta,
        ),
      );
    }
    if (data.containsKey('sessions_done')) {
      context.handle(
        _sessionsDoneMeta,
        sessionsDone.isAcceptableOrUnknown(
          data['sessions_done']!,
          _sessionsDoneMeta,
        ),
      );
    }
    if (data.containsKey('finished_on')) {
      context.handle(
        _finishedOnMeta,
        finishedOn.isAcceptableOrUnknown(data['finished_on']!, _finishedOnMeta),
      );
    }
    if (data.containsKey('coach_drills')) {
      context.handle(
        _coachDrillsMeta,
        coachDrills.isAcceptableOrUnknown(
          data['coach_drills']!,
          _coachDrillsMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AssignedProgram map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AssignedProgram(
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      athleteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}athlete_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      sourceRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_ref'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      startedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_on'],
      )!,
      weeks: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weeks'],
      )!,
      sessionsPerWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sessions_per_week'],
      )!,
      sessionsDone: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sessions_done'],
      )!,
      finishedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}finished_on'],
      ),
      coachDrills: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}coach_drills'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $AssignedProgramsTable createAlias(String alias) {
    return $AssignedProgramsTable(attachedDatabase, alias);
  }
}

class AssignedProgram extends DataClass implements Insertable<AssignedProgram> {
  /// Same id on every device. See [newSyncId].
  final String syncId;

  /// When this record last changed, in milliseconds. The newest change wins.
  final int changedAt;

  /// Deleted records are kept (hidden) so the delete can reach other devices.
  final bool deleted;
  final int id;
  final int athleteId;

  /// fms or skill.
  final String kind;

  /// The FMS screen's sync id, or the skill grading's session id.
  final String sourceRef;
  final String title;
  final DateTime startedOn;
  final int weeks;
  final int sessionsPerWeek;
  final int sessionsDone;

  /// Set when the coach marks the program finished.
  final DateTime? finishedOn;

  /// Extra drills from the coach, one per line.
  final String coachDrills;
  final String notes;
  const AssignedProgram({
    required this.syncId,
    required this.changedAt,
    required this.deleted,
    required this.id,
    required this.athleteId,
    required this.kind,
    required this.sourceRef,
    required this.title,
    required this.startedOn,
    required this.weeks,
    required this.sessionsPerWeek,
    required this.sessionsDone,
    this.finishedOn,
    required this.coachDrills,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_id'] = Variable<String>(syncId);
    map['changed_at'] = Variable<int>(changedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['id'] = Variable<int>(id);
    map['athlete_id'] = Variable<int>(athleteId);
    map['kind'] = Variable<String>(kind);
    map['source_ref'] = Variable<String>(sourceRef);
    map['title'] = Variable<String>(title);
    map['started_on'] = Variable<DateTime>(startedOn);
    map['weeks'] = Variable<int>(weeks);
    map['sessions_per_week'] = Variable<int>(sessionsPerWeek);
    map['sessions_done'] = Variable<int>(sessionsDone);
    if (!nullToAbsent || finishedOn != null) {
      map['finished_on'] = Variable<DateTime>(finishedOn);
    }
    map['coach_drills'] = Variable<String>(coachDrills);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  AssignedProgramsCompanion toCompanion(bool nullToAbsent) {
    return AssignedProgramsCompanion(
      syncId: Value(syncId),
      changedAt: Value(changedAt),
      deleted: Value(deleted),
      id: Value(id),
      athleteId: Value(athleteId),
      kind: Value(kind),
      sourceRef: Value(sourceRef),
      title: Value(title),
      startedOn: Value(startedOn),
      weeks: Value(weeks),
      sessionsPerWeek: Value(sessionsPerWeek),
      sessionsDone: Value(sessionsDone),
      finishedOn: finishedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedOn),
      coachDrills: Value(coachDrills),
      notes: Value(notes),
    );
  }

  factory AssignedProgram.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AssignedProgram(
      syncId: serializer.fromJson<String>(json['syncId']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      id: serializer.fromJson<int>(json['id']),
      athleteId: serializer.fromJson<int>(json['athleteId']),
      kind: serializer.fromJson<String>(json['kind']),
      sourceRef: serializer.fromJson<String>(json['sourceRef']),
      title: serializer.fromJson<String>(json['title']),
      startedOn: serializer.fromJson<DateTime>(json['startedOn']),
      weeks: serializer.fromJson<int>(json['weeks']),
      sessionsPerWeek: serializer.fromJson<int>(json['sessionsPerWeek']),
      sessionsDone: serializer.fromJson<int>(json['sessionsDone']),
      finishedOn: serializer.fromJson<DateTime?>(json['finishedOn']),
      coachDrills: serializer.fromJson<String>(json['coachDrills']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncId': serializer.toJson<String>(syncId),
      'changedAt': serializer.toJson<int>(changedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'id': serializer.toJson<int>(id),
      'athleteId': serializer.toJson<int>(athleteId),
      'kind': serializer.toJson<String>(kind),
      'sourceRef': serializer.toJson<String>(sourceRef),
      'title': serializer.toJson<String>(title),
      'startedOn': serializer.toJson<DateTime>(startedOn),
      'weeks': serializer.toJson<int>(weeks),
      'sessionsPerWeek': serializer.toJson<int>(sessionsPerWeek),
      'sessionsDone': serializer.toJson<int>(sessionsDone),
      'finishedOn': serializer.toJson<DateTime?>(finishedOn),
      'coachDrills': serializer.toJson<String>(coachDrills),
      'notes': serializer.toJson<String>(notes),
    };
  }

  AssignedProgram copyWith({
    String? syncId,
    int? changedAt,
    bool? deleted,
    int? id,
    int? athleteId,
    String? kind,
    String? sourceRef,
    String? title,
    DateTime? startedOn,
    int? weeks,
    int? sessionsPerWeek,
    int? sessionsDone,
    Value<DateTime?> finishedOn = const Value.absent(),
    String? coachDrills,
    String? notes,
  }) => AssignedProgram(
    syncId: syncId ?? this.syncId,
    changedAt: changedAt ?? this.changedAt,
    deleted: deleted ?? this.deleted,
    id: id ?? this.id,
    athleteId: athleteId ?? this.athleteId,
    kind: kind ?? this.kind,
    sourceRef: sourceRef ?? this.sourceRef,
    title: title ?? this.title,
    startedOn: startedOn ?? this.startedOn,
    weeks: weeks ?? this.weeks,
    sessionsPerWeek: sessionsPerWeek ?? this.sessionsPerWeek,
    sessionsDone: sessionsDone ?? this.sessionsDone,
    finishedOn: finishedOn.present ? finishedOn.value : this.finishedOn,
    coachDrills: coachDrills ?? this.coachDrills,
    notes: notes ?? this.notes,
  );
  AssignedProgram copyWithCompanion(AssignedProgramsCompanion data) {
    return AssignedProgram(
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      id: data.id.present ? data.id.value : this.id,
      athleteId: data.athleteId.present ? data.athleteId.value : this.athleteId,
      kind: data.kind.present ? data.kind.value : this.kind,
      sourceRef: data.sourceRef.present ? data.sourceRef.value : this.sourceRef,
      title: data.title.present ? data.title.value : this.title,
      startedOn: data.startedOn.present ? data.startedOn.value : this.startedOn,
      weeks: data.weeks.present ? data.weeks.value : this.weeks,
      sessionsPerWeek: data.sessionsPerWeek.present
          ? data.sessionsPerWeek.value
          : this.sessionsPerWeek,
      sessionsDone: data.sessionsDone.present
          ? data.sessionsDone.value
          : this.sessionsDone,
      finishedOn: data.finishedOn.present
          ? data.finishedOn.value
          : this.finishedOn,
      coachDrills: data.coachDrills.present
          ? data.coachDrills.value
          : this.coachDrills,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AssignedProgram(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('kind: $kind, ')
          ..write('sourceRef: $sourceRef, ')
          ..write('title: $title, ')
          ..write('startedOn: $startedOn, ')
          ..write('weeks: $weeks, ')
          ..write('sessionsPerWeek: $sessionsPerWeek, ')
          ..write('sessionsDone: $sessionsDone, ')
          ..write('finishedOn: $finishedOn, ')
          ..write('coachDrills: $coachDrills, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    kind,
    sourceRef,
    title,
    startedOn,
    weeks,
    sessionsPerWeek,
    sessionsDone,
    finishedOn,
    coachDrills,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AssignedProgram &&
          other.syncId == this.syncId &&
          other.changedAt == this.changedAt &&
          other.deleted == this.deleted &&
          other.id == this.id &&
          other.athleteId == this.athleteId &&
          other.kind == this.kind &&
          other.sourceRef == this.sourceRef &&
          other.title == this.title &&
          other.startedOn == this.startedOn &&
          other.weeks == this.weeks &&
          other.sessionsPerWeek == this.sessionsPerWeek &&
          other.sessionsDone == this.sessionsDone &&
          other.finishedOn == this.finishedOn &&
          other.coachDrills == this.coachDrills &&
          other.notes == this.notes);
}

class AssignedProgramsCompanion extends UpdateCompanion<AssignedProgram> {
  final Value<String> syncId;
  final Value<int> changedAt;
  final Value<bool> deleted;
  final Value<int> id;
  final Value<int> athleteId;
  final Value<String> kind;
  final Value<String> sourceRef;
  final Value<String> title;
  final Value<DateTime> startedOn;
  final Value<int> weeks;
  final Value<int> sessionsPerWeek;
  final Value<int> sessionsDone;
  final Value<DateTime?> finishedOn;
  final Value<String> coachDrills;
  final Value<String> notes;
  const AssignedProgramsCompanion({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    this.athleteId = const Value.absent(),
    this.kind = const Value.absent(),
    this.sourceRef = const Value.absent(),
    this.title = const Value.absent(),
    this.startedOn = const Value.absent(),
    this.weeks = const Value.absent(),
    this.sessionsPerWeek = const Value.absent(),
    this.sessionsDone = const Value.absent(),
    this.finishedOn = const Value.absent(),
    this.coachDrills = const Value.absent(),
    this.notes = const Value.absent(),
  });
  AssignedProgramsCompanion.insert({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    required int athleteId,
    required String kind,
    required String sourceRef,
    required String title,
    required DateTime startedOn,
    this.weeks = const Value.absent(),
    this.sessionsPerWeek = const Value.absent(),
    this.sessionsDone = const Value.absent(),
    this.finishedOn = const Value.absent(),
    this.coachDrills = const Value.absent(),
    this.notes = const Value.absent(),
  }) : athleteId = Value(athleteId),
       kind = Value(kind),
       sourceRef = Value(sourceRef),
       title = Value(title),
       startedOn = Value(startedOn);
  static Insertable<AssignedProgram> custom({
    Expression<String>? syncId,
    Expression<int>? changedAt,
    Expression<bool>? deleted,
    Expression<int>? id,
    Expression<int>? athleteId,
    Expression<String>? kind,
    Expression<String>? sourceRef,
    Expression<String>? title,
    Expression<DateTime>? startedOn,
    Expression<int>? weeks,
    Expression<int>? sessionsPerWeek,
    Expression<int>? sessionsDone,
    Expression<DateTime>? finishedOn,
    Expression<String>? coachDrills,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (syncId != null) 'sync_id': syncId,
      if (changedAt != null) 'changed_at': changedAt,
      if (deleted != null) 'deleted': deleted,
      if (id != null) 'id': id,
      if (athleteId != null) 'athlete_id': athleteId,
      if (kind != null) 'kind': kind,
      if (sourceRef != null) 'source_ref': sourceRef,
      if (title != null) 'title': title,
      if (startedOn != null) 'started_on': startedOn,
      if (weeks != null) 'weeks': weeks,
      if (sessionsPerWeek != null) 'sessions_per_week': sessionsPerWeek,
      if (sessionsDone != null) 'sessions_done': sessionsDone,
      if (finishedOn != null) 'finished_on': finishedOn,
      if (coachDrills != null) 'coach_drills': coachDrills,
      if (notes != null) 'notes': notes,
    });
  }

  AssignedProgramsCompanion copyWith({
    Value<String>? syncId,
    Value<int>? changedAt,
    Value<bool>? deleted,
    Value<int>? id,
    Value<int>? athleteId,
    Value<String>? kind,
    Value<String>? sourceRef,
    Value<String>? title,
    Value<DateTime>? startedOn,
    Value<int>? weeks,
    Value<int>? sessionsPerWeek,
    Value<int>? sessionsDone,
    Value<DateTime?>? finishedOn,
    Value<String>? coachDrills,
    Value<String>? notes,
  }) {
    return AssignedProgramsCompanion(
      syncId: syncId ?? this.syncId,
      changedAt: changedAt ?? this.changedAt,
      deleted: deleted ?? this.deleted,
      id: id ?? this.id,
      athleteId: athleteId ?? this.athleteId,
      kind: kind ?? this.kind,
      sourceRef: sourceRef ?? this.sourceRef,
      title: title ?? this.title,
      startedOn: startedOn ?? this.startedOn,
      weeks: weeks ?? this.weeks,
      sessionsPerWeek: sessionsPerWeek ?? this.sessionsPerWeek,
      sessionsDone: sessionsDone ?? this.sessionsDone,
      finishedOn: finishedOn ?? this.finishedOn,
      coachDrills: coachDrills ?? this.coachDrills,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (athleteId.present) {
      map['athlete_id'] = Variable<int>(athleteId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (sourceRef.present) {
      map['source_ref'] = Variable<String>(sourceRef.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (startedOn.present) {
      map['started_on'] = Variable<DateTime>(startedOn.value);
    }
    if (weeks.present) {
      map['weeks'] = Variable<int>(weeks.value);
    }
    if (sessionsPerWeek.present) {
      map['sessions_per_week'] = Variable<int>(sessionsPerWeek.value);
    }
    if (sessionsDone.present) {
      map['sessions_done'] = Variable<int>(sessionsDone.value);
    }
    if (finishedOn.present) {
      map['finished_on'] = Variable<DateTime>(finishedOn.value);
    }
    if (coachDrills.present) {
      map['coach_drills'] = Variable<String>(coachDrills.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AssignedProgramsCompanion(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('kind: $kind, ')
          ..write('sourceRef: $sourceRef, ')
          ..write('title: $title, ')
          ..write('startedOn: $startedOn, ')
          ..write('weeks: $weeks, ')
          ..write('sessionsPerWeek: $sessionsPerWeek, ')
          ..write('sessionsDone: $sessionsDone, ')
          ..write('finishedOn: $finishedOn, ')
          ..write('coachDrills: $coachDrills, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $GoalsTable extends Goals with TableInfo<$GoalsTable, Goal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: newSyncId,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: nowMs,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _athleteIdMeta = const VerificationMeta(
    'athleteId',
  );
  @override
  late final GeneratedColumn<int> athleteId = GeneratedColumn<int>(
    'athlete_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES athletes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _testIdMeta = const VerificationMeta('testId');
  @override
  late final GeneratedColumn<String> testId = GeneratedColumn<String>(
    'test_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetMeta = const VerificationMeta('target');
  @override
  late final GeneratedColumn<double> target = GeneratedColumn<double>(
    'target',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _setOnMeta = const VerificationMeta('setOn');
  @override
  late final GeneratedColumn<DateTime> setOn = GeneratedColumn<DateTime>(
    'set_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    testId,
    target,
    setOn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goals';
  @override
  VerificationContext validateIntegrity(
    Insertable<Goal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('athlete_id')) {
      context.handle(
        _athleteIdMeta,
        athleteId.isAcceptableOrUnknown(data['athlete_id']!, _athleteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_athleteIdMeta);
    }
    if (data.containsKey('test_id')) {
      context.handle(
        _testIdMeta,
        testId.isAcceptableOrUnknown(data['test_id']!, _testIdMeta),
      );
    } else if (isInserting) {
      context.missing(_testIdMeta);
    }
    if (data.containsKey('target')) {
      context.handle(
        _targetMeta,
        target.isAcceptableOrUnknown(data['target']!, _targetMeta),
      );
    } else if (isInserting) {
      context.missing(_targetMeta);
    }
    if (data.containsKey('set_on')) {
      context.handle(
        _setOnMeta,
        setOn.isAcceptableOrUnknown(data['set_on']!, _setOnMeta),
      );
    } else if (isInserting) {
      context.missing(_setOnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Goal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Goal(
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      athleteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}athlete_id'],
      )!,
      testId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}test_id'],
      )!,
      target: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target'],
      )!,
      setOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}set_on'],
      )!,
    );
  }

  @override
  $GoalsTable createAlias(String alias) {
    return $GoalsTable(attachedDatabase, alias);
  }
}

class Goal extends DataClass implements Insertable<Goal> {
  /// Same id on every device. See [newSyncId].
  final String syncId;

  /// When this record last changed, in milliseconds. The newest change wins.
  final int changedAt;

  /// Deleted records are kept (hidden) so the delete can reach other devices.
  final bool deleted;
  final int id;
  final int athleteId;
  final String testId;
  final double target;
  final DateTime setOn;
  const Goal({
    required this.syncId,
    required this.changedAt,
    required this.deleted,
    required this.id,
    required this.athleteId,
    required this.testId,
    required this.target,
    required this.setOn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_id'] = Variable<String>(syncId);
    map['changed_at'] = Variable<int>(changedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['id'] = Variable<int>(id);
    map['athlete_id'] = Variable<int>(athleteId);
    map['test_id'] = Variable<String>(testId);
    map['target'] = Variable<double>(target);
    map['set_on'] = Variable<DateTime>(setOn);
    return map;
  }

  GoalsCompanion toCompanion(bool nullToAbsent) {
    return GoalsCompanion(
      syncId: Value(syncId),
      changedAt: Value(changedAt),
      deleted: Value(deleted),
      id: Value(id),
      athleteId: Value(athleteId),
      testId: Value(testId),
      target: Value(target),
      setOn: Value(setOn),
    );
  }

  factory Goal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Goal(
      syncId: serializer.fromJson<String>(json['syncId']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      id: serializer.fromJson<int>(json['id']),
      athleteId: serializer.fromJson<int>(json['athleteId']),
      testId: serializer.fromJson<String>(json['testId']),
      target: serializer.fromJson<double>(json['target']),
      setOn: serializer.fromJson<DateTime>(json['setOn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncId': serializer.toJson<String>(syncId),
      'changedAt': serializer.toJson<int>(changedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'id': serializer.toJson<int>(id),
      'athleteId': serializer.toJson<int>(athleteId),
      'testId': serializer.toJson<String>(testId),
      'target': serializer.toJson<double>(target),
      'setOn': serializer.toJson<DateTime>(setOn),
    };
  }

  Goal copyWith({
    String? syncId,
    int? changedAt,
    bool? deleted,
    int? id,
    int? athleteId,
    String? testId,
    double? target,
    DateTime? setOn,
  }) => Goal(
    syncId: syncId ?? this.syncId,
    changedAt: changedAt ?? this.changedAt,
    deleted: deleted ?? this.deleted,
    id: id ?? this.id,
    athleteId: athleteId ?? this.athleteId,
    testId: testId ?? this.testId,
    target: target ?? this.target,
    setOn: setOn ?? this.setOn,
  );
  Goal copyWithCompanion(GoalsCompanion data) {
    return Goal(
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      id: data.id.present ? data.id.value : this.id,
      athleteId: data.athleteId.present ? data.athleteId.value : this.athleteId,
      testId: data.testId.present ? data.testId.value : this.testId,
      target: data.target.present ? data.target.value : this.target,
      setOn: data.setOn.present ? data.setOn.value : this.setOn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Goal(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('testId: $testId, ')
          ..write('target: $target, ')
          ..write('setOn: $setOn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    testId,
    target,
    setOn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Goal &&
          other.syncId == this.syncId &&
          other.changedAt == this.changedAt &&
          other.deleted == this.deleted &&
          other.id == this.id &&
          other.athleteId == this.athleteId &&
          other.testId == this.testId &&
          other.target == this.target &&
          other.setOn == this.setOn);
}

class GoalsCompanion extends UpdateCompanion<Goal> {
  final Value<String> syncId;
  final Value<int> changedAt;
  final Value<bool> deleted;
  final Value<int> id;
  final Value<int> athleteId;
  final Value<String> testId;
  final Value<double> target;
  final Value<DateTime> setOn;
  const GoalsCompanion({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    this.athleteId = const Value.absent(),
    this.testId = const Value.absent(),
    this.target = const Value.absent(),
    this.setOn = const Value.absent(),
  });
  GoalsCompanion.insert({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    required int athleteId,
    required String testId,
    required double target,
    required DateTime setOn,
  }) : athleteId = Value(athleteId),
       testId = Value(testId),
       target = Value(target),
       setOn = Value(setOn);
  static Insertable<Goal> custom({
    Expression<String>? syncId,
    Expression<int>? changedAt,
    Expression<bool>? deleted,
    Expression<int>? id,
    Expression<int>? athleteId,
    Expression<String>? testId,
    Expression<double>? target,
    Expression<DateTime>? setOn,
  }) {
    return RawValuesInsertable({
      if (syncId != null) 'sync_id': syncId,
      if (changedAt != null) 'changed_at': changedAt,
      if (deleted != null) 'deleted': deleted,
      if (id != null) 'id': id,
      if (athleteId != null) 'athlete_id': athleteId,
      if (testId != null) 'test_id': testId,
      if (target != null) 'target': target,
      if (setOn != null) 'set_on': setOn,
    });
  }

  GoalsCompanion copyWith({
    Value<String>? syncId,
    Value<int>? changedAt,
    Value<bool>? deleted,
    Value<int>? id,
    Value<int>? athleteId,
    Value<String>? testId,
    Value<double>? target,
    Value<DateTime>? setOn,
  }) {
    return GoalsCompanion(
      syncId: syncId ?? this.syncId,
      changedAt: changedAt ?? this.changedAt,
      deleted: deleted ?? this.deleted,
      id: id ?? this.id,
      athleteId: athleteId ?? this.athleteId,
      testId: testId ?? this.testId,
      target: target ?? this.target,
      setOn: setOn ?? this.setOn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (athleteId.present) {
      map['athlete_id'] = Variable<int>(athleteId.value);
    }
    if (testId.present) {
      map['test_id'] = Variable<String>(testId.value);
    }
    if (target.present) {
      map['target'] = Variable<double>(target.value);
    }
    if (setOn.present) {
      map['set_on'] = Variable<DateTime>(setOn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalsCompanion(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('testId: $testId, ')
          ..write('target: $target, ')
          ..write('setOn: $setOn')
          ..write(')'))
        .toString();
  }
}

class $AthletePhotosTable extends AthletePhotos
    with TableInfo<$AthletePhotosTable, AthletePhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AthletePhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: newSyncId,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: nowMs,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _athleteIdMeta = const VerificationMeta(
    'athleteId',
  );
  @override
  late final GeneratedColumn<int> athleteId = GeneratedColumn<int>(
    'athlete_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES athletes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _jpegBase64Meta = const VerificationMeta(
    'jpegBase64',
  );
  @override
  late final GeneratedColumn<String> jpegBase64 = GeneratedColumn<String>(
    'jpeg_base64',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    syncId,
    changedAt,
    deleted,
    id,
    athleteId,
    jpegBase64,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'athlete_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<AthletePhoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('athlete_id')) {
      context.handle(
        _athleteIdMeta,
        athleteId.isAcceptableOrUnknown(data['athlete_id']!, _athleteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_athleteIdMeta);
    }
    if (data.containsKey('jpeg_base64')) {
      context.handle(
        _jpegBase64Meta,
        jpegBase64.isAcceptableOrUnknown(data['jpeg_base64']!, _jpegBase64Meta),
      );
    } else if (isInserting) {
      context.missing(_jpegBase64Meta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AthletePhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AthletePhoto(
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      athleteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}athlete_id'],
      )!,
      jpegBase64: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jpeg_base64'],
      )!,
    );
  }

  @override
  $AthletePhotosTable createAlias(String alias) {
    return $AthletePhotosTable(attachedDatabase, alias);
  }
}

class AthletePhoto extends DataClass implements Insertable<AthletePhoto> {
  /// Same id on every device. See [newSyncId].
  final String syncId;

  /// When this record last changed, in milliseconds. The newest change wins.
  final int changedAt;

  /// Deleted records are kept (hidden) so the delete can reach other devices.
  final bool deleted;
  final int id;
  final int athleteId;
  final String jpegBase64;
  const AthletePhoto({
    required this.syncId,
    required this.changedAt,
    required this.deleted,
    required this.id,
    required this.athleteId,
    required this.jpegBase64,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_id'] = Variable<String>(syncId);
    map['changed_at'] = Variable<int>(changedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['id'] = Variable<int>(id);
    map['athlete_id'] = Variable<int>(athleteId);
    map['jpeg_base64'] = Variable<String>(jpegBase64);
    return map;
  }

  AthletePhotosCompanion toCompanion(bool nullToAbsent) {
    return AthletePhotosCompanion(
      syncId: Value(syncId),
      changedAt: Value(changedAt),
      deleted: Value(deleted),
      id: Value(id),
      athleteId: Value(athleteId),
      jpegBase64: Value(jpegBase64),
    );
  }

  factory AthletePhoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AthletePhoto(
      syncId: serializer.fromJson<String>(json['syncId']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      id: serializer.fromJson<int>(json['id']),
      athleteId: serializer.fromJson<int>(json['athleteId']),
      jpegBase64: serializer.fromJson<String>(json['jpegBase64']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncId': serializer.toJson<String>(syncId),
      'changedAt': serializer.toJson<int>(changedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'id': serializer.toJson<int>(id),
      'athleteId': serializer.toJson<int>(athleteId),
      'jpegBase64': serializer.toJson<String>(jpegBase64),
    };
  }

  AthletePhoto copyWith({
    String? syncId,
    int? changedAt,
    bool? deleted,
    int? id,
    int? athleteId,
    String? jpegBase64,
  }) => AthletePhoto(
    syncId: syncId ?? this.syncId,
    changedAt: changedAt ?? this.changedAt,
    deleted: deleted ?? this.deleted,
    id: id ?? this.id,
    athleteId: athleteId ?? this.athleteId,
    jpegBase64: jpegBase64 ?? this.jpegBase64,
  );
  AthletePhoto copyWithCompanion(AthletePhotosCompanion data) {
    return AthletePhoto(
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      id: data.id.present ? data.id.value : this.id,
      athleteId: data.athleteId.present ? data.athleteId.value : this.athleteId,
      jpegBase64: data.jpegBase64.present
          ? data.jpegBase64.value
          : this.jpegBase64,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AthletePhoto(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('jpegBase64: $jpegBase64')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(syncId, changedAt, deleted, id, athleteId, jpegBase64);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AthletePhoto &&
          other.syncId == this.syncId &&
          other.changedAt == this.changedAt &&
          other.deleted == this.deleted &&
          other.id == this.id &&
          other.athleteId == this.athleteId &&
          other.jpegBase64 == this.jpegBase64);
}

class AthletePhotosCompanion extends UpdateCompanion<AthletePhoto> {
  final Value<String> syncId;
  final Value<int> changedAt;
  final Value<bool> deleted;
  final Value<int> id;
  final Value<int> athleteId;
  final Value<String> jpegBase64;
  const AthletePhotosCompanion({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    this.athleteId = const Value.absent(),
    this.jpegBase64 = const Value.absent(),
  });
  AthletePhotosCompanion.insert({
    this.syncId = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.id = const Value.absent(),
    required int athleteId,
    required String jpegBase64,
  }) : athleteId = Value(athleteId),
       jpegBase64 = Value(jpegBase64);
  static Insertable<AthletePhoto> custom({
    Expression<String>? syncId,
    Expression<int>? changedAt,
    Expression<bool>? deleted,
    Expression<int>? id,
    Expression<int>? athleteId,
    Expression<String>? jpegBase64,
  }) {
    return RawValuesInsertable({
      if (syncId != null) 'sync_id': syncId,
      if (changedAt != null) 'changed_at': changedAt,
      if (deleted != null) 'deleted': deleted,
      if (id != null) 'id': id,
      if (athleteId != null) 'athlete_id': athleteId,
      if (jpegBase64 != null) 'jpeg_base64': jpegBase64,
    });
  }

  AthletePhotosCompanion copyWith({
    Value<String>? syncId,
    Value<int>? changedAt,
    Value<bool>? deleted,
    Value<int>? id,
    Value<int>? athleteId,
    Value<String>? jpegBase64,
  }) {
    return AthletePhotosCompanion(
      syncId: syncId ?? this.syncId,
      changedAt: changedAt ?? this.changedAt,
      deleted: deleted ?? this.deleted,
      id: id ?? this.id,
      athleteId: athleteId ?? this.athleteId,
      jpegBase64: jpegBase64 ?? this.jpegBase64,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (athleteId.present) {
      map['athlete_id'] = Variable<int>(athleteId.value);
    }
    if (jpegBase64.present) {
      map['jpeg_base64'] = Variable<String>(jpegBase64.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AthletePhotosCompanion(')
          ..write('syncId: $syncId, ')
          ..write('changedAt: $changedAt, ')
          ..write('deleted: $deleted, ')
          ..write('id: $id, ')
          ..write('athleteId: $athleteId, ')
          ..write('jpegBase64: $jpegBase64')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $AthletesTable athletes = $AthletesTable(this);
  late final $TestResultsTable testResults = $TestResultsTable(this);
  late final $FmsScreensTable fmsScreens = $FmsScreensTable(this);
  late final $InjuriesTable injuries = $InjuriesTable(this);
  late final $CoachNotesTable coachNotes = $CoachNotesTable(this);
  late final $SkillGradesTable skillGrades = $SkillGradesTable(this);
  late final $ClientContactsTable clientContacts = $ClientContactsTable(this);
  late final $FollowUpsTable followUps = $FollowUpsTable(this);
  late final $ContactLogsTable contactLogs = $ContactLogsTable(this);
  late final $AssignedProgramsTable assignedPrograms = $AssignedProgramsTable(
    this,
  );
  late final $GoalsTable goals = $GoalsTable(this);
  late final $AthletePhotosTable athletePhotos = $AthletePhotosTable(this);
  late final Index athletesSyncId = Index(
    'athletes_sync_id',
    'CREATE UNIQUE INDEX athletes_sync_id ON athletes (sync_id)',
  );
  late final Index testResultsSyncId = Index(
    'test_results_sync_id',
    'CREATE UNIQUE INDEX test_results_sync_id ON test_results (sync_id)',
  );
  late final Index fmsScreensSyncId = Index(
    'fms_screens_sync_id',
    'CREATE UNIQUE INDEX fms_screens_sync_id ON fms_screens (sync_id)',
  );
  late final Index injuriesSyncId = Index(
    'injuries_sync_id',
    'CREATE UNIQUE INDEX injuries_sync_id ON injuries (sync_id)',
  );
  late final Index coachNotesSyncId = Index(
    'coach_notes_sync_id',
    'CREATE UNIQUE INDEX coach_notes_sync_id ON coach_notes (sync_id)',
  );
  late final Index skillGradesSyncId = Index(
    'skill_grades_sync_id',
    'CREATE UNIQUE INDEX skill_grades_sync_id ON skill_grades (sync_id)',
  );
  late final Index skillGradesSession = Index(
    'skill_grades_session',
    'CREATE INDEX skill_grades_session ON skill_grades (session_id)',
  );
  late final Index clientContactsSyncId = Index(
    'client_contacts_sync_id',
    'CREATE UNIQUE INDEX client_contacts_sync_id ON client_contacts (sync_id)',
  );
  late final Index followUpsSyncId = Index(
    'follow_ups_sync_id',
    'CREATE UNIQUE INDEX follow_ups_sync_id ON follow_ups (sync_id)',
  );
  late final Index contactLogsSyncId = Index(
    'contact_logs_sync_id',
    'CREATE UNIQUE INDEX contact_logs_sync_id ON contact_logs (sync_id)',
  );
  late final Index assignedProgramsSyncId = Index(
    'assigned_programs_sync_id',
    'CREATE UNIQUE INDEX assigned_programs_sync_id ON assigned_programs (sync_id)',
  );
  late final Index goalsSyncId = Index(
    'goals_sync_id',
    'CREATE UNIQUE INDEX goals_sync_id ON goals (sync_id)',
  );
  late final Index athletePhotosSyncId = Index(
    'athlete_photos_sync_id',
    'CREATE UNIQUE INDEX athlete_photos_sync_id ON athlete_photos (sync_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    appSettings,
    athletes,
    testResults,
    fmsScreens,
    injuries,
    coachNotes,
    skillGrades,
    clientContacts,
    followUps,
    contactLogs,
    assignedPrograms,
    goals,
    athletePhotos,
    athletesSyncId,
    testResultsSyncId,
    fmsScreensSyncId,
    injuriesSyncId,
    coachNotesSyncId,
    skillGradesSyncId,
    skillGradesSession,
    clientContactsSyncId,
    followUpsSyncId,
    contactLogsSyncId,
    assignedProgramsSyncId,
    goalsSyncId,
    athletePhotosSyncId,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'athletes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('test_results', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'athletes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('fms_screens', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'athletes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('injuries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'athletes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('coach_notes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'athletes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('skill_grades', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'athletes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('client_contacts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'athletes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('follow_ups', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'athletes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('contact_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'athletes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('assigned_programs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'athletes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('goals', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'athletes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('athlete_photos', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => AppSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSetting>(table),
                  BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$AthletesTableCreateCompanionBuilder = AthletesCompanion Function({
  Value<String> syncId,
  Value<int> changedAt,
  Value<bool> deleted,
  Value<int> id,
  required String firstName,
  required String lastName,
  Value<DateTime?> birthDate,
  Value<String> sportId,
  Value<String> positions,
  Value<String?> bats,
  Value<String?> throws,
  Value<String> team,
  Value<String> school,
  Value<String> phone,
  Value<String> email,
  Value<String> guardianName,
  Value<String> guardianPhone,
  Value<String> guardianEmail,
  Value<String> notes,
  Value<String?> sex,
  Value<String?> clientStatus,
  Value<bool> archived,
  Value<DateTime> createdAt,
});
typedef $$AthletesTableUpdateCompanionBuilder = AthletesCompanion Function({
  Value<String> syncId,
  Value<int> changedAt,
  Value<bool> deleted,
  Value<int> id,
  Value<String> firstName,
  Value<String> lastName,
  Value<DateTime?> birthDate,
  Value<String> sportId,
  Value<String> positions,
  Value<String?> bats,
  Value<String?> throws,
  Value<String> team,
  Value<String> school,
  Value<String> phone,
  Value<String> email,
  Value<String> guardianName,
  Value<String> guardianPhone,
  Value<String> guardianEmail,
  Value<String> notes,
  Value<String?> sex,
  Value<String?> clientStatus,
  Value<bool> archived,
  Value<DateTime> createdAt,
});

final class $$AthletesTableReferences
    extends BaseReferences<_$AppDatabase, $AthletesTable, Athlete> {
  $$AthletesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TestResultsTable, List<TestResult>>
  _testResultsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.testResults,
    aliasName: 'athletes__id__test_results__athlete_id',
  );

  $$TestResultsTableProcessedTableManager get testResultsRefs {
    final manager = $$TestResultsTableTableManager(
      $_db,
      $_db.testResults,
    ).filter((f) => f.athleteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_testResultsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FmsScreensTable, List<FmsScreen>>
  _fmsScreensRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.fmsScreens,
    aliasName: 'athletes__id__fms_screens__athlete_id',
  );

  $$FmsScreensTableProcessedTableManager get fmsScreensRefs {
    final manager = $$FmsScreensTableTableManager(
      $_db,
      $_db.fmsScreens,
    ).filter((f) => f.athleteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_fmsScreensRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InjuriesTable, List<Injury>> _injuriesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.injuries,
    aliasName: 'athletes__id__injuries__athlete_id',
  );

  $$InjuriesTableProcessedTableManager get injuriesRefs {
    final manager = $$InjuriesTableTableManager(
      $_db,
      $_db.injuries,
    ).filter((f) => f.athleteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_injuriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CoachNotesTable, List<CoachNote>>
  _coachNotesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.coachNotes,
    aliasName: 'athletes__id__coach_notes__athlete_id',
  );

  $$CoachNotesTableProcessedTableManager get coachNotesRefs {
    final manager = $$CoachNotesTableTableManager(
      $_db,
      $_db.coachNotes,
    ).filter((f) => f.athleteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_coachNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SkillGradesTable, List<SkillGrade>>
  _skillGradesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.skillGrades,
    aliasName: 'athletes__id__skill_grades__athlete_id',
  );

  $$SkillGradesTableProcessedTableManager get skillGradesRefs {
    final manager = $$SkillGradesTableTableManager(
      $_db,
      $_db.skillGrades,
    ).filter((f) => f.athleteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_skillGradesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ClientContactsTable, List<ClientContact>>
  _clientContactsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.clientContacts,
    aliasName: 'athletes__id__client_contacts__athlete_id',
  );

  $$ClientContactsTableProcessedTableManager get clientContactsRefs {
    final manager = $$ClientContactsTableTableManager(
      $_db,
      $_db.clientContacts,
    ).filter((f) => f.athleteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_clientContactsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FollowUpsTable, List<FollowUp>>
  _followUpsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.followUps,
    aliasName: 'athletes__id__follow_ups__athlete_id',
  );

  $$FollowUpsTableProcessedTableManager get followUpsRefs {
    final manager = $$FollowUpsTableTableManager(
      $_db,
      $_db.followUps,
    ).filter((f) => f.athleteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_followUpsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ContactLogsTable, List<ContactLog>>
  _contactLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.contactLogs,
    aliasName: 'athletes__id__contact_logs__athlete_id',
  );

  $$ContactLogsTableProcessedTableManager get contactLogsRefs {
    final manager = $$ContactLogsTableTableManager(
      $_db,
      $_db.contactLogs,
    ).filter((f) => f.athleteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_contactLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AssignedProgramsTable, List<AssignedProgram>>
  _assignedProgramsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.assignedPrograms,
    aliasName: 'athletes__id__assigned_programs__athlete_id',
  );

  $$AssignedProgramsTableProcessedTableManager get assignedProgramsRefs {
    final manager = $$AssignedProgramsTableTableManager(
      $_db,
      $_db.assignedPrograms,
    ).filter((f) => f.athleteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _assignedProgramsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GoalsTable, List<Goal>> _goalsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.goals,
    aliasName: 'athletes__id__goals__athlete_id',
  );

  $$GoalsTableProcessedTableManager get goalsRefs {
    final manager = $$GoalsTableTableManager(
      $_db,
      $_db.goals,
    ).filter((f) => f.athleteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_goalsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AthletePhotosTable, List<AthletePhoto>>
  _athletePhotosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.athletePhotos,
    aliasName: 'athletes__id__athlete_photos__athlete_id',
  );

  $$AthletePhotosTableProcessedTableManager get athletePhotosRefs {
    final manager = $$AthletePhotosTableTableManager(
      $_db,
      $_db.athletePhotos,
    ).filter((f) => f.athleteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_athletePhotosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AthletesTableFilterComposer
    extends Composer<_$AppDatabase, $AthletesTable> {
  $$AthletesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sportId => $composableBuilder(
    column: $table.sportId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get positions => $composableBuilder(
    column: $table.positions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bats => $composableBuilder(
    column: $table.bats,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get throws => $composableBuilder(
    column: $table.throws,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get team => $composableBuilder(
    column: $table.team,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get school => $composableBuilder(
    column: $table.school,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get guardianName => $composableBuilder(
    column: $table.guardianName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get guardianPhone => $composableBuilder(
    column: $table.guardianPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get guardianEmail => $composableBuilder(
    column: $table.guardianEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientStatus => $composableBuilder(
    column: $table.clientStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> testResultsRefs(
    Expression<bool> Function($$TestResultsTableFilterComposer f) f,
  ) {
    final $$TestResultsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.testResults,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TestResultsTableFilterComposer(
            $db: $db,
            $table: $db.testResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> fmsScreensRefs(
    Expression<bool> Function($$FmsScreensTableFilterComposer f) f,
  ) {
    final $$FmsScreensTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fmsScreens,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FmsScreensTableFilterComposer(
            $db: $db,
            $table: $db.fmsScreens,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> injuriesRefs(
    Expression<bool> Function($$InjuriesTableFilterComposer f) f,
  ) {
    final $$InjuriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.injuries,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InjuriesTableFilterComposer(
            $db: $db,
            $table: $db.injuries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> coachNotesRefs(
    Expression<bool> Function($$CoachNotesTableFilterComposer f) f,
  ) {
    final $$CoachNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.coachNotes,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CoachNotesTableFilterComposer(
            $db: $db,
            $table: $db.coachNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> skillGradesRefs(
    Expression<bool> Function($$SkillGradesTableFilterComposer f) f,
  ) {
    final $$SkillGradesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.skillGrades,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SkillGradesTableFilterComposer(
            $db: $db,
            $table: $db.skillGrades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> clientContactsRefs(
    Expression<bool> Function($$ClientContactsTableFilterComposer f) f,
  ) {
    final $$ClientContactsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.clientContacts,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientContactsTableFilterComposer(
            $db: $db,
            $table: $db.clientContacts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> followUpsRefs(
    Expression<bool> Function($$FollowUpsTableFilterComposer f) f,
  ) {
    final $$FollowUpsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.followUps,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FollowUpsTableFilterComposer(
            $db: $db,
            $table: $db.followUps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> contactLogsRefs(
    Expression<bool> Function($$ContactLogsTableFilterComposer f) f,
  ) {
    final $$ContactLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contactLogs,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContactLogsTableFilterComposer(
            $db: $db,
            $table: $db.contactLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> assignedProgramsRefs(
    Expression<bool> Function($$AssignedProgramsTableFilterComposer f) f,
  ) {
    final $$AssignedProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.assignedPrograms,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AssignedProgramsTableFilterComposer(
            $db: $db,
            $table: $db.assignedPrograms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> goalsRefs(
    Expression<bool> Function($$GoalsTableFilterComposer f) f,
  ) {
    final $$GoalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.goals,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableFilterComposer(
            $db: $db,
            $table: $db.goals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> athletePhotosRefs(
    Expression<bool> Function($$AthletePhotosTableFilterComposer f) f,
  ) {
    final $$AthletePhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.athletePhotos,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletePhotosTableFilterComposer(
            $db: $db,
            $table: $db.athletePhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AthletesTableOrderingComposer
    extends Composer<_$AppDatabase, $AthletesTable> {
  $$AthletesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sportId => $composableBuilder(
    column: $table.sportId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get positions => $composableBuilder(
    column: $table.positions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bats => $composableBuilder(
    column: $table.bats,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get throws => $composableBuilder(
    column: $table.throws,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get team => $composableBuilder(
    column: $table.team,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get school => $composableBuilder(
    column: $table.school,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get guardianName => $composableBuilder(
    column: $table.guardianName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get guardianPhone => $composableBuilder(
    column: $table.guardianPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get guardianEmail => $composableBuilder(
    column: $table.guardianEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientStatus => $composableBuilder(
    column: $table.clientStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AthletesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AthletesTable> {
  $$AthletesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<int> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<DateTime> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<String> get sportId =>
      $composableBuilder(column: $table.sportId, builder: (column) => column);

  GeneratedColumn<String> get positions =>
      $composableBuilder(column: $table.positions, builder: (column) => column);

  GeneratedColumn<String> get bats =>
      $composableBuilder(column: $table.bats, builder: (column) => column);

  GeneratedColumn<String> get throws =>
      $composableBuilder(column: $table.throws, builder: (column) => column);

  GeneratedColumn<String> get team =>
      $composableBuilder(column: $table.team, builder: (column) => column);

  GeneratedColumn<String> get school =>
      $composableBuilder(column: $table.school, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get guardianName => $composableBuilder(
    column: $table.guardianName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get guardianPhone => $composableBuilder(
    column: $table.guardianPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get guardianEmail => $composableBuilder(
    column: $table.guardianEmail,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get sex =>
      $composableBuilder(column: $table.sex, builder: (column) => column);

  GeneratedColumn<String> get clientStatus => $composableBuilder(
    column: $table.clientStatus,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> testResultsRefs<T extends Object>(
    Expression<T> Function($$TestResultsTableAnnotationComposer a) f,
  ) {
    final $$TestResultsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.testResults,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TestResultsTableAnnotationComposer(
            $db: $db,
            $table: $db.testResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> fmsScreensRefs<T extends Object>(
    Expression<T> Function($$FmsScreensTableAnnotationComposer a) f,
  ) {
    final $$FmsScreensTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fmsScreens,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FmsScreensTableAnnotationComposer(
            $db: $db,
            $table: $db.fmsScreens,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> injuriesRefs<T extends Object>(
    Expression<T> Function($$InjuriesTableAnnotationComposer a) f,
  ) {
    final $$InjuriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.injuries,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InjuriesTableAnnotationComposer(
            $db: $db,
            $table: $db.injuries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> coachNotesRefs<T extends Object>(
    Expression<T> Function($$CoachNotesTableAnnotationComposer a) f,
  ) {
    final $$CoachNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.coachNotes,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CoachNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.coachNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> skillGradesRefs<T extends Object>(
    Expression<T> Function($$SkillGradesTableAnnotationComposer a) f,
  ) {
    final $$SkillGradesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.skillGrades,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SkillGradesTableAnnotationComposer(
            $db: $db,
            $table: $db.skillGrades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> clientContactsRefs<T extends Object>(
    Expression<T> Function($$ClientContactsTableAnnotationComposer a) f,
  ) {
    final $$ClientContactsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.clientContacts,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientContactsTableAnnotationComposer(
            $db: $db,
            $table: $db.clientContacts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> followUpsRefs<T extends Object>(
    Expression<T> Function($$FollowUpsTableAnnotationComposer a) f,
  ) {
    final $$FollowUpsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.followUps,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FollowUpsTableAnnotationComposer(
            $db: $db,
            $table: $db.followUps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> contactLogsRefs<T extends Object>(
    Expression<T> Function($$ContactLogsTableAnnotationComposer a) f,
  ) {
    final $$ContactLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contactLogs,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContactLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.contactLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> assignedProgramsRefs<T extends Object>(
    Expression<T> Function($$AssignedProgramsTableAnnotationComposer a) f,
  ) {
    final $$AssignedProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.assignedPrograms,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AssignedProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.assignedPrograms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> goalsRefs<T extends Object>(
    Expression<T> Function($$GoalsTableAnnotationComposer a) f,
  ) {
    final $$GoalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.goals,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableAnnotationComposer(
            $db: $db,
            $table: $db.goals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> athletePhotosRefs<T extends Object>(
    Expression<T> Function($$AthletePhotosTableAnnotationComposer a) f,
  ) {
    final $$AthletePhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.athletePhotos,
      getReferencedColumn: (t) => t.athleteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletePhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.athletePhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AthletesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AthletesTable,
          Athlete,
          $$AthletesTableFilterComposer,
          $$AthletesTableOrderingComposer,
          $$AthletesTableAnnotationComposer,
          $$AthletesTableCreateCompanionBuilder,
          $$AthletesTableUpdateCompanionBuilder,
          (Athlete, $$AthletesTableReferences),
          Athlete,
          PrefetchHooks Function({
            bool testResultsRefs,
            bool fmsScreensRefs,
            bool injuriesRefs,
            bool coachNotesRefs,
            bool skillGradesRefs,
            bool clientContactsRefs,
            bool followUpsRefs,
            bool contactLogsRefs,
            bool assignedProgramsRefs,
            bool goalsRefs,
            bool athletePhotosRefs,
          })
        > {
  $$AthletesTableTableManager(_$AppDatabase db, $AthletesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AthletesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AthletesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AthletesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String> firstName = const Value.absent(),
                Value<String> lastName = const Value.absent(),
                Value<DateTime?> birthDate = const Value.absent(),
                Value<String> sportId = const Value.absent(),
                Value<String> positions = const Value.absent(),
                Value<String?> bats = const Value.absent(),
                Value<String?> throws = const Value.absent(),
                Value<String> team = const Value.absent(),
                Value<String> school = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> guardianName = const Value.absent(),
                Value<String> guardianPhone = const Value.absent(),
                Value<String> guardianEmail = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String?> sex = const Value.absent(),
                Value<String?> clientStatus = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AthletesCompanion(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                firstName: firstName,
                lastName: lastName,
                birthDate: birthDate,
                sportId: sportId,
                positions: positions,
                bats: bats,
                throws: throws,
                team: team,
                school: school,
                phone: phone,
                email: email,
                guardianName: guardianName,
                guardianPhone: guardianPhone,
                guardianEmail: guardianEmail,
                notes: notes,
                sex: sex,
                clientStatus: clientStatus,
                archived: archived,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                required String firstName,
                required String lastName,
                Value<DateTime?> birthDate = const Value.absent(),
                Value<String> sportId = const Value.absent(),
                Value<String> positions = const Value.absent(),
                Value<String?> bats = const Value.absent(),
                Value<String?> throws = const Value.absent(),
                Value<String> team = const Value.absent(),
                Value<String> school = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> guardianName = const Value.absent(),
                Value<String> guardianPhone = const Value.absent(),
                Value<String> guardianEmail = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String?> sex = const Value.absent(),
                Value<String?> clientStatus = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AthletesCompanion.insert(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                firstName: firstName,
                lastName: lastName,
                birthDate: birthDate,
                sportId: sportId,
                positions: positions,
                bats: bats,
                throws: throws,
                team: team,
                school: school,
                phone: phone,
                email: email,
                guardianName: guardianName,
                guardianPhone: guardianPhone,
                guardianEmail: guardianEmail,
                notes: notes,
                sex: sex,
                clientStatus: clientStatus,
                archived: archived,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AthletesTable, Athlete>(table),
                  $$AthletesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                testResultsRefs = false,
                fmsScreensRefs = false,
                injuriesRefs = false,
                coachNotesRefs = false,
                skillGradesRefs = false,
                clientContactsRefs = false,
                followUpsRefs = false,
                contactLogsRefs = false,
                assignedProgramsRefs = false,
                goalsRefs = false,
                athletePhotosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (testResultsRefs) db.testResults,
                    if (fmsScreensRefs) db.fmsScreens,
                    if (injuriesRefs) db.injuries,
                    if (coachNotesRefs) db.coachNotes,
                    if (skillGradesRefs) db.skillGrades,
                    if (clientContactsRefs) db.clientContacts,
                    if (followUpsRefs) db.followUps,
                    if (contactLogsRefs) db.contactLogs,
                    if (assignedProgramsRefs) db.assignedPrograms,
                    if (goalsRefs) db.goals,
                    if (athletePhotosRefs) db.athletePhotos,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (testResultsRefs)
                        await $_getPrefetchedDataByColumns<
                          Athlete,
                          $AthletesTable,
                          TestResult,
                          $TestResultsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AthletesTableReferences
                              ._testResultsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AthletesTableReferences(
                                db,
                                table,
                                p0,
                              ).testResultsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'athlete_id',
                          typedResults: items,
                        ),
                      if (fmsScreensRefs)
                        await $_getPrefetchedDataByColumns<
                          Athlete,
                          $AthletesTable,
                          FmsScreen,
                          $FmsScreensTable
                        >(
                          currentTable: table,
                          referencedTable: $$AthletesTableReferences
                              ._fmsScreensRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AthletesTableReferences(
                                db,
                                table,
                                p0,
                              ).fmsScreensRefs,
                          currentColumn: 'id',
                          referencedColumn: 'athlete_id',
                          typedResults: items,
                        ),
                      if (injuriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Athlete,
                          $AthletesTable,
                          Injury,
                          $InjuriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$AthletesTableReferences
                              ._injuriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AthletesTableReferences(
                                db,
                                table,
                                p0,
                              ).injuriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'athlete_id',
                          typedResults: items,
                        ),
                      if (coachNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          Athlete,
                          $AthletesTable,
                          CoachNote,
                          $CoachNotesTable
                        >(
                          currentTable: table,
                          referencedTable: $$AthletesTableReferences
                              ._coachNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AthletesTableReferences(
                                db,
                                table,
                                p0,
                              ).coachNotesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'athlete_id',
                          typedResults: items,
                        ),
                      if (skillGradesRefs)
                        await $_getPrefetchedDataByColumns<
                          Athlete,
                          $AthletesTable,
                          SkillGrade,
                          $SkillGradesTable
                        >(
                          currentTable: table,
                          referencedTable: $$AthletesTableReferences
                              ._skillGradesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AthletesTableReferences(
                                db,
                                table,
                                p0,
                              ).skillGradesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'athlete_id',
                          typedResults: items,
                        ),
                      if (clientContactsRefs)
                        await $_getPrefetchedDataByColumns<
                          Athlete,
                          $AthletesTable,
                          ClientContact,
                          $ClientContactsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AthletesTableReferences
                              ._clientContactsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AthletesTableReferences(
                                db,
                                table,
                                p0,
                              ).clientContactsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'athlete_id',
                          typedResults: items,
                        ),
                      if (followUpsRefs)
                        await $_getPrefetchedDataByColumns<
                          Athlete,
                          $AthletesTable,
                          FollowUp,
                          $FollowUpsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AthletesTableReferences
                              ._followUpsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AthletesTableReferences(
                                db,
                                table,
                                p0,
                              ).followUpsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'athlete_id',
                          typedResults: items,
                        ),
                      if (contactLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          Athlete,
                          $AthletesTable,
                          ContactLog,
                          $ContactLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AthletesTableReferences
                              ._contactLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AthletesTableReferences(
                                db,
                                table,
                                p0,
                              ).contactLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'athlete_id',
                          typedResults: items,
                        ),
                      if (assignedProgramsRefs)
                        await $_getPrefetchedDataByColumns<
                          Athlete,
                          $AthletesTable,
                          AssignedProgram,
                          $AssignedProgramsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AthletesTableReferences
                              ._assignedProgramsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AthletesTableReferences(
                                db,
                                table,
                                p0,
                              ).assignedProgramsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'athlete_id',
                          typedResults: items,
                        ),
                      if (goalsRefs)
                        await $_getPrefetchedDataByColumns<
                          Athlete,
                          $AthletesTable,
                          Goal,
                          $GoalsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AthletesTableReferences
                              ._goalsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AthletesTableReferences(
                                db,
                                table,
                                p0,
                              ).goalsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'athlete_id',
                          typedResults: items,
                        ),
                      if (athletePhotosRefs)
                        await $_getPrefetchedDataByColumns<
                          Athlete,
                          $AthletesTable,
                          AthletePhoto,
                          $AthletePhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$AthletesTableReferences
                              ._athletePhotosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AthletesTableReferences(
                                db,
                                table,
                                p0,
                              ).athletePhotosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'athlete_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AthletesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AthletesTable,
      Athlete,
      $$AthletesTableFilterComposer,
      $$AthletesTableOrderingComposer,
      $$AthletesTableAnnotationComposer,
      $$AthletesTableCreateCompanionBuilder,
      $$AthletesTableUpdateCompanionBuilder,
      (Athlete, $$AthletesTableReferences),
      Athlete,
      PrefetchHooks Function({
        bool testResultsRefs,
        bool fmsScreensRefs,
        bool injuriesRefs,
        bool coachNotesRefs,
        bool skillGradesRefs,
        bool clientContactsRefs,
        bool followUpsRefs,
        bool contactLogsRefs,
        bool assignedProgramsRefs,
        bool goalsRefs,
        bool athletePhotosRefs,
      })
    >;
typedef $$TestResultsTableCreateCompanionBuilder =
    TestResultsCompanion Function({
      Value<String> syncId,
      Value<int> changedAt,
      Value<bool> deleted,
      Value<int> id,
      required int athleteId,
      required String testId,
      required double value,
      required DateTime testedOn,
      Value<String> note,
    });
typedef $$TestResultsTableUpdateCompanionBuilder =
    TestResultsCompanion Function({
      Value<String> syncId,
      Value<int> changedAt,
      Value<bool> deleted,
      Value<int> id,
      Value<int> athleteId,
      Value<String> testId,
      Value<double> value,
      Value<DateTime> testedOn,
      Value<String> note,
    });

final class $$TestResultsTableReferences
    extends BaseReferences<_$AppDatabase, $TestResultsTable, TestResult> {
  $$TestResultsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AthletesTable _athleteIdTable(_$AppDatabase db) =>
      db.athletes.createAlias('test_results__athlete_id__athletes__id');

  $$AthletesTableProcessedTableManager get athleteId {
    final $_column = $_itemColumn<int>('athlete_id')!;

    final manager = $$AthletesTableTableManager(
      $_db,
      $_db.athletes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_athleteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TestResultsTableFilterComposer
    extends Composer<_$AppDatabase, $TestResultsTable> {
  $$TestResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get testId => $composableBuilder(
    column: $table.testId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get testedOn => $composableBuilder(
    column: $table.testedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$AthletesTableFilterComposer get athleteId {
    final $$AthletesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableFilterComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TestResultsTableOrderingComposer
    extends Composer<_$AppDatabase, $TestResultsTable> {
  $$TestResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get testId => $composableBuilder(
    column: $table.testId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get testedOn => $composableBuilder(
    column: $table.testedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$AthletesTableOrderingComposer get athleteId {
    final $$AthletesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableOrderingComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TestResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TestResultsTable> {
  $$TestResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<int> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get testId =>
      $composableBuilder(column: $table.testId, builder: (column) => column);

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<DateTime> get testedOn =>
      $composableBuilder(column: $table.testedOn, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$AthletesTableAnnotationComposer get athleteId {
    final $$AthletesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableAnnotationComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TestResultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TestResultsTable,
          TestResult,
          $$TestResultsTableFilterComposer,
          $$TestResultsTableOrderingComposer,
          $$TestResultsTableAnnotationComposer,
          $$TestResultsTableCreateCompanionBuilder,
          $$TestResultsTableUpdateCompanionBuilder,
          (TestResult, $$TestResultsTableReferences),
          TestResult,
          PrefetchHooks Function({bool athleteId})
        > {
  $$TestResultsTableTableManager(_$AppDatabase db, $TestResultsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TestResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TestResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TestResultsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> athleteId = const Value.absent(),
                Value<String> testId = const Value.absent(),
                Value<double> value = const Value.absent(),
                Value<DateTime> testedOn = const Value.absent(),
                Value<String> note = const Value.absent(),
              }) => TestResultsCompanion(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                testId: testId,
                value: value,
                testedOn: testedOn,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int athleteId,
                required String testId,
                required double value,
                required DateTime testedOn,
                Value<String> note = const Value.absent(),
              }) => TestResultsCompanion.insert(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                testId: testId,
                value: value,
                testedOn: testedOn,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TestResultsTable, TestResult>(table),
                  $$TestResultsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({athleteId = false}) {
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
                    if (athleteId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.athleteId,
                        referencedTable: $$TestResultsTableReferences
                            ._athleteIdTable(db),
                        referencedColumn: $$TestResultsTableReferences
                            ._athleteIdTable(db)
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

typedef $$TestResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TestResultsTable,
      TestResult,
      $$TestResultsTableFilterComposer,
      $$TestResultsTableOrderingComposer,
      $$TestResultsTableAnnotationComposer,
      $$TestResultsTableCreateCompanionBuilder,
      $$TestResultsTableUpdateCompanionBuilder,
      (TestResult, $$TestResultsTableReferences),
      TestResult,
      PrefetchHooks Function({bool athleteId})
    >;
typedef $$FmsScreensTableCreateCompanionBuilder = FmsScreensCompanion Function({
  Value<String> syncId,
  Value<int> changedAt,
  Value<bool> deleted,
  Value<int> id,
  required int athleteId,
  required DateTime screenedOn,
  required int deepSquat,
  required int hurdleStepL,
  required int hurdleStepR,
  required int inlineLungeL,
  required int inlineLungeR,
  required int shoulderMobilityL,
  required int shoulderMobilityR,
  required int aslrL,
  required int aslrR,
  required int trunkStabilityPushUp,
  required int rotaryStabilityL,
  required int rotaryStabilityR,
  Value<bool> shoulderClearingPain,
  Value<bool> extensionClearingPain,
  Value<bool> flexionClearingPain,
  Value<String> notes,
  Value<double?> tibiaHeight,
  Value<double?> handLength,
  Value<bool?> shoulderClearingPainL,
  Value<bool?> shoulderClearingPainR,
  Value<bool?> ankleClearingPainL,
  Value<bool?> ankleClearingPainR,
  Value<String?> ankleMobilityL,
  Value<String?> ankleMobilityR,
  Value<String> commentDeepSquat,
  Value<String> commentHurdleStep,
  Value<String> commentInlineLunge,
  Value<String> commentShoulderMobility,
  Value<String> commentAslr,
  Value<String> commentPushUp,
  Value<String> commentRotaryStability,
});
typedef $$FmsScreensTableUpdateCompanionBuilder = FmsScreensCompanion Function({
  Value<String> syncId,
  Value<int> changedAt,
  Value<bool> deleted,
  Value<int> id,
  Value<int> athleteId,
  Value<DateTime> screenedOn,
  Value<int> deepSquat,
  Value<int> hurdleStepL,
  Value<int> hurdleStepR,
  Value<int> inlineLungeL,
  Value<int> inlineLungeR,
  Value<int> shoulderMobilityL,
  Value<int> shoulderMobilityR,
  Value<int> aslrL,
  Value<int> aslrR,
  Value<int> trunkStabilityPushUp,
  Value<int> rotaryStabilityL,
  Value<int> rotaryStabilityR,
  Value<bool> shoulderClearingPain,
  Value<bool> extensionClearingPain,
  Value<bool> flexionClearingPain,
  Value<String> notes,
  Value<double?> tibiaHeight,
  Value<double?> handLength,
  Value<bool?> shoulderClearingPainL,
  Value<bool?> shoulderClearingPainR,
  Value<bool?> ankleClearingPainL,
  Value<bool?> ankleClearingPainR,
  Value<String?> ankleMobilityL,
  Value<String?> ankleMobilityR,
  Value<String> commentDeepSquat,
  Value<String> commentHurdleStep,
  Value<String> commentInlineLunge,
  Value<String> commentShoulderMobility,
  Value<String> commentAslr,
  Value<String> commentPushUp,
  Value<String> commentRotaryStability,
});

final class $$FmsScreensTableReferences
    extends BaseReferences<_$AppDatabase, $FmsScreensTable, FmsScreen> {
  $$FmsScreensTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AthletesTable _athleteIdTable(_$AppDatabase db) =>
      db.athletes.createAlias('fms_screens__athlete_id__athletes__id');

  $$AthletesTableProcessedTableManager get athleteId {
    final $_column = $_itemColumn<int>('athlete_id')!;

    final manager = $$AthletesTableTableManager(
      $_db,
      $_db.athletes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_athleteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FmsScreensTableFilterComposer
    extends Composer<_$AppDatabase, $FmsScreensTable> {
  $$FmsScreensTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get screenedOn => $composableBuilder(
    column: $table.screenedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deepSquat => $composableBuilder(
    column: $table.deepSquat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hurdleStepL => $composableBuilder(
    column: $table.hurdleStepL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hurdleStepR => $composableBuilder(
    column: $table.hurdleStepR,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get inlineLungeL => $composableBuilder(
    column: $table.inlineLungeL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get inlineLungeR => $composableBuilder(
    column: $table.inlineLungeR,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get shoulderMobilityL => $composableBuilder(
    column: $table.shoulderMobilityL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get shoulderMobilityR => $composableBuilder(
    column: $table.shoulderMobilityR,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get aslrL => $composableBuilder(
    column: $table.aslrL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get aslrR => $composableBuilder(
    column: $table.aslrR,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get trunkStabilityPushUp => $composableBuilder(
    column: $table.trunkStabilityPushUp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rotaryStabilityL => $composableBuilder(
    column: $table.rotaryStabilityL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rotaryStabilityR => $composableBuilder(
    column: $table.rotaryStabilityR,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get shoulderClearingPain => $composableBuilder(
    column: $table.shoulderClearingPain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get extensionClearingPain => $composableBuilder(
    column: $table.extensionClearingPain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get flexionClearingPain => $composableBuilder(
    column: $table.flexionClearingPain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tibiaHeight => $composableBuilder(
    column: $table.tibiaHeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get handLength => $composableBuilder(
    column: $table.handLength,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get shoulderClearingPainL => $composableBuilder(
    column: $table.shoulderClearingPainL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get shoulderClearingPainR => $composableBuilder(
    column: $table.shoulderClearingPainR,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ankleClearingPainL => $composableBuilder(
    column: $table.ankleClearingPainL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ankleClearingPainR => $composableBuilder(
    column: $table.ankleClearingPainR,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ankleMobilityL => $composableBuilder(
    column: $table.ankleMobilityL,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ankleMobilityR => $composableBuilder(
    column: $table.ankleMobilityR,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commentDeepSquat => $composableBuilder(
    column: $table.commentDeepSquat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commentHurdleStep => $composableBuilder(
    column: $table.commentHurdleStep,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commentInlineLunge => $composableBuilder(
    column: $table.commentInlineLunge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commentShoulderMobility => $composableBuilder(
    column: $table.commentShoulderMobility,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commentAslr => $composableBuilder(
    column: $table.commentAslr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commentPushUp => $composableBuilder(
    column: $table.commentPushUp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commentRotaryStability => $composableBuilder(
    column: $table.commentRotaryStability,
    builder: (column) => ColumnFilters(column),
  );

  $$AthletesTableFilterComposer get athleteId {
    final $$AthletesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableFilterComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FmsScreensTableOrderingComposer
    extends Composer<_$AppDatabase, $FmsScreensTable> {
  $$FmsScreensTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get screenedOn => $composableBuilder(
    column: $table.screenedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deepSquat => $composableBuilder(
    column: $table.deepSquat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hurdleStepL => $composableBuilder(
    column: $table.hurdleStepL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hurdleStepR => $composableBuilder(
    column: $table.hurdleStepR,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get inlineLungeL => $composableBuilder(
    column: $table.inlineLungeL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get inlineLungeR => $composableBuilder(
    column: $table.inlineLungeR,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get shoulderMobilityL => $composableBuilder(
    column: $table.shoulderMobilityL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get shoulderMobilityR => $composableBuilder(
    column: $table.shoulderMobilityR,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get aslrL => $composableBuilder(
    column: $table.aslrL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get aslrR => $composableBuilder(
    column: $table.aslrR,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get trunkStabilityPushUp => $composableBuilder(
    column: $table.trunkStabilityPushUp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rotaryStabilityL => $composableBuilder(
    column: $table.rotaryStabilityL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rotaryStabilityR => $composableBuilder(
    column: $table.rotaryStabilityR,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get shoulderClearingPain => $composableBuilder(
    column: $table.shoulderClearingPain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get extensionClearingPain => $composableBuilder(
    column: $table.extensionClearingPain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get flexionClearingPain => $composableBuilder(
    column: $table.flexionClearingPain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tibiaHeight => $composableBuilder(
    column: $table.tibiaHeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get handLength => $composableBuilder(
    column: $table.handLength,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get shoulderClearingPainL => $composableBuilder(
    column: $table.shoulderClearingPainL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get shoulderClearingPainR => $composableBuilder(
    column: $table.shoulderClearingPainR,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ankleClearingPainL => $composableBuilder(
    column: $table.ankleClearingPainL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ankleClearingPainR => $composableBuilder(
    column: $table.ankleClearingPainR,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ankleMobilityL => $composableBuilder(
    column: $table.ankleMobilityL,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ankleMobilityR => $composableBuilder(
    column: $table.ankleMobilityR,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commentDeepSquat => $composableBuilder(
    column: $table.commentDeepSquat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commentHurdleStep => $composableBuilder(
    column: $table.commentHurdleStep,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commentInlineLunge => $composableBuilder(
    column: $table.commentInlineLunge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commentShoulderMobility => $composableBuilder(
    column: $table.commentShoulderMobility,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commentAslr => $composableBuilder(
    column: $table.commentAslr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commentPushUp => $composableBuilder(
    column: $table.commentPushUp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commentRotaryStability => $composableBuilder(
    column: $table.commentRotaryStability,
    builder: (column) => ColumnOrderings(column),
  );

  $$AthletesTableOrderingComposer get athleteId {
    final $$AthletesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableOrderingComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FmsScreensTableAnnotationComposer
    extends Composer<_$AppDatabase, $FmsScreensTable> {
  $$FmsScreensTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<int> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get screenedOn => $composableBuilder(
    column: $table.screenedOn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deepSquat =>
      $composableBuilder(column: $table.deepSquat, builder: (column) => column);

  GeneratedColumn<int> get hurdleStepL => $composableBuilder(
    column: $table.hurdleStepL,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hurdleStepR => $composableBuilder(
    column: $table.hurdleStepR,
    builder: (column) => column,
  );

  GeneratedColumn<int> get inlineLungeL => $composableBuilder(
    column: $table.inlineLungeL,
    builder: (column) => column,
  );

  GeneratedColumn<int> get inlineLungeR => $composableBuilder(
    column: $table.inlineLungeR,
    builder: (column) => column,
  );

  GeneratedColumn<int> get shoulderMobilityL => $composableBuilder(
    column: $table.shoulderMobilityL,
    builder: (column) => column,
  );

  GeneratedColumn<int> get shoulderMobilityR => $composableBuilder(
    column: $table.shoulderMobilityR,
    builder: (column) => column,
  );

  GeneratedColumn<int> get aslrL =>
      $composableBuilder(column: $table.aslrL, builder: (column) => column);

  GeneratedColumn<int> get aslrR =>
      $composableBuilder(column: $table.aslrR, builder: (column) => column);

  GeneratedColumn<int> get trunkStabilityPushUp => $composableBuilder(
    column: $table.trunkStabilityPushUp,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rotaryStabilityL => $composableBuilder(
    column: $table.rotaryStabilityL,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rotaryStabilityR => $composableBuilder(
    column: $table.rotaryStabilityR,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get shoulderClearingPain => $composableBuilder(
    column: $table.shoulderClearingPain,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get extensionClearingPain => $composableBuilder(
    column: $table.extensionClearingPain,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get flexionClearingPain => $composableBuilder(
    column: $table.flexionClearingPain,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<double> get tibiaHeight => $composableBuilder(
    column: $table.tibiaHeight,
    builder: (column) => column,
  );

  GeneratedColumn<double> get handLength => $composableBuilder(
    column: $table.handLength,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get shoulderClearingPainL => $composableBuilder(
    column: $table.shoulderClearingPainL,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get shoulderClearingPainR => $composableBuilder(
    column: $table.shoulderClearingPainR,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get ankleClearingPainL => $composableBuilder(
    column: $table.ankleClearingPainL,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get ankleClearingPainR => $composableBuilder(
    column: $table.ankleClearingPainR,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ankleMobilityL => $composableBuilder(
    column: $table.ankleMobilityL,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ankleMobilityR => $composableBuilder(
    column: $table.ankleMobilityR,
    builder: (column) => column,
  );

  GeneratedColumn<String> get commentDeepSquat => $composableBuilder(
    column: $table.commentDeepSquat,
    builder: (column) => column,
  );

  GeneratedColumn<String> get commentHurdleStep => $composableBuilder(
    column: $table.commentHurdleStep,
    builder: (column) => column,
  );

  GeneratedColumn<String> get commentInlineLunge => $composableBuilder(
    column: $table.commentInlineLunge,
    builder: (column) => column,
  );

  GeneratedColumn<String> get commentShoulderMobility => $composableBuilder(
    column: $table.commentShoulderMobility,
    builder: (column) => column,
  );

  GeneratedColumn<String> get commentAslr => $composableBuilder(
    column: $table.commentAslr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get commentPushUp => $composableBuilder(
    column: $table.commentPushUp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get commentRotaryStability => $composableBuilder(
    column: $table.commentRotaryStability,
    builder: (column) => column,
  );

  $$AthletesTableAnnotationComposer get athleteId {
    final $$AthletesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableAnnotationComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FmsScreensTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FmsScreensTable,
          FmsScreen,
          $$FmsScreensTableFilterComposer,
          $$FmsScreensTableOrderingComposer,
          $$FmsScreensTableAnnotationComposer,
          $$FmsScreensTableCreateCompanionBuilder,
          $$FmsScreensTableUpdateCompanionBuilder,
          (FmsScreen, $$FmsScreensTableReferences),
          FmsScreen,
          PrefetchHooks Function({bool athleteId})
        > {
  $$FmsScreensTableTableManager(_$AppDatabase db, $FmsScreensTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FmsScreensTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FmsScreensTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FmsScreensTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> athleteId = const Value.absent(),
                Value<DateTime> screenedOn = const Value.absent(),
                Value<int> deepSquat = const Value.absent(),
                Value<int> hurdleStepL = const Value.absent(),
                Value<int> hurdleStepR = const Value.absent(),
                Value<int> inlineLungeL = const Value.absent(),
                Value<int> inlineLungeR = const Value.absent(),
                Value<int> shoulderMobilityL = const Value.absent(),
                Value<int> shoulderMobilityR = const Value.absent(),
                Value<int> aslrL = const Value.absent(),
                Value<int> aslrR = const Value.absent(),
                Value<int> trunkStabilityPushUp = const Value.absent(),
                Value<int> rotaryStabilityL = const Value.absent(),
                Value<int> rotaryStabilityR = const Value.absent(),
                Value<bool> shoulderClearingPain = const Value.absent(),
                Value<bool> extensionClearingPain = const Value.absent(),
                Value<bool> flexionClearingPain = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<double?> tibiaHeight = const Value.absent(),
                Value<double?> handLength = const Value.absent(),
                Value<bool?> shoulderClearingPainL = const Value.absent(),
                Value<bool?> shoulderClearingPainR = const Value.absent(),
                Value<bool?> ankleClearingPainL = const Value.absent(),
                Value<bool?> ankleClearingPainR = const Value.absent(),
                Value<String?> ankleMobilityL = const Value.absent(),
                Value<String?> ankleMobilityR = const Value.absent(),
                Value<String> commentDeepSquat = const Value.absent(),
                Value<String> commentHurdleStep = const Value.absent(),
                Value<String> commentInlineLunge = const Value.absent(),
                Value<String> commentShoulderMobility = const Value.absent(),
                Value<String> commentAslr = const Value.absent(),
                Value<String> commentPushUp = const Value.absent(),
                Value<String> commentRotaryStability = const Value.absent(),
              }) => FmsScreensCompanion(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                screenedOn: screenedOn,
                deepSquat: deepSquat,
                hurdleStepL: hurdleStepL,
                hurdleStepR: hurdleStepR,
                inlineLungeL: inlineLungeL,
                inlineLungeR: inlineLungeR,
                shoulderMobilityL: shoulderMobilityL,
                shoulderMobilityR: shoulderMobilityR,
                aslrL: aslrL,
                aslrR: aslrR,
                trunkStabilityPushUp: trunkStabilityPushUp,
                rotaryStabilityL: rotaryStabilityL,
                rotaryStabilityR: rotaryStabilityR,
                shoulderClearingPain: shoulderClearingPain,
                extensionClearingPain: extensionClearingPain,
                flexionClearingPain: flexionClearingPain,
                notes: notes,
                tibiaHeight: tibiaHeight,
                handLength: handLength,
                shoulderClearingPainL: shoulderClearingPainL,
                shoulderClearingPainR: shoulderClearingPainR,
                ankleClearingPainL: ankleClearingPainL,
                ankleClearingPainR: ankleClearingPainR,
                ankleMobilityL: ankleMobilityL,
                ankleMobilityR: ankleMobilityR,
                commentDeepSquat: commentDeepSquat,
                commentHurdleStep: commentHurdleStep,
                commentInlineLunge: commentInlineLunge,
                commentShoulderMobility: commentShoulderMobility,
                commentAslr: commentAslr,
                commentPushUp: commentPushUp,
                commentRotaryStability: commentRotaryStability,
              ),
          createCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int athleteId,
                required DateTime screenedOn,
                required int deepSquat,
                required int hurdleStepL,
                required int hurdleStepR,
                required int inlineLungeL,
                required int inlineLungeR,
                required int shoulderMobilityL,
                required int shoulderMobilityR,
                required int aslrL,
                required int aslrR,
                required int trunkStabilityPushUp,
                required int rotaryStabilityL,
                required int rotaryStabilityR,
                Value<bool> shoulderClearingPain = const Value.absent(),
                Value<bool> extensionClearingPain = const Value.absent(),
                Value<bool> flexionClearingPain = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<double?> tibiaHeight = const Value.absent(),
                Value<double?> handLength = const Value.absent(),
                Value<bool?> shoulderClearingPainL = const Value.absent(),
                Value<bool?> shoulderClearingPainR = const Value.absent(),
                Value<bool?> ankleClearingPainL = const Value.absent(),
                Value<bool?> ankleClearingPainR = const Value.absent(),
                Value<String?> ankleMobilityL = const Value.absent(),
                Value<String?> ankleMobilityR = const Value.absent(),
                Value<String> commentDeepSquat = const Value.absent(),
                Value<String> commentHurdleStep = const Value.absent(),
                Value<String> commentInlineLunge = const Value.absent(),
                Value<String> commentShoulderMobility = const Value.absent(),
                Value<String> commentAslr = const Value.absent(),
                Value<String> commentPushUp = const Value.absent(),
                Value<String> commentRotaryStability = const Value.absent(),
              }) => FmsScreensCompanion.insert(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                screenedOn: screenedOn,
                deepSquat: deepSquat,
                hurdleStepL: hurdleStepL,
                hurdleStepR: hurdleStepR,
                inlineLungeL: inlineLungeL,
                inlineLungeR: inlineLungeR,
                shoulderMobilityL: shoulderMobilityL,
                shoulderMobilityR: shoulderMobilityR,
                aslrL: aslrL,
                aslrR: aslrR,
                trunkStabilityPushUp: trunkStabilityPushUp,
                rotaryStabilityL: rotaryStabilityL,
                rotaryStabilityR: rotaryStabilityR,
                shoulderClearingPain: shoulderClearingPain,
                extensionClearingPain: extensionClearingPain,
                flexionClearingPain: flexionClearingPain,
                notes: notes,
                tibiaHeight: tibiaHeight,
                handLength: handLength,
                shoulderClearingPainL: shoulderClearingPainL,
                shoulderClearingPainR: shoulderClearingPainR,
                ankleClearingPainL: ankleClearingPainL,
                ankleClearingPainR: ankleClearingPainR,
                ankleMobilityL: ankleMobilityL,
                ankleMobilityR: ankleMobilityR,
                commentDeepSquat: commentDeepSquat,
                commentHurdleStep: commentHurdleStep,
                commentInlineLunge: commentInlineLunge,
                commentShoulderMobility: commentShoulderMobility,
                commentAslr: commentAslr,
                commentPushUp: commentPushUp,
                commentRotaryStability: commentRotaryStability,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FmsScreensTable, FmsScreen>(table),
                  $$FmsScreensTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({athleteId = false}) {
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
                    if (athleteId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.athleteId,
                        referencedTable: $$FmsScreensTableReferences
                            ._athleteIdTable(db),
                        referencedColumn: $$FmsScreensTableReferences
                            ._athleteIdTable(db)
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

typedef $$FmsScreensTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FmsScreensTable,
      FmsScreen,
      $$FmsScreensTableFilterComposer,
      $$FmsScreensTableOrderingComposer,
      $$FmsScreensTableAnnotationComposer,
      $$FmsScreensTableCreateCompanionBuilder,
      $$FmsScreensTableUpdateCompanionBuilder,
      (FmsScreen, $$FmsScreensTableReferences),
      FmsScreen,
      PrefetchHooks Function({bool athleteId})
    >;
typedef $$InjuriesTableCreateCompanionBuilder = InjuriesCompanion Function({
  Value<String> syncId,
  Value<int> changedAt,
  Value<bool> deleted,
  Value<int> id,
  required int athleteId,
  required DateTime startedOn,
  required String bodyPart,
  Value<String> description,
  required String status,
  Value<String> restrictions,
  Value<DateTime?> expectedReturn,
  Value<DateTime?> clearedOn,
});
typedef $$InjuriesTableUpdateCompanionBuilder = InjuriesCompanion Function({
  Value<String> syncId,
  Value<int> changedAt,
  Value<bool> deleted,
  Value<int> id,
  Value<int> athleteId,
  Value<DateTime> startedOn,
  Value<String> bodyPart,
  Value<String> description,
  Value<String> status,
  Value<String> restrictions,
  Value<DateTime?> expectedReturn,
  Value<DateTime?> clearedOn,
});

final class $$InjuriesTableReferences
    extends BaseReferences<_$AppDatabase, $InjuriesTable, Injury> {
  $$InjuriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AthletesTable _athleteIdTable(_$AppDatabase db) =>
      db.athletes.createAlias('injuries__athlete_id__athletes__id');

  $$AthletesTableProcessedTableManager get athleteId {
    final $_column = $_itemColumn<int>('athlete_id')!;

    final manager = $$AthletesTableTableManager(
      $_db,
      $_db.athletes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_athleteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InjuriesTableFilterComposer
    extends Composer<_$AppDatabase, $InjuriesTable> {
  $$InjuriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedOn => $composableBuilder(
    column: $table.startedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bodyPart => $composableBuilder(
    column: $table.bodyPart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get restrictions => $composableBuilder(
    column: $table.restrictions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expectedReturn => $composableBuilder(
    column: $table.expectedReturn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get clearedOn => $composableBuilder(
    column: $table.clearedOn,
    builder: (column) => ColumnFilters(column),
  );

  $$AthletesTableFilterComposer get athleteId {
    final $$AthletesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableFilterComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InjuriesTableOrderingComposer
    extends Composer<_$AppDatabase, $InjuriesTable> {
  $$InjuriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedOn => $composableBuilder(
    column: $table.startedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bodyPart => $composableBuilder(
    column: $table.bodyPart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get restrictions => $composableBuilder(
    column: $table.restrictions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expectedReturn => $composableBuilder(
    column: $table.expectedReturn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get clearedOn => $composableBuilder(
    column: $table.clearedOn,
    builder: (column) => ColumnOrderings(column),
  );

  $$AthletesTableOrderingComposer get athleteId {
    final $$AthletesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableOrderingComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InjuriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $InjuriesTable> {
  $$InjuriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<int> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedOn =>
      $composableBuilder(column: $table.startedOn, builder: (column) => column);

  GeneratedColumn<String> get bodyPart =>
      $composableBuilder(column: $table.bodyPart, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get restrictions => $composableBuilder(
    column: $table.restrictions,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expectedReturn => $composableBuilder(
    column: $table.expectedReturn,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get clearedOn =>
      $composableBuilder(column: $table.clearedOn, builder: (column) => column);

  $$AthletesTableAnnotationComposer get athleteId {
    final $$AthletesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableAnnotationComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InjuriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InjuriesTable,
          Injury,
          $$InjuriesTableFilterComposer,
          $$InjuriesTableOrderingComposer,
          $$InjuriesTableAnnotationComposer,
          $$InjuriesTableCreateCompanionBuilder,
          $$InjuriesTableUpdateCompanionBuilder,
          (Injury, $$InjuriesTableReferences),
          Injury,
          PrefetchHooks Function({bool athleteId})
        > {
  $$InjuriesTableTableManager(_$AppDatabase db, $InjuriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InjuriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InjuriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InjuriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> athleteId = const Value.absent(),
                Value<DateTime> startedOn = const Value.absent(),
                Value<String> bodyPart = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> restrictions = const Value.absent(),
                Value<DateTime?> expectedReturn = const Value.absent(),
                Value<DateTime?> clearedOn = const Value.absent(),
              }) => InjuriesCompanion(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                startedOn: startedOn,
                bodyPart: bodyPart,
                description: description,
                status: status,
                restrictions: restrictions,
                expectedReturn: expectedReturn,
                clearedOn: clearedOn,
              ),
          createCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int athleteId,
                required DateTime startedOn,
                required String bodyPart,
                Value<String> description = const Value.absent(),
                required String status,
                Value<String> restrictions = const Value.absent(),
                Value<DateTime?> expectedReturn = const Value.absent(),
                Value<DateTime?> clearedOn = const Value.absent(),
              }) => InjuriesCompanion.insert(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                startedOn: startedOn,
                bodyPart: bodyPart,
                description: description,
                status: status,
                restrictions: restrictions,
                expectedReturn: expectedReturn,
                clearedOn: clearedOn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InjuriesTable, Injury>(table),
                  $$InjuriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({athleteId = false}) {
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
                    if (athleteId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.athleteId,
                        referencedTable: $$InjuriesTableReferences
                            ._athleteIdTable(db),
                        referencedColumn: $$InjuriesTableReferences
                            ._athleteIdTable(db)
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

typedef $$InjuriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InjuriesTable,
      Injury,
      $$InjuriesTableFilterComposer,
      $$InjuriesTableOrderingComposer,
      $$InjuriesTableAnnotationComposer,
      $$InjuriesTableCreateCompanionBuilder,
      $$InjuriesTableUpdateCompanionBuilder,
      (Injury, $$InjuriesTableReferences),
      Injury,
      PrefetchHooks Function({bool athleteId})
    >;
typedef $$CoachNotesTableCreateCompanionBuilder = CoachNotesCompanion Function({
  Value<String> syncId,
  Value<int> changedAt,
  Value<bool> deleted,
  Value<int> id,
  required int athleteId,
  required DateTime notedOn,
  Value<String> category,
  required String body,
});
typedef $$CoachNotesTableUpdateCompanionBuilder = CoachNotesCompanion Function({
  Value<String> syncId,
  Value<int> changedAt,
  Value<bool> deleted,
  Value<int> id,
  Value<int> athleteId,
  Value<DateTime> notedOn,
  Value<String> category,
  Value<String> body,
});

final class $$CoachNotesTableReferences
    extends BaseReferences<_$AppDatabase, $CoachNotesTable, CoachNote> {
  $$CoachNotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AthletesTable _athleteIdTable(_$AppDatabase db) =>
      db.athletes.createAlias('coach_notes__athlete_id__athletes__id');

  $$AthletesTableProcessedTableManager get athleteId {
    final $_column = $_itemColumn<int>('athlete_id')!;

    final manager = $$AthletesTableTableManager(
      $_db,
      $_db.athletes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_athleteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CoachNotesTableFilterComposer
    extends Composer<_$AppDatabase, $CoachNotesTable> {
  $$CoachNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get notedOn => $composableBuilder(
    column: $table.notedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  $$AthletesTableFilterComposer get athleteId {
    final $$AthletesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableFilterComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CoachNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $CoachNotesTable> {
  $$CoachNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get notedOn => $composableBuilder(
    column: $table.notedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  $$AthletesTableOrderingComposer get athleteId {
    final $$AthletesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableOrderingComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CoachNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CoachNotesTable> {
  $$CoachNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<int> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get notedOn =>
      $composableBuilder(column: $table.notedOn, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  $$AthletesTableAnnotationComposer get athleteId {
    final $$AthletesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableAnnotationComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CoachNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CoachNotesTable,
          CoachNote,
          $$CoachNotesTableFilterComposer,
          $$CoachNotesTableOrderingComposer,
          $$CoachNotesTableAnnotationComposer,
          $$CoachNotesTableCreateCompanionBuilder,
          $$CoachNotesTableUpdateCompanionBuilder,
          (CoachNote, $$CoachNotesTableReferences),
          CoachNote,
          PrefetchHooks Function({bool athleteId})
        > {
  $$CoachNotesTableTableManager(_$AppDatabase db, $CoachNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CoachNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CoachNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CoachNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> athleteId = const Value.absent(),
                Value<DateTime> notedOn = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> body = const Value.absent(),
              }) => CoachNotesCompanion(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                notedOn: notedOn,
                category: category,
                body: body,
              ),
          createCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int athleteId,
                required DateTime notedOn,
                Value<String> category = const Value.absent(),
                required String body,
              }) => CoachNotesCompanion.insert(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                notedOn: notedOn,
                category: category,
                body: body,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CoachNotesTable, CoachNote>(table),
                  $$CoachNotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({athleteId = false}) {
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
                    if (athleteId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.athleteId,
                        referencedTable: $$CoachNotesTableReferences
                            ._athleteIdTable(db),
                        referencedColumn: $$CoachNotesTableReferences
                            ._athleteIdTable(db)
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

typedef $$CoachNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CoachNotesTable,
      CoachNote,
      $$CoachNotesTableFilterComposer,
      $$CoachNotesTableOrderingComposer,
      $$CoachNotesTableAnnotationComposer,
      $$CoachNotesTableCreateCompanionBuilder,
      $$CoachNotesTableUpdateCompanionBuilder,
      (CoachNote, $$CoachNotesTableReferences),
      CoachNote,
      PrefetchHooks Function({bool athleteId})
    >;
typedef $$SkillGradesTableCreateCompanionBuilder =
    SkillGradesCompanion Function({
      Value<String> syncId,
      Value<int> changedAt,
      Value<bool> deleted,
      Value<int> id,
      required int athleteId,
      required DateTime gradedOn,
      required String sessionId,
      required String skillId,
      required String scale,
      required int value,
      Value<String> note,
    });
typedef $$SkillGradesTableUpdateCompanionBuilder =
    SkillGradesCompanion Function({
      Value<String> syncId,
      Value<int> changedAt,
      Value<bool> deleted,
      Value<int> id,
      Value<int> athleteId,
      Value<DateTime> gradedOn,
      Value<String> sessionId,
      Value<String> skillId,
      Value<String> scale,
      Value<int> value,
      Value<String> note,
    });

final class $$SkillGradesTableReferences
    extends BaseReferences<_$AppDatabase, $SkillGradesTable, SkillGrade> {
  $$SkillGradesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AthletesTable _athleteIdTable(_$AppDatabase db) =>
      db.athletes.createAlias('skill_grades__athlete_id__athletes__id');

  $$AthletesTableProcessedTableManager get athleteId {
    final $_column = $_itemColumn<int>('athlete_id')!;

    final manager = $$AthletesTableTableManager(
      $_db,
      $_db.athletes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_athleteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SkillGradesTableFilterComposer
    extends Composer<_$AppDatabase, $SkillGradesTable> {
  $$SkillGradesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get gradedOn => $composableBuilder(
    column: $table.gradedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skillId => $composableBuilder(
    column: $table.skillId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scale => $composableBuilder(
    column: $table.scale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$AthletesTableFilterComposer get athleteId {
    final $$AthletesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableFilterComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillGradesTableOrderingComposer
    extends Composer<_$AppDatabase, $SkillGradesTable> {
  $$SkillGradesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get gradedOn => $composableBuilder(
    column: $table.gradedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skillId => $composableBuilder(
    column: $table.skillId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scale => $composableBuilder(
    column: $table.scale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$AthletesTableOrderingComposer get athleteId {
    final $$AthletesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableOrderingComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillGradesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SkillGradesTable> {
  $$SkillGradesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<int> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get gradedOn =>
      $composableBuilder(column: $table.gradedOn, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get skillId =>
      $composableBuilder(column: $table.skillId, builder: (column) => column);

  GeneratedColumn<String> get scale =>
      $composableBuilder(column: $table.scale, builder: (column) => column);

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$AthletesTableAnnotationComposer get athleteId {
    final $$AthletesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableAnnotationComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillGradesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SkillGradesTable,
          SkillGrade,
          $$SkillGradesTableFilterComposer,
          $$SkillGradesTableOrderingComposer,
          $$SkillGradesTableAnnotationComposer,
          $$SkillGradesTableCreateCompanionBuilder,
          $$SkillGradesTableUpdateCompanionBuilder,
          (SkillGrade, $$SkillGradesTableReferences),
          SkillGrade,
          PrefetchHooks Function({bool athleteId})
        > {
  $$SkillGradesTableTableManager(_$AppDatabase db, $SkillGradesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SkillGradesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SkillGradesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SkillGradesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> athleteId = const Value.absent(),
                Value<DateTime> gradedOn = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> skillId = const Value.absent(),
                Value<String> scale = const Value.absent(),
                Value<int> value = const Value.absent(),
                Value<String> note = const Value.absent(),
              }) => SkillGradesCompanion(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                gradedOn: gradedOn,
                sessionId: sessionId,
                skillId: skillId,
                scale: scale,
                value: value,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int athleteId,
                required DateTime gradedOn,
                required String sessionId,
                required String skillId,
                required String scale,
                required int value,
                Value<String> note = const Value.absent(),
              }) => SkillGradesCompanion.insert(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                gradedOn: gradedOn,
                sessionId: sessionId,
                skillId: skillId,
                scale: scale,
                value: value,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SkillGradesTable, SkillGrade>(table),
                  $$SkillGradesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({athleteId = false}) {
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
                    if (athleteId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.athleteId,
                        referencedTable: $$SkillGradesTableReferences
                            ._athleteIdTable(db),
                        referencedColumn: $$SkillGradesTableReferences
                            ._athleteIdTable(db)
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

typedef $$SkillGradesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SkillGradesTable,
      SkillGrade,
      $$SkillGradesTableFilterComposer,
      $$SkillGradesTableOrderingComposer,
      $$SkillGradesTableAnnotationComposer,
      $$SkillGradesTableCreateCompanionBuilder,
      $$SkillGradesTableUpdateCompanionBuilder,
      (SkillGrade, $$SkillGradesTableReferences),
      SkillGrade,
      PrefetchHooks Function({bool athleteId})
    >;
typedef $$ClientContactsTableCreateCompanionBuilder =
    ClientContactsCompanion Function({
      Value<String> syncId,
      Value<int> changedAt,
      Value<bool> deleted,
      Value<int> id,
      required int athleteId,
      required String name,
      Value<String> relation,
      Value<String> phone,
      Value<String> email,
      Value<String> notes,
    });
typedef $$ClientContactsTableUpdateCompanionBuilder =
    ClientContactsCompanion Function({
      Value<String> syncId,
      Value<int> changedAt,
      Value<bool> deleted,
      Value<int> id,
      Value<int> athleteId,
      Value<String> name,
      Value<String> relation,
      Value<String> phone,
      Value<String> email,
      Value<String> notes,
    });

final class $$ClientContactsTableReferences
    extends BaseReferences<_$AppDatabase, $ClientContactsTable, ClientContact> {
  $$ClientContactsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AthletesTable _athleteIdTable(_$AppDatabase db) =>
      db.athletes.createAlias('client_contacts__athlete_id__athletes__id');

  $$AthletesTableProcessedTableManager get athleteId {
    final $_column = $_itemColumn<int>('athlete_id')!;

    final manager = $$AthletesTableTableManager(
      $_db,
      $_db.athletes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_athleteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ClientContactsTableFilterComposer
    extends Composer<_$AppDatabase, $ClientContactsTable> {
  $$ClientContactsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relation => $composableBuilder(
    column: $table.relation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$AthletesTableFilterComposer get athleteId {
    final $$AthletesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableFilterComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClientContactsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientContactsTable> {
  $$ClientContactsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relation => $composableBuilder(
    column: $table.relation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$AthletesTableOrderingComposer get athleteId {
    final $$AthletesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableOrderingComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClientContactsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientContactsTable> {
  $$ClientContactsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<int> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get relation =>
      $composableBuilder(column: $table.relation, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$AthletesTableAnnotationComposer get athleteId {
    final $$AthletesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableAnnotationComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClientContactsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClientContactsTable,
          ClientContact,
          $$ClientContactsTableFilterComposer,
          $$ClientContactsTableOrderingComposer,
          $$ClientContactsTableAnnotationComposer,
          $$ClientContactsTableCreateCompanionBuilder,
          $$ClientContactsTableUpdateCompanionBuilder,
          (ClientContact, $$ClientContactsTableReferences),
          ClientContact,
          PrefetchHooks Function({bool athleteId})
        > {
  $$ClientContactsTableTableManager(
    _$AppDatabase db,
    $ClientContactsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientContactsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientContactsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientContactsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> athleteId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> relation = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => ClientContactsCompanion(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                name: name,
                relation: relation,
                phone: phone,
                email: email,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int athleteId,
                required String name,
                Value<String> relation = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => ClientContactsCompanion.insert(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                name: name,
                relation: relation,
                phone: phone,
                email: email,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ClientContactsTable, ClientContact>(table),
                  $$ClientContactsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({athleteId = false}) {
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
                    if (athleteId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.athleteId,
                        referencedTable: $$ClientContactsTableReferences
                            ._athleteIdTable(db),
                        referencedColumn: $$ClientContactsTableReferences
                            ._athleteIdTable(db)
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

typedef $$ClientContactsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClientContactsTable,
      ClientContact,
      $$ClientContactsTableFilterComposer,
      $$ClientContactsTableOrderingComposer,
      $$ClientContactsTableAnnotationComposer,
      $$ClientContactsTableCreateCompanionBuilder,
      $$ClientContactsTableUpdateCompanionBuilder,
      (ClientContact, $$ClientContactsTableReferences),
      ClientContact,
      PrefetchHooks Function({bool athleteId})
    >;
typedef $$FollowUpsTableCreateCompanionBuilder = FollowUpsCompanion Function({
  Value<String> syncId,
  Value<int> changedAt,
  Value<bool> deleted,
  Value<int> id,
  required int athleteId,
  required DateTime dueOn,
  required String reason,
  Value<DateTime?> doneOn,
});
typedef $$FollowUpsTableUpdateCompanionBuilder = FollowUpsCompanion Function({
  Value<String> syncId,
  Value<int> changedAt,
  Value<bool> deleted,
  Value<int> id,
  Value<int> athleteId,
  Value<DateTime> dueOn,
  Value<String> reason,
  Value<DateTime?> doneOn,
});

final class $$FollowUpsTableReferences
    extends BaseReferences<_$AppDatabase, $FollowUpsTable, FollowUp> {
  $$FollowUpsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AthletesTable _athleteIdTable(_$AppDatabase db) =>
      db.athletes.createAlias('follow_ups__athlete_id__athletes__id');

  $$AthletesTableProcessedTableManager get athleteId {
    final $_column = $_itemColumn<int>('athlete_id')!;

    final manager = $$AthletesTableTableManager(
      $_db,
      $_db.athletes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_athleteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FollowUpsTableFilterComposer
    extends Composer<_$AppDatabase, $FollowUpsTable> {
  $$FollowUpsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueOn => $composableBuilder(
    column: $table.dueOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get doneOn => $composableBuilder(
    column: $table.doneOn,
    builder: (column) => ColumnFilters(column),
  );

  $$AthletesTableFilterComposer get athleteId {
    final $$AthletesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableFilterComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FollowUpsTableOrderingComposer
    extends Composer<_$AppDatabase, $FollowUpsTable> {
  $$FollowUpsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueOn => $composableBuilder(
    column: $table.dueOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get doneOn => $composableBuilder(
    column: $table.doneOn,
    builder: (column) => ColumnOrderings(column),
  );

  $$AthletesTableOrderingComposer get athleteId {
    final $$AthletesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableOrderingComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FollowUpsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FollowUpsTable> {
  $$FollowUpsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<int> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get dueOn =>
      $composableBuilder(column: $table.dueOn, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<DateTime> get doneOn =>
      $composableBuilder(column: $table.doneOn, builder: (column) => column);

  $$AthletesTableAnnotationComposer get athleteId {
    final $$AthletesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableAnnotationComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FollowUpsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FollowUpsTable,
          FollowUp,
          $$FollowUpsTableFilterComposer,
          $$FollowUpsTableOrderingComposer,
          $$FollowUpsTableAnnotationComposer,
          $$FollowUpsTableCreateCompanionBuilder,
          $$FollowUpsTableUpdateCompanionBuilder,
          (FollowUp, $$FollowUpsTableReferences),
          FollowUp,
          PrefetchHooks Function({bool athleteId})
        > {
  $$FollowUpsTableTableManager(_$AppDatabase db, $FollowUpsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FollowUpsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FollowUpsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FollowUpsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> athleteId = const Value.absent(),
                Value<DateTime> dueOn = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<DateTime?> doneOn = const Value.absent(),
              }) => FollowUpsCompanion(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                dueOn: dueOn,
                reason: reason,
                doneOn: doneOn,
              ),
          createCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int athleteId,
                required DateTime dueOn,
                required String reason,
                Value<DateTime?> doneOn = const Value.absent(),
              }) => FollowUpsCompanion.insert(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                dueOn: dueOn,
                reason: reason,
                doneOn: doneOn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FollowUpsTable, FollowUp>(table),
                  $$FollowUpsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({athleteId = false}) {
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
                    if (athleteId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.athleteId,
                        referencedTable: $$FollowUpsTableReferences
                            ._athleteIdTable(db),
                        referencedColumn: $$FollowUpsTableReferences
                            ._athleteIdTable(db)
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

typedef $$FollowUpsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FollowUpsTable,
      FollowUp,
      $$FollowUpsTableFilterComposer,
      $$FollowUpsTableOrderingComposer,
      $$FollowUpsTableAnnotationComposer,
      $$FollowUpsTableCreateCompanionBuilder,
      $$FollowUpsTableUpdateCompanionBuilder,
      (FollowUp, $$FollowUpsTableReferences),
      FollowUp,
      PrefetchHooks Function({bool athleteId})
    >;
typedef $$ContactLogsTableCreateCompanionBuilder =
    ContactLogsCompanion Function({
      Value<String> syncId,
      Value<int> changedAt,
      Value<bool> deleted,
      Value<int> id,
      required int athleteId,
      required DateTime loggedOn,
      Value<String> method,
      Value<String> withWhom,
      required String summary,
    });
typedef $$ContactLogsTableUpdateCompanionBuilder =
    ContactLogsCompanion Function({
      Value<String> syncId,
      Value<int> changedAt,
      Value<bool> deleted,
      Value<int> id,
      Value<int> athleteId,
      Value<DateTime> loggedOn,
      Value<String> method,
      Value<String> withWhom,
      Value<String> summary,
    });

final class $$ContactLogsTableReferences
    extends BaseReferences<_$AppDatabase, $ContactLogsTable, ContactLog> {
  $$ContactLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AthletesTable _athleteIdTable(_$AppDatabase db) =>
      db.athletes.createAlias('contact_logs__athlete_id__athletes__id');

  $$AthletesTableProcessedTableManager get athleteId {
    final $_column = $_itemColumn<int>('athlete_id')!;

    final manager = $$AthletesTableTableManager(
      $_db,
      $_db.athletes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_athleteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ContactLogsTableFilterComposer
    extends Composer<_$AppDatabase, $ContactLogsTable> {
  $$ContactLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get loggedOn => $composableBuilder(
    column: $table.loggedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get withWhom => $composableBuilder(
    column: $table.withWhom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  $$AthletesTableFilterComposer get athleteId {
    final $$AthletesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableFilterComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContactLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $ContactLogsTable> {
  $$ContactLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get loggedOn => $composableBuilder(
    column: $table.loggedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get withWhom => $composableBuilder(
    column: $table.withWhom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  $$AthletesTableOrderingComposer get athleteId {
    final $$AthletesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableOrderingComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContactLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContactLogsTable> {
  $$ContactLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<int> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get loggedOn =>
      $composableBuilder(column: $table.loggedOn, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get withWhom =>
      $composableBuilder(column: $table.withWhom, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  $$AthletesTableAnnotationComposer get athleteId {
    final $$AthletesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableAnnotationComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContactLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContactLogsTable,
          ContactLog,
          $$ContactLogsTableFilterComposer,
          $$ContactLogsTableOrderingComposer,
          $$ContactLogsTableAnnotationComposer,
          $$ContactLogsTableCreateCompanionBuilder,
          $$ContactLogsTableUpdateCompanionBuilder,
          (ContactLog, $$ContactLogsTableReferences),
          ContactLog,
          PrefetchHooks Function({bool athleteId})
        > {
  $$ContactLogsTableTableManager(_$AppDatabase db, $ContactLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContactLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContactLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContactLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> athleteId = const Value.absent(),
                Value<DateTime> loggedOn = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<String> withWhom = const Value.absent(),
                Value<String> summary = const Value.absent(),
              }) => ContactLogsCompanion(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                loggedOn: loggedOn,
                method: method,
                withWhom: withWhom,
                summary: summary,
              ),
          createCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int athleteId,
                required DateTime loggedOn,
                Value<String> method = const Value.absent(),
                Value<String> withWhom = const Value.absent(),
                required String summary,
              }) => ContactLogsCompanion.insert(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                loggedOn: loggedOn,
                method: method,
                withWhom: withWhom,
                summary: summary,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContactLogsTable, ContactLog>(table),
                  $$ContactLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({athleteId = false}) {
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
                    if (athleteId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.athleteId,
                        referencedTable: $$ContactLogsTableReferences
                            ._athleteIdTable(db),
                        referencedColumn: $$ContactLogsTableReferences
                            ._athleteIdTable(db)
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

typedef $$ContactLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContactLogsTable,
      ContactLog,
      $$ContactLogsTableFilterComposer,
      $$ContactLogsTableOrderingComposer,
      $$ContactLogsTableAnnotationComposer,
      $$ContactLogsTableCreateCompanionBuilder,
      $$ContactLogsTableUpdateCompanionBuilder,
      (ContactLog, $$ContactLogsTableReferences),
      ContactLog,
      PrefetchHooks Function({bool athleteId})
    >;
typedef $$AssignedProgramsTableCreateCompanionBuilder =
    AssignedProgramsCompanion Function({
      Value<String> syncId,
      Value<int> changedAt,
      Value<bool> deleted,
      Value<int> id,
      required int athleteId,
      required String kind,
      required String sourceRef,
      required String title,
      required DateTime startedOn,
      Value<int> weeks,
      Value<int> sessionsPerWeek,
      Value<int> sessionsDone,
      Value<DateTime?> finishedOn,
      Value<String> coachDrills,
      Value<String> notes,
    });
typedef $$AssignedProgramsTableUpdateCompanionBuilder =
    AssignedProgramsCompanion Function({
      Value<String> syncId,
      Value<int> changedAt,
      Value<bool> deleted,
      Value<int> id,
      Value<int> athleteId,
      Value<String> kind,
      Value<String> sourceRef,
      Value<String> title,
      Value<DateTime> startedOn,
      Value<int> weeks,
      Value<int> sessionsPerWeek,
      Value<int> sessionsDone,
      Value<DateTime?> finishedOn,
      Value<String> coachDrills,
      Value<String> notes,
    });

final class $$AssignedProgramsTableReferences
    extends
        BaseReferences<_$AppDatabase, $AssignedProgramsTable, AssignedProgram> {
  $$AssignedProgramsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AthletesTable _athleteIdTable(_$AppDatabase db) =>
      db.athletes.createAlias('assigned_programs__athlete_id__athletes__id');

  $$AthletesTableProcessedTableManager get athleteId {
    final $_column = $_itemColumn<int>('athlete_id')!;

    final manager = $$AthletesTableTableManager(
      $_db,
      $_db.athletes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_athleteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AssignedProgramsTableFilterComposer
    extends Composer<_$AppDatabase, $AssignedProgramsTable> {
  $$AssignedProgramsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceRef => $composableBuilder(
    column: $table.sourceRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedOn => $composableBuilder(
    column: $table.startedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeks => $composableBuilder(
    column: $table.weeks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionsPerWeek => $composableBuilder(
    column: $table.sessionsPerWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionsDone => $composableBuilder(
    column: $table.sessionsDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get finishedOn => $composableBuilder(
    column: $table.finishedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coachDrills => $composableBuilder(
    column: $table.coachDrills,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$AthletesTableFilterComposer get athleteId {
    final $$AthletesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableFilterComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AssignedProgramsTableOrderingComposer
    extends Composer<_$AppDatabase, $AssignedProgramsTable> {
  $$AssignedProgramsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceRef => $composableBuilder(
    column: $table.sourceRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedOn => $composableBuilder(
    column: $table.startedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeks => $composableBuilder(
    column: $table.weeks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionsPerWeek => $composableBuilder(
    column: $table.sessionsPerWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionsDone => $composableBuilder(
    column: $table.sessionsDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get finishedOn => $composableBuilder(
    column: $table.finishedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coachDrills => $composableBuilder(
    column: $table.coachDrills,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$AthletesTableOrderingComposer get athleteId {
    final $$AthletesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableOrderingComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AssignedProgramsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AssignedProgramsTable> {
  $$AssignedProgramsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<int> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get sourceRef =>
      $composableBuilder(column: $table.sourceRef, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get startedOn =>
      $composableBuilder(column: $table.startedOn, builder: (column) => column);

  GeneratedColumn<int> get weeks =>
      $composableBuilder(column: $table.weeks, builder: (column) => column);

  GeneratedColumn<int> get sessionsPerWeek => $composableBuilder(
    column: $table.sessionsPerWeek,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sessionsDone => $composableBuilder(
    column: $table.sessionsDone,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get finishedOn => $composableBuilder(
    column: $table.finishedOn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get coachDrills => $composableBuilder(
    column: $table.coachDrills,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$AthletesTableAnnotationComposer get athleteId {
    final $$AthletesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableAnnotationComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AssignedProgramsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AssignedProgramsTable,
          AssignedProgram,
          $$AssignedProgramsTableFilterComposer,
          $$AssignedProgramsTableOrderingComposer,
          $$AssignedProgramsTableAnnotationComposer,
          $$AssignedProgramsTableCreateCompanionBuilder,
          $$AssignedProgramsTableUpdateCompanionBuilder,
          (AssignedProgram, $$AssignedProgramsTableReferences),
          AssignedProgram,
          PrefetchHooks Function({bool athleteId})
        > {
  $$AssignedProgramsTableTableManager(
    _$AppDatabase db,
    $AssignedProgramsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AssignedProgramsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AssignedProgramsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AssignedProgramsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> athleteId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> sourceRef = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime> startedOn = const Value.absent(),
                Value<int> weeks = const Value.absent(),
                Value<int> sessionsPerWeek = const Value.absent(),
                Value<int> sessionsDone = const Value.absent(),
                Value<DateTime?> finishedOn = const Value.absent(),
                Value<String> coachDrills = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => AssignedProgramsCompanion(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                kind: kind,
                sourceRef: sourceRef,
                title: title,
                startedOn: startedOn,
                weeks: weeks,
                sessionsPerWeek: sessionsPerWeek,
                sessionsDone: sessionsDone,
                finishedOn: finishedOn,
                coachDrills: coachDrills,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int athleteId,
                required String kind,
                required String sourceRef,
                required String title,
                required DateTime startedOn,
                Value<int> weeks = const Value.absent(),
                Value<int> sessionsPerWeek = const Value.absent(),
                Value<int> sessionsDone = const Value.absent(),
                Value<DateTime?> finishedOn = const Value.absent(),
                Value<String> coachDrills = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => AssignedProgramsCompanion.insert(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                kind: kind,
                sourceRef: sourceRef,
                title: title,
                startedOn: startedOn,
                weeks: weeks,
                sessionsPerWeek: sessionsPerWeek,
                sessionsDone: sessionsDone,
                finishedOn: finishedOn,
                coachDrills: coachDrills,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AssignedProgramsTable, AssignedProgram>(table),
                  $$AssignedProgramsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({athleteId = false}) {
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
                    if (athleteId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.athleteId,
                        referencedTable: $$AssignedProgramsTableReferences
                            ._athleteIdTable(db),
                        referencedColumn: $$AssignedProgramsTableReferences
                            ._athleteIdTable(db)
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

typedef $$AssignedProgramsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AssignedProgramsTable,
      AssignedProgram,
      $$AssignedProgramsTableFilterComposer,
      $$AssignedProgramsTableOrderingComposer,
      $$AssignedProgramsTableAnnotationComposer,
      $$AssignedProgramsTableCreateCompanionBuilder,
      $$AssignedProgramsTableUpdateCompanionBuilder,
      (AssignedProgram, $$AssignedProgramsTableReferences),
      AssignedProgram,
      PrefetchHooks Function({bool athleteId})
    >;
typedef $$GoalsTableCreateCompanionBuilder = GoalsCompanion Function({
  Value<String> syncId,
  Value<int> changedAt,
  Value<bool> deleted,
  Value<int> id,
  required int athleteId,
  required String testId,
  required double target,
  required DateTime setOn,
});
typedef $$GoalsTableUpdateCompanionBuilder = GoalsCompanion Function({
  Value<String> syncId,
  Value<int> changedAt,
  Value<bool> deleted,
  Value<int> id,
  Value<int> athleteId,
  Value<String> testId,
  Value<double> target,
  Value<DateTime> setOn,
});

final class $$GoalsTableReferences
    extends BaseReferences<_$AppDatabase, $GoalsTable, Goal> {
  $$GoalsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AthletesTable _athleteIdTable(_$AppDatabase db) =>
      db.athletes.createAlias('goals__athlete_id__athletes__id');

  $$AthletesTableProcessedTableManager get athleteId {
    final $_column = $_itemColumn<int>('athlete_id')!;

    final manager = $$AthletesTableTableManager(
      $_db,
      $_db.athletes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_athleteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GoalsTableFilterComposer extends Composer<_$AppDatabase, $GoalsTable> {
  $$GoalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get testId => $composableBuilder(
    column: $table.testId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get setOn => $composableBuilder(
    column: $table.setOn,
    builder: (column) => ColumnFilters(column),
  );

  $$AthletesTableFilterComposer get athleteId {
    final $$AthletesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableFilterComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GoalsTableOrderingComposer
    extends Composer<_$AppDatabase, $GoalsTable> {
  $$GoalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get testId => $composableBuilder(
    column: $table.testId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get setOn => $composableBuilder(
    column: $table.setOn,
    builder: (column) => ColumnOrderings(column),
  );

  $$AthletesTableOrderingComposer get athleteId {
    final $$AthletesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableOrderingComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GoalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GoalsTable> {
  $$GoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<int> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get testId =>
      $composableBuilder(column: $table.testId, builder: (column) => column);

  GeneratedColumn<double> get target =>
      $composableBuilder(column: $table.target, builder: (column) => column);

  GeneratedColumn<DateTime> get setOn =>
      $composableBuilder(column: $table.setOn, builder: (column) => column);

  $$AthletesTableAnnotationComposer get athleteId {
    final $$AthletesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableAnnotationComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GoalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GoalsTable,
          Goal,
          $$GoalsTableFilterComposer,
          $$GoalsTableOrderingComposer,
          $$GoalsTableAnnotationComposer,
          $$GoalsTableCreateCompanionBuilder,
          $$GoalsTableUpdateCompanionBuilder,
          (Goal, $$GoalsTableReferences),
          Goal,
          PrefetchHooks Function({bool athleteId})
        > {
  $$GoalsTableTableManager(_$AppDatabase db, $GoalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> athleteId = const Value.absent(),
                Value<String> testId = const Value.absent(),
                Value<double> target = const Value.absent(),
                Value<DateTime> setOn = const Value.absent(),
              }) => GoalsCompanion(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                testId: testId,
                target: target,
                setOn: setOn,
              ),
          createCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int athleteId,
                required String testId,
                required double target,
                required DateTime setOn,
              }) => GoalsCompanion.insert(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                testId: testId,
                target: target,
                setOn: setOn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GoalsTable, Goal>(table),
                  $$GoalsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({athleteId = false}) {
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
                    if (athleteId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.athleteId,
                        referencedTable: $$GoalsTableReferences._athleteIdTable(
                          db,
                        ),
                        referencedColumn: $$GoalsTableReferences
                            ._athleteIdTable(db)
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

typedef $$GoalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GoalsTable,
      Goal,
      $$GoalsTableFilterComposer,
      $$GoalsTableOrderingComposer,
      $$GoalsTableAnnotationComposer,
      $$GoalsTableCreateCompanionBuilder,
      $$GoalsTableUpdateCompanionBuilder,
      (Goal, $$GoalsTableReferences),
      Goal,
      PrefetchHooks Function({bool athleteId})
    >;
typedef $$AthletePhotosTableCreateCompanionBuilder =
    AthletePhotosCompanion Function({
      Value<String> syncId,
      Value<int> changedAt,
      Value<bool> deleted,
      Value<int> id,
      required int athleteId,
      required String jpegBase64,
    });
typedef $$AthletePhotosTableUpdateCompanionBuilder =
    AthletePhotosCompanion Function({
      Value<String> syncId,
      Value<int> changedAt,
      Value<bool> deleted,
      Value<int> id,
      Value<int> athleteId,
      Value<String> jpegBase64,
    });

final class $$AthletePhotosTableReferences
    extends BaseReferences<_$AppDatabase, $AthletePhotosTable, AthletePhoto> {
  $$AthletePhotosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AthletesTable _athleteIdTable(_$AppDatabase db) =>
      db.athletes.createAlias('athlete_photos__athlete_id__athletes__id');

  $$AthletesTableProcessedTableManager get athleteId {
    final $_column = $_itemColumn<int>('athlete_id')!;

    final manager = $$AthletesTableTableManager(
      $_db,
      $_db.athletes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_athleteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AthletePhotosTableFilterComposer
    extends Composer<_$AppDatabase, $AthletePhotosTable> {
  $$AthletePhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jpegBase64 => $composableBuilder(
    column: $table.jpegBase64,
    builder: (column) => ColumnFilters(column),
  );

  $$AthletesTableFilterComposer get athleteId {
    final $$AthletesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableFilterComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AthletePhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $AthletePhotosTable> {
  $$AthletePhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jpegBase64 => $composableBuilder(
    column: $table.jpegBase64,
    builder: (column) => ColumnOrderings(column),
  );

  $$AthletesTableOrderingComposer get athleteId {
    final $$AthletesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableOrderingComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AthletePhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $AthletePhotosTable> {
  $$AthletePhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<int> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get jpegBase64 => $composableBuilder(
    column: $table.jpegBase64,
    builder: (column) => column,
  );

  $$AthletesTableAnnotationComposer get athleteId {
    final $$AthletesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.athleteId,
      referencedTable: $db.athletes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AthletesTableAnnotationComposer(
            $db: $db,
            $table: $db.athletes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AthletePhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AthletePhotosTable,
          AthletePhoto,
          $$AthletePhotosTableFilterComposer,
          $$AthletePhotosTableOrderingComposer,
          $$AthletePhotosTableAnnotationComposer,
          $$AthletePhotosTableCreateCompanionBuilder,
          $$AthletePhotosTableUpdateCompanionBuilder,
          (AthletePhoto, $$AthletePhotosTableReferences),
          AthletePhoto,
          PrefetchHooks Function({bool athleteId})
        > {
  $$AthletePhotosTableTableManager(_$AppDatabase db, $AthletePhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AthletePhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AthletePhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AthletePhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> athleteId = const Value.absent(),
                Value<String> jpegBase64 = const Value.absent(),
              }) => AthletePhotosCompanion(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                jpegBase64: jpegBase64,
              ),
          createCompanionCallback:
              ({
                Value<String> syncId = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int athleteId,
                required String jpegBase64,
              }) => AthletePhotosCompanion.insert(
                syncId: syncId,
                changedAt: changedAt,
                deleted: deleted,
                id: id,
                athleteId: athleteId,
                jpegBase64: jpegBase64,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AthletePhotosTable, AthletePhoto>(table),
                  $$AthletePhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({athleteId = false}) {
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
                    if (athleteId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.athleteId,
                        referencedTable: $$AthletePhotosTableReferences
                            ._athleteIdTable(db),
                        referencedColumn: $$AthletePhotosTableReferences
                            ._athleteIdTable(db)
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

typedef $$AthletePhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AthletePhotosTable,
      AthletePhoto,
      $$AthletePhotosTableFilterComposer,
      $$AthletePhotosTableOrderingComposer,
      $$AthletePhotosTableAnnotationComposer,
      $$AthletePhotosTableCreateCompanionBuilder,
      $$AthletePhotosTableUpdateCompanionBuilder,
      (AthletePhoto, $$AthletePhotosTableReferences),
      AthletePhoto,
      PrefetchHooks Function({bool athleteId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$AthletesTableTableManager get athletes =>
      $$AthletesTableTableManager(_db, _db.athletes);
  $$TestResultsTableTableManager get testResults =>
      $$TestResultsTableTableManager(_db, _db.testResults);
  $$FmsScreensTableTableManager get fmsScreens =>
      $$FmsScreensTableTableManager(_db, _db.fmsScreens);
  $$InjuriesTableTableManager get injuries =>
      $$InjuriesTableTableManager(_db, _db.injuries);
  $$CoachNotesTableTableManager get coachNotes =>
      $$CoachNotesTableTableManager(_db, _db.coachNotes);
  $$SkillGradesTableTableManager get skillGrades =>
      $$SkillGradesTableTableManager(_db, _db.skillGrades);
  $$ClientContactsTableTableManager get clientContacts =>
      $$ClientContactsTableTableManager(_db, _db.clientContacts);
  $$FollowUpsTableTableManager get followUps =>
      $$FollowUpsTableTableManager(_db, _db.followUps);
  $$ContactLogsTableTableManager get contactLogs =>
      $$ContactLogsTableTableManager(_db, _db.contactLogs);
  $$AssignedProgramsTableTableManager get assignedPrograms =>
      $$AssignedProgramsTableTableManager(_db, _db.assignedPrograms);
  $$GoalsTableTableManager get goals =>
      $$GoalsTableTableManager(_db, _db.goals);
  $$AthletePhotosTableTableManager get athletePhotos =>
      $$AthletePhotosTableTableManager(_db, _db.athletePhotos);
}
