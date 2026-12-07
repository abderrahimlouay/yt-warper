// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ImportsTable extends Imports with TableInfo<$ImportsTable, ImportRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImportsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<int> startedAt = GeneratedColumn<int>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finishedAtMeta = const VerificationMeta(
    'finishedAt',
  );
  @override
  late final GeneratedColumn<int> finishedAt = GeneratedColumn<int>(
    'finished_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceDisplayNameMeta = const VerificationMeta(
    'sourceDisplayName',
  );
  @override
  late final GeneratedColumn<String> sourceDisplayName =
      GeneratedColumn<String>(
        'source_display_name',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _sourceKindMeta = const VerificationMeta(
    'sourceKind',
  );
  @override
  late final GeneratedColumn<String> sourceKind = GeneratedColumn<String>(
    'source_kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parserVersionMeta = const VerificationMeta(
    'parserVersion',
  );
  @override
  late final GeneratedColumn<String> parserVersion = GeneratedColumn<String>(
    'parser_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titlePrefixMeta = const VerificationMeta(
    'titlePrefix',
  );
  @override
  late final GeneratedColumn<String> titlePrefix = GeneratedColumn<String>(
    'title_prefix',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _recordsTotalMeta = const VerificationMeta(
    'recordsTotal',
  );
  @override
  late final GeneratedColumn<int> recordsTotal = GeneratedColumn<int>(
    'records_total',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _eventsNewMeta = const VerificationMeta(
    'eventsNew',
  );
  @override
  late final GeneratedColumn<int> eventsNew = GeneratedColumn<int>(
    'events_new',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _eventsExistingMeta = const VerificationMeta(
    'eventsExisting',
  );
  @override
  late final GeneratedColumn<int> eventsExisting = GeneratedColumn<int>(
    'events_existing',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _skippedMeta = const VerificationMeta(
    'skipped',
  );
  @override
  late final GeneratedColumn<int> skipped = GeneratedColumn<int>(
    'skipped',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startedAt,
    finishedAt,
    sourceDisplayName,
    sourceKind,
    parserVersion,
    titlePrefix,
    status,
    recordsTotal,
    eventsNew,
    eventsExisting,
    skipped,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'imports';
  @override
  VerificationContext validateIntegrity(
    Insertable<ImportRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('finished_at')) {
      context.handle(
        _finishedAtMeta,
        finishedAt.isAcceptableOrUnknown(data['finished_at']!, _finishedAtMeta),
      );
    }
    if (data.containsKey('source_display_name')) {
      context.handle(
        _sourceDisplayNameMeta,
        sourceDisplayName.isAcceptableOrUnknown(
          data['source_display_name']!,
          _sourceDisplayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceDisplayNameMeta);
    }
    if (data.containsKey('source_kind')) {
      context.handle(
        _sourceKindMeta,
        sourceKind.isAcceptableOrUnknown(data['source_kind']!, _sourceKindMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceKindMeta);
    }
    if (data.containsKey('parser_version')) {
      context.handle(
        _parserVersionMeta,
        parserVersion.isAcceptableOrUnknown(
          data['parser_version']!,
          _parserVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_parserVersionMeta);
    }
    if (data.containsKey('title_prefix')) {
      context.handle(
        _titlePrefixMeta,
        titlePrefix.isAcceptableOrUnknown(
          data['title_prefix']!,
          _titlePrefixMeta,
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
    if (data.containsKey('records_total')) {
      context.handle(
        _recordsTotalMeta,
        recordsTotal.isAcceptableOrUnknown(
          data['records_total']!,
          _recordsTotalMeta,
        ),
      );
    }
    if (data.containsKey('events_new')) {
      context.handle(
        _eventsNewMeta,
        eventsNew.isAcceptableOrUnknown(data['events_new']!, _eventsNewMeta),
      );
    }
    if (data.containsKey('events_existing')) {
      context.handle(
        _eventsExistingMeta,
        eventsExisting.isAcceptableOrUnknown(
          data['events_existing']!,
          _eventsExistingMeta,
        ),
      );
    }
    if (data.containsKey('skipped')) {
      context.handle(
        _skippedMeta,
        skipped.isAcceptableOrUnknown(data['skipped']!, _skippedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ImportRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ImportRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}started_at'],
      )!,
      finishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}finished_at'],
      ),
      sourceDisplayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_display_name'],
      )!,
      sourceKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_kind'],
      )!,
      parserVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parser_version'],
      )!,
      titlePrefix: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_prefix'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      recordsTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}records_total'],
      )!,
      eventsNew: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}events_new'],
      )!,
      eventsExisting: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}events_existing'],
      )!,
      skipped: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}skipped'],
      )!,
    );
  }

  @override
  $ImportsTable createAlias(String alias) {
    return $ImportsTable(attachedDatabase, alias);
  }
}

class ImportRow extends DataClass implements Insertable<ImportRow> {
  final int id;
  final int startedAt;
  final int? finishedAt;
  final String sourceDisplayName;
  final String sourceKind;
  final String parserVersion;
  final String? titlePrefix;

  /// running / completed / failed / cancelled
  final String status;
  final int recordsTotal;
  final int eventsNew;
  final int eventsExisting;
  final int skipped;
  const ImportRow({
    required this.id,
    required this.startedAt,
    this.finishedAt,
    required this.sourceDisplayName,
    required this.sourceKind,
    required this.parserVersion,
    this.titlePrefix,
    required this.status,
    required this.recordsTotal,
    required this.eventsNew,
    required this.eventsExisting,
    required this.skipped,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['started_at'] = Variable<int>(startedAt);
    if (!nullToAbsent || finishedAt != null) {
      map['finished_at'] = Variable<int>(finishedAt);
    }
    map['source_display_name'] = Variable<String>(sourceDisplayName);
    map['source_kind'] = Variable<String>(sourceKind);
    map['parser_version'] = Variable<String>(parserVersion);
    if (!nullToAbsent || titlePrefix != null) {
      map['title_prefix'] = Variable<String>(titlePrefix);
    }
    map['status'] = Variable<String>(status);
    map['records_total'] = Variable<int>(recordsTotal);
    map['events_new'] = Variable<int>(eventsNew);
    map['events_existing'] = Variable<int>(eventsExisting);
    map['skipped'] = Variable<int>(skipped);
    return map;
  }

  ImportsCompanion toCompanion(bool nullToAbsent) {
    return ImportsCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      finishedAt: finishedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedAt),
      sourceDisplayName: Value(sourceDisplayName),
      sourceKind: Value(sourceKind),
      parserVersion: Value(parserVersion),
      titlePrefix: titlePrefix == null && nullToAbsent
          ? const Value.absent()
          : Value(titlePrefix),
      status: Value(status),
      recordsTotal: Value(recordsTotal),
      eventsNew: Value(eventsNew),
      eventsExisting: Value(eventsExisting),
      skipped: Value(skipped),
    );
  }

  factory ImportRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ImportRow(
      id: serializer.fromJson<int>(json['id']),
      startedAt: serializer.fromJson<int>(json['startedAt']),
      finishedAt: serializer.fromJson<int?>(json['finishedAt']),
      sourceDisplayName: serializer.fromJson<String>(json['sourceDisplayName']),
      sourceKind: serializer.fromJson<String>(json['sourceKind']),
      parserVersion: serializer.fromJson<String>(json['parserVersion']),
      titlePrefix: serializer.fromJson<String?>(json['titlePrefix']),
      status: serializer.fromJson<String>(json['status']),
      recordsTotal: serializer.fromJson<int>(json['recordsTotal']),
      eventsNew: serializer.fromJson<int>(json['eventsNew']),
      eventsExisting: serializer.fromJson<int>(json['eventsExisting']),
      skipped: serializer.fromJson<int>(json['skipped']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startedAt': serializer.toJson<int>(startedAt),
      'finishedAt': serializer.toJson<int?>(finishedAt),
      'sourceDisplayName': serializer.toJson<String>(sourceDisplayName),
      'sourceKind': serializer.toJson<String>(sourceKind),
      'parserVersion': serializer.toJson<String>(parserVersion),
      'titlePrefix': serializer.toJson<String?>(titlePrefix),
      'status': serializer.toJson<String>(status),
      'recordsTotal': serializer.toJson<int>(recordsTotal),
      'eventsNew': serializer.toJson<int>(eventsNew),
      'eventsExisting': serializer.toJson<int>(eventsExisting),
      'skipped': serializer.toJson<int>(skipped),
    };
  }

  ImportRow copyWith({
    int? id,
    int? startedAt,
    Value<int?> finishedAt = const Value.absent(),
    String? sourceDisplayName,
    String? sourceKind,
    String? parserVersion,
    Value<String?> titlePrefix = const Value.absent(),
    String? status,
    int? recordsTotal,
    int? eventsNew,
    int? eventsExisting,
    int? skipped,
  }) => ImportRow(
    id: id ?? this.id,
    startedAt: startedAt ?? this.startedAt,
    finishedAt: finishedAt.present ? finishedAt.value : this.finishedAt,
    sourceDisplayName: sourceDisplayName ?? this.sourceDisplayName,
    sourceKind: sourceKind ?? this.sourceKind,
    parserVersion: parserVersion ?? this.parserVersion,
    titlePrefix: titlePrefix.present ? titlePrefix.value : this.titlePrefix,
    status: status ?? this.status,
    recordsTotal: recordsTotal ?? this.recordsTotal,
    eventsNew: eventsNew ?? this.eventsNew,
    eventsExisting: eventsExisting ?? this.eventsExisting,
    skipped: skipped ?? this.skipped,
  );
  ImportRow copyWithCompanion(ImportsCompanion data) {
    return ImportRow(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      finishedAt: data.finishedAt.present
          ? data.finishedAt.value
          : this.finishedAt,
      sourceDisplayName: data.sourceDisplayName.present
          ? data.sourceDisplayName.value
          : this.sourceDisplayName,
      sourceKind: data.sourceKind.present
          ? data.sourceKind.value
          : this.sourceKind,
      parserVersion: data.parserVersion.present
          ? data.parserVersion.value
          : this.parserVersion,
      titlePrefix: data.titlePrefix.present
          ? data.titlePrefix.value
          : this.titlePrefix,
      status: data.status.present ? data.status.value : this.status,
      recordsTotal: data.recordsTotal.present
          ? data.recordsTotal.value
          : this.recordsTotal,
      eventsNew: data.eventsNew.present ? data.eventsNew.value : this.eventsNew,
      eventsExisting: data.eventsExisting.present
          ? data.eventsExisting.value
          : this.eventsExisting,
      skipped: data.skipped.present ? data.skipped.value : this.skipped,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ImportRow(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('sourceDisplayName: $sourceDisplayName, ')
          ..write('sourceKind: $sourceKind, ')
          ..write('parserVersion: $parserVersion, ')
          ..write('titlePrefix: $titlePrefix, ')
          ..write('status: $status, ')
          ..write('recordsTotal: $recordsTotal, ')
          ..write('eventsNew: $eventsNew, ')
          ..write('eventsExisting: $eventsExisting, ')
          ..write('skipped: $skipped')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startedAt,
    finishedAt,
    sourceDisplayName,
    sourceKind,
    parserVersion,
    titlePrefix,
    status,
    recordsTotal,
    eventsNew,
    eventsExisting,
    skipped,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImportRow &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.finishedAt == this.finishedAt &&
          other.sourceDisplayName == this.sourceDisplayName &&
          other.sourceKind == this.sourceKind &&
          other.parserVersion == this.parserVersion &&
          other.titlePrefix == this.titlePrefix &&
          other.status == this.status &&
          other.recordsTotal == this.recordsTotal &&
          other.eventsNew == this.eventsNew &&
          other.eventsExisting == this.eventsExisting &&
          other.skipped == this.skipped);
}

class ImportsCompanion extends UpdateCompanion<ImportRow> {
  final Value<int> id;
  final Value<int> startedAt;
  final Value<int?> finishedAt;
  final Value<String> sourceDisplayName;
  final Value<String> sourceKind;
  final Value<String> parserVersion;
  final Value<String?> titlePrefix;
  final Value<String> status;
  final Value<int> recordsTotal;
  final Value<int> eventsNew;
  final Value<int> eventsExisting;
  final Value<int> skipped;
  const ImportsCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.sourceDisplayName = const Value.absent(),
    this.sourceKind = const Value.absent(),
    this.parserVersion = const Value.absent(),
    this.titlePrefix = const Value.absent(),
    this.status = const Value.absent(),
    this.recordsTotal = const Value.absent(),
    this.eventsNew = const Value.absent(),
    this.eventsExisting = const Value.absent(),
    this.skipped = const Value.absent(),
  });
  ImportsCompanion.insert({
    this.id = const Value.absent(),
    required int startedAt,
    this.finishedAt = const Value.absent(),
    required String sourceDisplayName,
    required String sourceKind,
    required String parserVersion,
    this.titlePrefix = const Value.absent(),
    required String status,
    this.recordsTotal = const Value.absent(),
    this.eventsNew = const Value.absent(),
    this.eventsExisting = const Value.absent(),
    this.skipped = const Value.absent(),
  }) : startedAt = Value(startedAt),
       sourceDisplayName = Value(sourceDisplayName),
       sourceKind = Value(sourceKind),
       parserVersion = Value(parserVersion),
       status = Value(status);
  static Insertable<ImportRow> custom({
    Expression<int>? id,
    Expression<int>? startedAt,
    Expression<int>? finishedAt,
    Expression<String>? sourceDisplayName,
    Expression<String>? sourceKind,
    Expression<String>? parserVersion,
    Expression<String>? titlePrefix,
    Expression<String>? status,
    Expression<int>? recordsTotal,
    Expression<int>? eventsNew,
    Expression<int>? eventsExisting,
    Expression<int>? skipped,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (finishedAt != null) 'finished_at': finishedAt,
      if (sourceDisplayName != null) 'source_display_name': sourceDisplayName,
      if (sourceKind != null) 'source_kind': sourceKind,
      if (parserVersion != null) 'parser_version': parserVersion,
      if (titlePrefix != null) 'title_prefix': titlePrefix,
      if (status != null) 'status': status,
      if (recordsTotal != null) 'records_total': recordsTotal,
      if (eventsNew != null) 'events_new': eventsNew,
      if (eventsExisting != null) 'events_existing': eventsExisting,
      if (skipped != null) 'skipped': skipped,
    });
  }

  ImportsCompanion copyWith({
    Value<int>? id,
    Value<int>? startedAt,
    Value<int?>? finishedAt,
    Value<String>? sourceDisplayName,
    Value<String>? sourceKind,
    Value<String>? parserVersion,
    Value<String?>? titlePrefix,
    Value<String>? status,
    Value<int>? recordsTotal,
    Value<int>? eventsNew,
    Value<int>? eventsExisting,
    Value<int>? skipped,
  }) {
    return ImportsCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt ?? this.finishedAt,
      sourceDisplayName: sourceDisplayName ?? this.sourceDisplayName,
      sourceKind: sourceKind ?? this.sourceKind,
      parserVersion: parserVersion ?? this.parserVersion,
      titlePrefix: titlePrefix ?? this.titlePrefix,
      status: status ?? this.status,
      recordsTotal: recordsTotal ?? this.recordsTotal,
      eventsNew: eventsNew ?? this.eventsNew,
      eventsExisting: eventsExisting ?? this.eventsExisting,
      skipped: skipped ?? this.skipped,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<int>(startedAt.value);
    }
    if (finishedAt.present) {
      map['finished_at'] = Variable<int>(finishedAt.value);
    }
    if (sourceDisplayName.present) {
      map['source_display_name'] = Variable<String>(sourceDisplayName.value);
    }
    if (sourceKind.present) {
      map['source_kind'] = Variable<String>(sourceKind.value);
    }
    if (parserVersion.present) {
      map['parser_version'] = Variable<String>(parserVersion.value);
    }
    if (titlePrefix.present) {
      map['title_prefix'] = Variable<String>(titlePrefix.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (recordsTotal.present) {
      map['records_total'] = Variable<int>(recordsTotal.value);
    }
    if (eventsNew.present) {
      map['events_new'] = Variable<int>(eventsNew.value);
    }
    if (eventsExisting.present) {
      map['events_existing'] = Variable<int>(eventsExisting.value);
    }
    if (skipped.present) {
      map['skipped'] = Variable<int>(skipped.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImportsCompanion(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('sourceDisplayName: $sourceDisplayName, ')
          ..write('sourceKind: $sourceKind, ')
          ..write('parserVersion: $parserVersion, ')
          ..write('titlePrefix: $titlePrefix, ')
          ..write('status: $status, ')
          ..write('recordsTotal: $recordsTotal, ')
          ..write('eventsNew: $eventsNew, ')
          ..write('eventsExisting: $eventsExisting, ')
          ..write('skipped: $skipped')
          ..write(')'))
        .toString();
  }
}

class $ChannelsTable extends Channels
    with TableInfo<$ChannelsTable, ChannelRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChannelsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _channelKeyMeta = const VerificationMeta(
    'channelKey',
  );
  @override
  late final GeneratedColumn<String> channelKey = GeneratedColumn<String>(
    'channel_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _youtubeChannelIdMeta = const VerificationMeta(
    'youtubeChannelId',
  );
  @override
  late final GeneratedColumn<String> youtubeChannelId = GeneratedColumn<String>(
    'youtube_channel_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _firstSeenAtMeta = const VerificationMeta(
    'firstSeenAt',
  );
  @override
  late final GeneratedColumn<int> firstSeenAt = GeneratedColumn<int>(
    'first_seen_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSeenAtMeta = const VerificationMeta(
    'lastSeenAt',
  );
  @override
  late final GeneratedColumn<int> lastSeenAt = GeneratedColumn<int>(
    'last_seen_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    channelKey,
    youtubeChannelId,
    name,
    firstSeenAt,
    lastSeenAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'channels';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChannelRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('channel_key')) {
      context.handle(
        _channelKeyMeta,
        channelKey.isAcceptableOrUnknown(data['channel_key']!, _channelKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_channelKeyMeta);
    }
    if (data.containsKey('youtube_channel_id')) {
      context.handle(
        _youtubeChannelIdMeta,
        youtubeChannelId.isAcceptableOrUnknown(
          data['youtube_channel_id']!,
          _youtubeChannelIdMeta,
        ),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('first_seen_at')) {
      context.handle(
        _firstSeenAtMeta,
        firstSeenAt.isAcceptableOrUnknown(
          data['first_seen_at']!,
          _firstSeenAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_firstSeenAtMeta);
    }
    if (data.containsKey('last_seen_at')) {
      context.handle(
        _lastSeenAtMeta,
        lastSeenAt.isAcceptableOrUnknown(
          data['last_seen_at']!,
          _lastSeenAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastSeenAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChannelRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChannelRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      channelKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel_key'],
      )!,
      youtubeChannelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}youtube_channel_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      firstSeenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}first_seen_at'],
      )!,
      lastSeenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_seen_at'],
      )!,
    );
  }

  @override
  $ChannelsTable createAlias(String alias) {
    return $ChannelsTable(attachedDatabase, alias);
  }
}

class ChannelRow extends DataClass implements Insertable<ChannelRow> {
  final int id;
  final String channelKey;
  final String? youtubeChannelId;
  final String? name;
  final int firstSeenAt;
  final int lastSeenAt;
  const ChannelRow({
    required this.id,
    required this.channelKey,
    this.youtubeChannelId,
    this.name,
    required this.firstSeenAt,
    required this.lastSeenAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['channel_key'] = Variable<String>(channelKey);
    if (!nullToAbsent || youtubeChannelId != null) {
      map['youtube_channel_id'] = Variable<String>(youtubeChannelId);
    }
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    map['first_seen_at'] = Variable<int>(firstSeenAt);
    map['last_seen_at'] = Variable<int>(lastSeenAt);
    return map;
  }

  ChannelsCompanion toCompanion(bool nullToAbsent) {
    return ChannelsCompanion(
      id: Value(id),
      channelKey: Value(channelKey),
      youtubeChannelId: youtubeChannelId == null && nullToAbsent
          ? const Value.absent()
          : Value(youtubeChannelId),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      firstSeenAt: Value(firstSeenAt),
      lastSeenAt: Value(lastSeenAt),
    );
  }

  factory ChannelRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChannelRow(
      id: serializer.fromJson<int>(json['id']),
      channelKey: serializer.fromJson<String>(json['channelKey']),
      youtubeChannelId: serializer.fromJson<String?>(json['youtubeChannelId']),
      name: serializer.fromJson<String?>(json['name']),
      firstSeenAt: serializer.fromJson<int>(json['firstSeenAt']),
      lastSeenAt: serializer.fromJson<int>(json['lastSeenAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'channelKey': serializer.toJson<String>(channelKey),
      'youtubeChannelId': serializer.toJson<String?>(youtubeChannelId),
      'name': serializer.toJson<String?>(name),
      'firstSeenAt': serializer.toJson<int>(firstSeenAt),
      'lastSeenAt': serializer.toJson<int>(lastSeenAt),
    };
  }

  ChannelRow copyWith({
    int? id,
    String? channelKey,
    Value<String?> youtubeChannelId = const Value.absent(),
    Value<String?> name = const Value.absent(),
    int? firstSeenAt,
    int? lastSeenAt,
  }) => ChannelRow(
    id: id ?? this.id,
    channelKey: channelKey ?? this.channelKey,
    youtubeChannelId: youtubeChannelId.present
        ? youtubeChannelId.value
        : this.youtubeChannelId,
    name: name.present ? name.value : this.name,
    firstSeenAt: firstSeenAt ?? this.firstSeenAt,
    lastSeenAt: lastSeenAt ?? this.lastSeenAt,
  );
  ChannelRow copyWithCompanion(ChannelsCompanion data) {
    return ChannelRow(
      id: data.id.present ? data.id.value : this.id,
      channelKey: data.channelKey.present
          ? data.channelKey.value
          : this.channelKey,
      youtubeChannelId: data.youtubeChannelId.present
          ? data.youtubeChannelId.value
          : this.youtubeChannelId,
      name: data.name.present ? data.name.value : this.name,
      firstSeenAt: data.firstSeenAt.present
          ? data.firstSeenAt.value
          : this.firstSeenAt,
      lastSeenAt: data.lastSeenAt.present
          ? data.lastSeenAt.value
          : this.lastSeenAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChannelRow(')
          ..write('id: $id, ')
          ..write('channelKey: $channelKey, ')
          ..write('youtubeChannelId: $youtubeChannelId, ')
          ..write('name: $name, ')
          ..write('firstSeenAt: $firstSeenAt, ')
          ..write('lastSeenAt: $lastSeenAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    channelKey,
    youtubeChannelId,
    name,
    firstSeenAt,
    lastSeenAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChannelRow &&
          other.id == this.id &&
          other.channelKey == this.channelKey &&
          other.youtubeChannelId == this.youtubeChannelId &&
          other.name == this.name &&
          other.firstSeenAt == this.firstSeenAt &&
          other.lastSeenAt == this.lastSeenAt);
}

class ChannelsCompanion extends UpdateCompanion<ChannelRow> {
  final Value<int> id;
  final Value<String> channelKey;
  final Value<String?> youtubeChannelId;
  final Value<String?> name;
  final Value<int> firstSeenAt;
  final Value<int> lastSeenAt;
  const ChannelsCompanion({
    this.id = const Value.absent(),
    this.channelKey = const Value.absent(),
    this.youtubeChannelId = const Value.absent(),
    this.name = const Value.absent(),
    this.firstSeenAt = const Value.absent(),
    this.lastSeenAt = const Value.absent(),
  });
  ChannelsCompanion.insert({
    this.id = const Value.absent(),
    required String channelKey,
    this.youtubeChannelId = const Value.absent(),
    this.name = const Value.absent(),
    required int firstSeenAt,
    required int lastSeenAt,
  }) : channelKey = Value(channelKey),
       firstSeenAt = Value(firstSeenAt),
       lastSeenAt = Value(lastSeenAt);
  static Insertable<ChannelRow> custom({
    Expression<int>? id,
    Expression<String>? channelKey,
    Expression<String>? youtubeChannelId,
    Expression<String>? name,
    Expression<int>? firstSeenAt,
    Expression<int>? lastSeenAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (channelKey != null) 'channel_key': channelKey,
      if (youtubeChannelId != null) 'youtube_channel_id': youtubeChannelId,
      if (name != null) 'name': name,
      if (firstSeenAt != null) 'first_seen_at': firstSeenAt,
      if (lastSeenAt != null) 'last_seen_at': lastSeenAt,
    });
  }

  ChannelsCompanion copyWith({
    Value<int>? id,
    Value<String>? channelKey,
    Value<String?>? youtubeChannelId,
    Value<String?>? name,
    Value<int>? firstSeenAt,
    Value<int>? lastSeenAt,
  }) {
    return ChannelsCompanion(
      id: id ?? this.id,
      channelKey: channelKey ?? this.channelKey,
      youtubeChannelId: youtubeChannelId ?? this.youtubeChannelId,
      name: name ?? this.name,
      firstSeenAt: firstSeenAt ?? this.firstSeenAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (channelKey.present) {
      map['channel_key'] = Variable<String>(channelKey.value);
    }
    if (youtubeChannelId.present) {
      map['youtube_channel_id'] = Variable<String>(youtubeChannelId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (firstSeenAt.present) {
      map['first_seen_at'] = Variable<int>(firstSeenAt.value);
    }
    if (lastSeenAt.present) {
      map['last_seen_at'] = Variable<int>(lastSeenAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChannelsCompanion(')
          ..write('id: $id, ')
          ..write('channelKey: $channelKey, ')
          ..write('youtubeChannelId: $youtubeChannelId, ')
          ..write('name: $name, ')
          ..write('firstSeenAt: $firstSeenAt, ')
          ..write('lastSeenAt: $lastSeenAt')
          ..write(')'))
        .toString();
  }
}

class $VideosTable extends Videos with TableInfo<$VideosTable, VideoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VideosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _videoKeyMeta = const VerificationMeta(
    'videoKey',
  );
  @override
  late final GeneratedColumn<String> videoKey = GeneratedColumn<String>(
    'video_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _youtubeVideoIdMeta = const VerificationMeta(
    'youtubeVideoId',
  );
  @override
  late final GeneratedColumn<String> youtubeVideoId = GeneratedColumn<String>(
    'youtube_video_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _identityConfidenceMeta =
      const VerificationMeta('identityConfidence');
  @override
  late final GeneratedColumn<String> identityConfidence =
      GeneratedColumn<String>(
        'identity_confidence',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('strong'),
      );
  static const VerificationMeta _channelIdMeta = const VerificationMeta(
    'channelId',
  );
  @override
  late final GeneratedColumn<int> channelId = GeneratedColumn<int>(
    'channel_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES channels (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _currentTitleMeta = const VerificationMeta(
    'currentTitle',
  );
  @override
  late final GeneratedColumn<String> currentTitle = GeneratedColumn<String>(
    'current_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _productMeta = const VerificationMeta(
    'product',
  );
  @override
  late final GeneratedColumn<String> product = GeneratedColumn<String>(
    'product',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSeenAtMeta = const VerificationMeta(
    'lastSeenAt',
  );
  @override
  late final GeneratedColumn<int> lastSeenAt = GeneratedColumn<int>(
    'last_seen_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    videoKey,
    youtubeVideoId,
    identityConfidence,
    channelId,
    currentTitle,
    product,
    lastSeenAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'videos';
  @override
  VerificationContext validateIntegrity(
    Insertable<VideoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('video_key')) {
      context.handle(
        _videoKeyMeta,
        videoKey.isAcceptableOrUnknown(data['video_key']!, _videoKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_videoKeyMeta);
    }
    if (data.containsKey('youtube_video_id')) {
      context.handle(
        _youtubeVideoIdMeta,
        youtubeVideoId.isAcceptableOrUnknown(
          data['youtube_video_id']!,
          _youtubeVideoIdMeta,
        ),
      );
    }
    if (data.containsKey('identity_confidence')) {
      context.handle(
        _identityConfidenceMeta,
        identityConfidence.isAcceptableOrUnknown(
          data['identity_confidence']!,
          _identityConfidenceMeta,
        ),
      );
    }
    if (data.containsKey('channel_id')) {
      context.handle(
        _channelIdMeta,
        channelId.isAcceptableOrUnknown(data['channel_id']!, _channelIdMeta),
      );
    }
    if (data.containsKey('current_title')) {
      context.handle(
        _currentTitleMeta,
        currentTitle.isAcceptableOrUnknown(
          data['current_title']!,
          _currentTitleMeta,
        ),
      );
    }
    if (data.containsKey('product')) {
      context.handle(
        _productMeta,
        product.isAcceptableOrUnknown(data['product']!, _productMeta),
      );
    } else if (isInserting) {
      context.missing(_productMeta);
    }
    if (data.containsKey('last_seen_at')) {
      context.handle(
        _lastSeenAtMeta,
        lastSeenAt.isAcceptableOrUnknown(
          data['last_seen_at']!,
          _lastSeenAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastSeenAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VideoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VideoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      videoKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}video_key'],
      )!,
      youtubeVideoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}youtube_video_id'],
      ),
      identityConfidence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}identity_confidence'],
      )!,
      channelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}channel_id'],
      ),
      currentTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}current_title'],
      ),
      product: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product'],
      )!,
      lastSeenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_seen_at'],
      )!,
    );
  }

  @override
  $VideosTable createAlias(String alias) {
    return $VideosTable(attachedDatabase, alias);
  }
}

class VideoRow extends DataClass implements Insertable<VideoRow> {
  final int id;
  final String videoKey;
  final String? youtubeVideoId;
  final String identityConfidence;
  final int? channelId;
  final String? currentTitle;
  final String product;

  /// Time of the most recent event; decides which title is "current".
  final int lastSeenAt;
  const VideoRow({
    required this.id,
    required this.videoKey,
    this.youtubeVideoId,
    required this.identityConfidence,
    this.channelId,
    this.currentTitle,
    required this.product,
    required this.lastSeenAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['video_key'] = Variable<String>(videoKey);
    if (!nullToAbsent || youtubeVideoId != null) {
      map['youtube_video_id'] = Variable<String>(youtubeVideoId);
    }
    map['identity_confidence'] = Variable<String>(identityConfidence);
    if (!nullToAbsent || channelId != null) {
      map['channel_id'] = Variable<int>(channelId);
    }
    if (!nullToAbsent || currentTitle != null) {
      map['current_title'] = Variable<String>(currentTitle);
    }
    map['product'] = Variable<String>(product);
    map['last_seen_at'] = Variable<int>(lastSeenAt);
    return map;
  }

  VideosCompanion toCompanion(bool nullToAbsent) {
    return VideosCompanion(
      id: Value(id),
      videoKey: Value(videoKey),
      youtubeVideoId: youtubeVideoId == null && nullToAbsent
          ? const Value.absent()
          : Value(youtubeVideoId),
      identityConfidence: Value(identityConfidence),
      channelId: channelId == null && nullToAbsent
          ? const Value.absent()
          : Value(channelId),
      currentTitle: currentTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(currentTitle),
      product: Value(product),
      lastSeenAt: Value(lastSeenAt),
    );
  }

  factory VideoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VideoRow(
      id: serializer.fromJson<int>(json['id']),
      videoKey: serializer.fromJson<String>(json['videoKey']),
      youtubeVideoId: serializer.fromJson<String?>(json['youtubeVideoId']),
      identityConfidence: serializer.fromJson<String>(
        json['identityConfidence'],
      ),
      channelId: serializer.fromJson<int?>(json['channelId']),
      currentTitle: serializer.fromJson<String?>(json['currentTitle']),
      product: serializer.fromJson<String>(json['product']),
      lastSeenAt: serializer.fromJson<int>(json['lastSeenAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'videoKey': serializer.toJson<String>(videoKey),
      'youtubeVideoId': serializer.toJson<String?>(youtubeVideoId),
      'identityConfidence': serializer.toJson<String>(identityConfidence),
      'channelId': serializer.toJson<int?>(channelId),
      'currentTitle': serializer.toJson<String?>(currentTitle),
      'product': serializer.toJson<String>(product),
      'lastSeenAt': serializer.toJson<int>(lastSeenAt),
    };
  }

  VideoRow copyWith({
    int? id,
    String? videoKey,
    Value<String?> youtubeVideoId = const Value.absent(),
    String? identityConfidence,
    Value<int?> channelId = const Value.absent(),
    Value<String?> currentTitle = const Value.absent(),
    String? product,
    int? lastSeenAt,
  }) => VideoRow(
    id: id ?? this.id,
    videoKey: videoKey ?? this.videoKey,
    youtubeVideoId: youtubeVideoId.present
        ? youtubeVideoId.value
        : this.youtubeVideoId,
    identityConfidence: identityConfidence ?? this.identityConfidence,
    channelId: channelId.present ? channelId.value : this.channelId,
    currentTitle: currentTitle.present ? currentTitle.value : this.currentTitle,
    product: product ?? this.product,
    lastSeenAt: lastSeenAt ?? this.lastSeenAt,
  );
  VideoRow copyWithCompanion(VideosCompanion data) {
    return VideoRow(
      id: data.id.present ? data.id.value : this.id,
      videoKey: data.videoKey.present ? data.videoKey.value : this.videoKey,
      youtubeVideoId: data.youtubeVideoId.present
          ? data.youtubeVideoId.value
          : this.youtubeVideoId,
      identityConfidence: data.identityConfidence.present
          ? data.identityConfidence.value
          : this.identityConfidence,
      channelId: data.channelId.present ? data.channelId.value : this.channelId,
      currentTitle: data.currentTitle.present
          ? data.currentTitle.value
          : this.currentTitle,
      product: data.product.present ? data.product.value : this.product,
      lastSeenAt: data.lastSeenAt.present
          ? data.lastSeenAt.value
          : this.lastSeenAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VideoRow(')
          ..write('id: $id, ')
          ..write('videoKey: $videoKey, ')
          ..write('youtubeVideoId: $youtubeVideoId, ')
          ..write('identityConfidence: $identityConfidence, ')
          ..write('channelId: $channelId, ')
          ..write('currentTitle: $currentTitle, ')
          ..write('product: $product, ')
          ..write('lastSeenAt: $lastSeenAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    videoKey,
    youtubeVideoId,
    identityConfidence,
    channelId,
    currentTitle,
    product,
    lastSeenAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VideoRow &&
          other.id == this.id &&
          other.videoKey == this.videoKey &&
          other.youtubeVideoId == this.youtubeVideoId &&
          other.identityConfidence == this.identityConfidence &&
          other.channelId == this.channelId &&
          other.currentTitle == this.currentTitle &&
          other.product == this.product &&
          other.lastSeenAt == this.lastSeenAt);
}

class VideosCompanion extends UpdateCompanion<VideoRow> {
  final Value<int> id;
  final Value<String> videoKey;
  final Value<String?> youtubeVideoId;
  final Value<String> identityConfidence;
  final Value<int?> channelId;
  final Value<String?> currentTitle;
  final Value<String> product;
  final Value<int> lastSeenAt;
  const VideosCompanion({
    this.id = const Value.absent(),
    this.videoKey = const Value.absent(),
    this.youtubeVideoId = const Value.absent(),
    this.identityConfidence = const Value.absent(),
    this.channelId = const Value.absent(),
    this.currentTitle = const Value.absent(),
    this.product = const Value.absent(),
    this.lastSeenAt = const Value.absent(),
  });
  VideosCompanion.insert({
    this.id = const Value.absent(),
    required String videoKey,
    this.youtubeVideoId = const Value.absent(),
    this.identityConfidence = const Value.absent(),
    this.channelId = const Value.absent(),
    this.currentTitle = const Value.absent(),
    required String product,
    required int lastSeenAt,
  }) : videoKey = Value(videoKey),
       product = Value(product),
       lastSeenAt = Value(lastSeenAt);
  static Insertable<VideoRow> custom({
    Expression<int>? id,
    Expression<String>? videoKey,
    Expression<String>? youtubeVideoId,
    Expression<String>? identityConfidence,
    Expression<int>? channelId,
    Expression<String>? currentTitle,
    Expression<String>? product,
    Expression<int>? lastSeenAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (videoKey != null) 'video_key': videoKey,
      if (youtubeVideoId != null) 'youtube_video_id': youtubeVideoId,
      if (identityConfidence != null) 'identity_confidence': identityConfidence,
      if (channelId != null) 'channel_id': channelId,
      if (currentTitle != null) 'current_title': currentTitle,
      if (product != null) 'product': product,
      if (lastSeenAt != null) 'last_seen_at': lastSeenAt,
    });
  }

  VideosCompanion copyWith({
    Value<int>? id,
    Value<String>? videoKey,
    Value<String?>? youtubeVideoId,
    Value<String>? identityConfidence,
    Value<int?>? channelId,
    Value<String?>? currentTitle,
    Value<String>? product,
    Value<int>? lastSeenAt,
  }) {
    return VideosCompanion(
      id: id ?? this.id,
      videoKey: videoKey ?? this.videoKey,
      youtubeVideoId: youtubeVideoId ?? this.youtubeVideoId,
      identityConfidence: identityConfidence ?? this.identityConfidence,
      channelId: channelId ?? this.channelId,
      currentTitle: currentTitle ?? this.currentTitle,
      product: product ?? this.product,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (videoKey.present) {
      map['video_key'] = Variable<String>(videoKey.value);
    }
    if (youtubeVideoId.present) {
      map['youtube_video_id'] = Variable<String>(youtubeVideoId.value);
    }
    if (identityConfidence.present) {
      map['identity_confidence'] = Variable<String>(identityConfidence.value);
    }
    if (channelId.present) {
      map['channel_id'] = Variable<int>(channelId.value);
    }
    if (currentTitle.present) {
      map['current_title'] = Variable<String>(currentTitle.value);
    }
    if (product.present) {
      map['product'] = Variable<String>(product.value);
    }
    if (lastSeenAt.present) {
      map['last_seen_at'] = Variable<int>(lastSeenAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VideosCompanion(')
          ..write('id: $id, ')
          ..write('videoKey: $videoKey, ')
          ..write('youtubeVideoId: $youtubeVideoId, ')
          ..write('identityConfidence: $identityConfidence, ')
          ..write('channelId: $channelId, ')
          ..write('currentTitle: $currentTitle, ')
          ..write('product: $product, ')
          ..write('lastSeenAt: $lastSeenAt')
          ..write(')'))
        .toString();
  }
}

class $VideoTitlesTable extends VideoTitles
    with TableInfo<$VideoTitlesTable, VideoTitleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VideoTitlesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _videoIdMeta = const VerificationMeta(
    'videoId',
  );
  @override
  late final GeneratedColumn<int> videoId = GeneratedColumn<int>(
    'video_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES videos (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _firstSeenAtMeta = const VerificationMeta(
    'firstSeenAt',
  );
  @override
  late final GeneratedColumn<int> firstSeenAt = GeneratedColumn<int>(
    'first_seen_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [videoId, title, firstSeenAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'video_titles';
  @override
  VerificationContext validateIntegrity(
    Insertable<VideoTitleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('video_id')) {
      context.handle(
        _videoIdMeta,
        videoId.isAcceptableOrUnknown(data['video_id']!, _videoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_videoIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('first_seen_at')) {
      context.handle(
        _firstSeenAtMeta,
        firstSeenAt.isAcceptableOrUnknown(
          data['first_seen_at']!,
          _firstSeenAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_firstSeenAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {videoId, title};
  @override
  VideoTitleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VideoTitleRow(
      videoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}video_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      firstSeenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}first_seen_at'],
      )!,
    );
  }

  @override
  $VideoTitlesTable createAlias(String alias) {
    return $VideoTitlesTable(attachedDatabase, alias);
  }
}

class VideoTitleRow extends DataClass implements Insertable<VideoTitleRow> {
  final int videoId;
  final String title;
  final int firstSeenAt;
  const VideoTitleRow({
    required this.videoId,
    required this.title,
    required this.firstSeenAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['video_id'] = Variable<int>(videoId);
    map['title'] = Variable<String>(title);
    map['first_seen_at'] = Variable<int>(firstSeenAt);
    return map;
  }

  VideoTitlesCompanion toCompanion(bool nullToAbsent) {
    return VideoTitlesCompanion(
      videoId: Value(videoId),
      title: Value(title),
      firstSeenAt: Value(firstSeenAt),
    );
  }

  factory VideoTitleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VideoTitleRow(
      videoId: serializer.fromJson<int>(json['videoId']),
      title: serializer.fromJson<String>(json['title']),
      firstSeenAt: serializer.fromJson<int>(json['firstSeenAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'videoId': serializer.toJson<int>(videoId),
      'title': serializer.toJson<String>(title),
      'firstSeenAt': serializer.toJson<int>(firstSeenAt),
    };
  }

  VideoTitleRow copyWith({int? videoId, String? title, int? firstSeenAt}) =>
      VideoTitleRow(
        videoId: videoId ?? this.videoId,
        title: title ?? this.title,
        firstSeenAt: firstSeenAt ?? this.firstSeenAt,
      );
  VideoTitleRow copyWithCompanion(VideoTitlesCompanion data) {
    return VideoTitleRow(
      videoId: data.videoId.present ? data.videoId.value : this.videoId,
      title: data.title.present ? data.title.value : this.title,
      firstSeenAt: data.firstSeenAt.present
          ? data.firstSeenAt.value
          : this.firstSeenAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VideoTitleRow(')
          ..write('videoId: $videoId, ')
          ..write('title: $title, ')
          ..write('firstSeenAt: $firstSeenAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(videoId, title, firstSeenAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VideoTitleRow &&
          other.videoId == this.videoId &&
          other.title == this.title &&
          other.firstSeenAt == this.firstSeenAt);
}

class VideoTitlesCompanion extends UpdateCompanion<VideoTitleRow> {
  final Value<int> videoId;
  final Value<String> title;
  final Value<int> firstSeenAt;
  final Value<int> rowid;
  const VideoTitlesCompanion({
    this.videoId = const Value.absent(),
    this.title = const Value.absent(),
    this.firstSeenAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VideoTitlesCompanion.insert({
    required int videoId,
    required String title,
    required int firstSeenAt,
    this.rowid = const Value.absent(),
  }) : videoId = Value(videoId),
       title = Value(title),
       firstSeenAt = Value(firstSeenAt);
  static Insertable<VideoTitleRow> custom({
    Expression<int>? videoId,
    Expression<String>? title,
    Expression<int>? firstSeenAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (videoId != null) 'video_id': videoId,
      if (title != null) 'title': title,
      if (firstSeenAt != null) 'first_seen_at': firstSeenAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VideoTitlesCompanion copyWith({
    Value<int>? videoId,
    Value<String>? title,
    Value<int>? firstSeenAt,
    Value<int>? rowid,
  }) {
    return VideoTitlesCompanion(
      videoId: videoId ?? this.videoId,
      title: title ?? this.title,
      firstSeenAt: firstSeenAt ?? this.firstSeenAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (videoId.present) {
      map['video_id'] = Variable<int>(videoId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (firstSeenAt.present) {
      map['first_seen_at'] = Variable<int>(firstSeenAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VideoTitlesCompanion(')
          ..write('videoId: $videoId, ')
          ..write('title: $title, ')
          ..write('firstSeenAt: $firstSeenAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WatchEventsTable extends WatchEvents
    with TableInfo<$WatchEventsTable, WatchEventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WatchEventsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _eventKeyMeta = const VerificationMeta(
    'eventKey',
  );
  @override
  late final GeneratedColumn<String> eventKey = GeneratedColumn<String>(
    'event_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _videoIdMeta = const VerificationMeta(
    'videoId',
  );
  @override
  late final GeneratedColumn<int> videoId = GeneratedColumn<int>(
    'video_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES videos (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _watchedAtUtcMeta = const VerificationMeta(
    'watchedAtUtc',
  );
  @override
  late final GeneratedColumn<int> watchedAtUtc = GeneratedColumn<int>(
    'watched_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rawTimeMeta = const VerificationMeta(
    'rawTime',
  );
  @override
  late final GeneratedColumn<String> rawTime = GeneratedColumn<String>(
    'raw_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productMeta = const VerificationMeta(
    'product',
  );
  @override
  late final GeneratedColumn<String> product = GeneratedColumn<String>(
    'product',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isAdMeta = const VerificationMeta('isAd');
  @override
  late final GeneratedColumn<bool> isAd = GeneratedColumn<bool>(
    'is_ad',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_ad" IN (0, 1))',
    ),
  );
  static const VerificationMeta _firstImportIdMeta = const VerificationMeta(
    'firstImportId',
  );
  @override
  late final GeneratedColumn<int> firstImportId = GeneratedColumn<int>(
    'first_import_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES imports (id) ON DELETE SET NULL',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    eventKey,
    videoId,
    watchedAtUtc,
    rawTime,
    product,
    isAd,
    firstImportId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'watch_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<WatchEventRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('event_key')) {
      context.handle(
        _eventKeyMeta,
        eventKey.isAcceptableOrUnknown(data['event_key']!, _eventKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_eventKeyMeta);
    }
    if (data.containsKey('video_id')) {
      context.handle(
        _videoIdMeta,
        videoId.isAcceptableOrUnknown(data['video_id']!, _videoIdMeta),
      );
    }
    if (data.containsKey('watched_at_utc')) {
      context.handle(
        _watchedAtUtcMeta,
        watchedAtUtc.isAcceptableOrUnknown(
          data['watched_at_utc']!,
          _watchedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_watchedAtUtcMeta);
    }
    if (data.containsKey('raw_time')) {
      context.handle(
        _rawTimeMeta,
        rawTime.isAcceptableOrUnknown(data['raw_time']!, _rawTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_rawTimeMeta);
    }
    if (data.containsKey('product')) {
      context.handle(
        _productMeta,
        product.isAcceptableOrUnknown(data['product']!, _productMeta),
      );
    } else if (isInserting) {
      context.missing(_productMeta);
    }
    if (data.containsKey('is_ad')) {
      context.handle(
        _isAdMeta,
        isAd.isAcceptableOrUnknown(data['is_ad']!, _isAdMeta),
      );
    } else if (isInserting) {
      context.missing(_isAdMeta);
    }
    if (data.containsKey('first_import_id')) {
      context.handle(
        _firstImportIdMeta,
        firstImportId.isAcceptableOrUnknown(
          data['first_import_id']!,
          _firstImportIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WatchEventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WatchEventRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      eventKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_key'],
      )!,
      videoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}video_id'],
      ),
      watchedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}watched_at_utc'],
      )!,
      rawTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_time'],
      )!,
      product: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product'],
      )!,
      isAd: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_ad'],
      )!,
      firstImportId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}first_import_id'],
      ),
    );
  }

  @override
  $WatchEventsTable createAlias(String alias) {
    return $WatchEventsTable(attachedDatabase, alias);
  }
}

class WatchEventRow extends DataClass implements Insertable<WatchEventRow> {
  final int id;
  final String eventKey;

  /// Null for removed/unavailable videos.
  final int? videoId;
  final int watchedAtUtc;
  final String rawTime;
  final String product;
  final bool isAd;
  final int? firstImportId;
  const WatchEventRow({
    required this.id,
    required this.eventKey,
    this.videoId,
    required this.watchedAtUtc,
    required this.rawTime,
    required this.product,
    required this.isAd,
    this.firstImportId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['event_key'] = Variable<String>(eventKey);
    if (!nullToAbsent || videoId != null) {
      map['video_id'] = Variable<int>(videoId);
    }
    map['watched_at_utc'] = Variable<int>(watchedAtUtc);
    map['raw_time'] = Variable<String>(rawTime);
    map['product'] = Variable<String>(product);
    map['is_ad'] = Variable<bool>(isAd);
    if (!nullToAbsent || firstImportId != null) {
      map['first_import_id'] = Variable<int>(firstImportId);
    }
    return map;
  }

  WatchEventsCompanion toCompanion(bool nullToAbsent) {
    return WatchEventsCompanion(
      id: Value(id),
      eventKey: Value(eventKey),
      videoId: videoId == null && nullToAbsent
          ? const Value.absent()
          : Value(videoId),
      watchedAtUtc: Value(watchedAtUtc),
      rawTime: Value(rawTime),
      product: Value(product),
      isAd: Value(isAd),
      firstImportId: firstImportId == null && nullToAbsent
          ? const Value.absent()
          : Value(firstImportId),
    );
  }

  factory WatchEventRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WatchEventRow(
      id: serializer.fromJson<int>(json['id']),
      eventKey: serializer.fromJson<String>(json['eventKey']),
      videoId: serializer.fromJson<int?>(json['videoId']),
      watchedAtUtc: serializer.fromJson<int>(json['watchedAtUtc']),
      rawTime: serializer.fromJson<String>(json['rawTime']),
      product: serializer.fromJson<String>(json['product']),
      isAd: serializer.fromJson<bool>(json['isAd']),
      firstImportId: serializer.fromJson<int?>(json['firstImportId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'eventKey': serializer.toJson<String>(eventKey),
      'videoId': serializer.toJson<int?>(videoId),
      'watchedAtUtc': serializer.toJson<int>(watchedAtUtc),
      'rawTime': serializer.toJson<String>(rawTime),
      'product': serializer.toJson<String>(product),
      'isAd': serializer.toJson<bool>(isAd),
      'firstImportId': serializer.toJson<int?>(firstImportId),
    };
  }

  WatchEventRow copyWith({
    int? id,
    String? eventKey,
    Value<int?> videoId = const Value.absent(),
    int? watchedAtUtc,
    String? rawTime,
    String? product,
    bool? isAd,
    Value<int?> firstImportId = const Value.absent(),
  }) => WatchEventRow(
    id: id ?? this.id,
    eventKey: eventKey ?? this.eventKey,
    videoId: videoId.present ? videoId.value : this.videoId,
    watchedAtUtc: watchedAtUtc ?? this.watchedAtUtc,
    rawTime: rawTime ?? this.rawTime,
    product: product ?? this.product,
    isAd: isAd ?? this.isAd,
    firstImportId: firstImportId.present
        ? firstImportId.value
        : this.firstImportId,
  );
  WatchEventRow copyWithCompanion(WatchEventsCompanion data) {
    return WatchEventRow(
      id: data.id.present ? data.id.value : this.id,
      eventKey: data.eventKey.present ? data.eventKey.value : this.eventKey,
      videoId: data.videoId.present ? data.videoId.value : this.videoId,
      watchedAtUtc: data.watchedAtUtc.present
          ? data.watchedAtUtc.value
          : this.watchedAtUtc,
      rawTime: data.rawTime.present ? data.rawTime.value : this.rawTime,
      product: data.product.present ? data.product.value : this.product,
      isAd: data.isAd.present ? data.isAd.value : this.isAd,
      firstImportId: data.firstImportId.present
          ? data.firstImportId.value
          : this.firstImportId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WatchEventRow(')
          ..write('id: $id, ')
          ..write('eventKey: $eventKey, ')
          ..write('videoId: $videoId, ')
          ..write('watchedAtUtc: $watchedAtUtc, ')
          ..write('rawTime: $rawTime, ')
          ..write('product: $product, ')
          ..write('isAd: $isAd, ')
          ..write('firstImportId: $firstImportId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    eventKey,
    videoId,
    watchedAtUtc,
    rawTime,
    product,
    isAd,
    firstImportId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WatchEventRow &&
          other.id == this.id &&
          other.eventKey == this.eventKey &&
          other.videoId == this.videoId &&
          other.watchedAtUtc == this.watchedAtUtc &&
          other.rawTime == this.rawTime &&
          other.product == this.product &&
          other.isAd == this.isAd &&
          other.firstImportId == this.firstImportId);
}

class WatchEventsCompanion extends UpdateCompanion<WatchEventRow> {
  final Value<int> id;
  final Value<String> eventKey;
  final Value<int?> videoId;
  final Value<int> watchedAtUtc;
  final Value<String> rawTime;
  final Value<String> product;
  final Value<bool> isAd;
  final Value<int?> firstImportId;
  const WatchEventsCompanion({
    this.id = const Value.absent(),
    this.eventKey = const Value.absent(),
    this.videoId = const Value.absent(),
    this.watchedAtUtc = const Value.absent(),
    this.rawTime = const Value.absent(),
    this.product = const Value.absent(),
    this.isAd = const Value.absent(),
    this.firstImportId = const Value.absent(),
  });
  WatchEventsCompanion.insert({
    this.id = const Value.absent(),
    required String eventKey,
    this.videoId = const Value.absent(),
    required int watchedAtUtc,
    required String rawTime,
    required String product,
    required bool isAd,
    this.firstImportId = const Value.absent(),
  }) : eventKey = Value(eventKey),
       watchedAtUtc = Value(watchedAtUtc),
       rawTime = Value(rawTime),
       product = Value(product),
       isAd = Value(isAd);
  static Insertable<WatchEventRow> custom({
    Expression<int>? id,
    Expression<String>? eventKey,
    Expression<int>? videoId,
    Expression<int>? watchedAtUtc,
    Expression<String>? rawTime,
    Expression<String>? product,
    Expression<bool>? isAd,
    Expression<int>? firstImportId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (eventKey != null) 'event_key': eventKey,
      if (videoId != null) 'video_id': videoId,
      if (watchedAtUtc != null) 'watched_at_utc': watchedAtUtc,
      if (rawTime != null) 'raw_time': rawTime,
      if (product != null) 'product': product,
      if (isAd != null) 'is_ad': isAd,
      if (firstImportId != null) 'first_import_id': firstImportId,
    });
  }

  WatchEventsCompanion copyWith({
    Value<int>? id,
    Value<String>? eventKey,
    Value<int?>? videoId,
    Value<int>? watchedAtUtc,
    Value<String>? rawTime,
    Value<String>? product,
    Value<bool>? isAd,
    Value<int?>? firstImportId,
  }) {
    return WatchEventsCompanion(
      id: id ?? this.id,
      eventKey: eventKey ?? this.eventKey,
      videoId: videoId ?? this.videoId,
      watchedAtUtc: watchedAtUtc ?? this.watchedAtUtc,
      rawTime: rawTime ?? this.rawTime,
      product: product ?? this.product,
      isAd: isAd ?? this.isAd,
      firstImportId: firstImportId ?? this.firstImportId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (eventKey.present) {
      map['event_key'] = Variable<String>(eventKey.value);
    }
    if (videoId.present) {
      map['video_id'] = Variable<int>(videoId.value);
    }
    if (watchedAtUtc.present) {
      map['watched_at_utc'] = Variable<int>(watchedAtUtc.value);
    }
    if (rawTime.present) {
      map['raw_time'] = Variable<String>(rawTime.value);
    }
    if (product.present) {
      map['product'] = Variable<String>(product.value);
    }
    if (isAd.present) {
      map['is_ad'] = Variable<bool>(isAd.value);
    }
    if (firstImportId.present) {
      map['first_import_id'] = Variable<int>(firstImportId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WatchEventsCompanion(')
          ..write('id: $id, ')
          ..write('eventKey: $eventKey, ')
          ..write('videoId: $videoId, ')
          ..write('watchedAtUtc: $watchedAtUtc, ')
          ..write('rawTime: $rawTime, ')
          ..write('product: $product, ')
          ..write('isAd: $isAd, ')
          ..write('firstImportId: $firstImportId')
          ..write(')'))
        .toString();
  }
}

class $EventImportSourcesTable extends EventImportSources
    with TableInfo<$EventImportSourcesTable, EventImportSourceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventImportSourcesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  @override
  late final GeneratedColumn<int> eventId = GeneratedColumn<int>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES watch_events (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _importIdMeta = const VerificationMeta(
    'importId',
  );
  @override
  late final GeneratedColumn<int> importId = GeneratedColumn<int>(
    'import_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES imports (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [eventId, importId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'event_import_sources';
  @override
  VerificationContext validateIntegrity(
    Insertable<EventImportSourceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('import_id')) {
      context.handle(
        _importIdMeta,
        importId.isAcceptableOrUnknown(data['import_id']!, _importIdMeta),
      );
    } else if (isInserting) {
      context.missing(_importIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {eventId, importId};
  @override
  EventImportSourceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EventImportSourceRow(
      eventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}event_id'],
      )!,
      importId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}import_id'],
      )!,
    );
  }

  @override
  $EventImportSourcesTable createAlias(String alias) {
    return $EventImportSourcesTable(attachedDatabase, alias);
  }
}

class EventImportSourceRow extends DataClass
    implements Insertable<EventImportSourceRow> {
  final int eventId;
  final int importId;
  const EventImportSourceRow({required this.eventId, required this.importId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['event_id'] = Variable<int>(eventId);
    map['import_id'] = Variable<int>(importId);
    return map;
  }

  EventImportSourcesCompanion toCompanion(bool nullToAbsent) {
    return EventImportSourcesCompanion(
      eventId: Value(eventId),
      importId: Value(importId),
    );
  }

  factory EventImportSourceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EventImportSourceRow(
      eventId: serializer.fromJson<int>(json['eventId']),
      importId: serializer.fromJson<int>(json['importId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'eventId': serializer.toJson<int>(eventId),
      'importId': serializer.toJson<int>(importId),
    };
  }

  EventImportSourceRow copyWith({int? eventId, int? importId}) =>
      EventImportSourceRow(
        eventId: eventId ?? this.eventId,
        importId: importId ?? this.importId,
      );
  EventImportSourceRow copyWithCompanion(EventImportSourcesCompanion data) {
    return EventImportSourceRow(
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      importId: data.importId.present ? data.importId.value : this.importId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EventImportSourceRow(')
          ..write('eventId: $eventId, ')
          ..write('importId: $importId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(eventId, importId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EventImportSourceRow &&
          other.eventId == this.eventId &&
          other.importId == this.importId);
}

class EventImportSourcesCompanion
    extends UpdateCompanion<EventImportSourceRow> {
  final Value<int> eventId;
  final Value<int> importId;
  final Value<int> rowid;
  const EventImportSourcesCompanion({
    this.eventId = const Value.absent(),
    this.importId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EventImportSourcesCompanion.insert({
    required int eventId,
    required int importId,
    this.rowid = const Value.absent(),
  }) : eventId = Value(eventId),
       importId = Value(importId);
  static Insertable<EventImportSourceRow> custom({
    Expression<int>? eventId,
    Expression<int>? importId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (eventId != null) 'event_id': eventId,
      if (importId != null) 'import_id': importId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EventImportSourcesCompanion copyWith({
    Value<int>? eventId,
    Value<int>? importId,
    Value<int>? rowid,
  }) {
    return EventImportSourcesCompanion(
      eventId: eventId ?? this.eventId,
      importId: importId ?? this.importId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (eventId.present) {
      map['event_id'] = Variable<int>(eventId.value);
    }
    if (importId.present) {
      map['import_id'] = Variable<int>(importId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventImportSourcesCompanion(')
          ..write('eventId: $eventId, ')
          ..write('importId: $importId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ImportsTable imports = $ImportsTable(this);
  late final $ChannelsTable channels = $ChannelsTable(this);
  late final $VideosTable videos = $VideosTable(this);
  late final $VideoTitlesTable videoTitles = $VideoTitlesTable(this);
  late final $WatchEventsTable watchEvents = $WatchEventsTable(this);
  late final $EventImportSourcesTable eventImportSources =
      $EventImportSourcesTable(this);
  late final Index idxEventsTime = Index(
    'idx_events_time',
    'CREATE INDEX idx_events_time ON watch_events (watched_at_utc)',
  );
  late final Index idxEventsVideoTime = Index(
    'idx_events_video_time',
    'CREATE INDEX idx_events_video_time ON watch_events (video_id, watched_at_utc)',
  );
  late final Index idxEventsFilterTime = Index(
    'idx_events_filter_time',
    'CREATE INDEX idx_events_filter_time ON watch_events (product, is_ad, watched_at_utc)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    imports,
    channels,
    videos,
    videoTitles,
    watchEvents,
    eventImportSources,
    idxEventsTime,
    idxEventsVideoTime,
    idxEventsFilterTime,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'channels',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('videos', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'videos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('video_titles', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'videos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('watch_events', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'imports',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('watch_events', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'watch_events',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('event_import_sources', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'imports',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('event_import_sources', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ImportsTableCreateCompanionBuilder = ImportsCompanion Function({
  Value<int> id,
  required int startedAt,
  Value<int?> finishedAt,
  required String sourceDisplayName,
  required String sourceKind,
  required String parserVersion,
  Value<String?> titlePrefix,
  required String status,
  Value<int> recordsTotal,
  Value<int> eventsNew,
  Value<int> eventsExisting,
  Value<int> skipped,
});
typedef $$ImportsTableUpdateCompanionBuilder = ImportsCompanion Function({
  Value<int> id,
  Value<int> startedAt,
  Value<int?> finishedAt,
  Value<String> sourceDisplayName,
  Value<String> sourceKind,
  Value<String> parserVersion,
  Value<String?> titlePrefix,
  Value<String> status,
  Value<int> recordsTotal,
  Value<int> eventsNew,
  Value<int> eventsExisting,
  Value<int> skipped,
});

final class $$ImportsTableReferences
    extends BaseReferences<_$AppDatabase, $ImportsTable, ImportRow> {
  $$ImportsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$WatchEventsTable, List<WatchEventRow>>
  _watchEventsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.watchEvents,
    aliasName: 'imports__id__watch_events__first_import_id',
  );

  $$WatchEventsTableProcessedTableManager get watchEventsRefs {
    final manager = $$WatchEventsTableTableManager(
      $_db,
      $_db.watchEvents,
    ).filter((f) => f.firstImportId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_watchEventsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $EventImportSourcesTable,
    List<EventImportSourceRow>
  >
  _eventImportSourcesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.eventImportSources,
        aliasName: 'imports__id__event_import_sources__import_id',
      );

  $$EventImportSourcesTableProcessedTableManager get eventImportSourcesRefs {
    final manager = $$EventImportSourcesTableTableManager(
      $_db,
      $_db.eventImportSources,
    ).filter((f) => f.importId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _eventImportSourcesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ImportsTableFilterComposer
    extends Composer<_$AppDatabase, $ImportsTable> {
  $$ImportsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceDisplayName => $composableBuilder(
    column: $table.sourceDisplayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceKind => $composableBuilder(
    column: $table.sourceKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parserVersion => $composableBuilder(
    column: $table.parserVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titlePrefix => $composableBuilder(
    column: $table.titlePrefix,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordsTotal => $composableBuilder(
    column: $table.recordsTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eventsNew => $composableBuilder(
    column: $table.eventsNew,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eventsExisting => $composableBuilder(
    column: $table.eventsExisting,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get skipped => $composableBuilder(
    column: $table.skipped,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> watchEventsRefs(
    Expression<bool> Function($$WatchEventsTableFilterComposer f) f,
  ) {
    final $$WatchEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.watchEvents,
      getReferencedColumn: (t) => t.firstImportId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WatchEventsTableFilterComposer(
            $db: $db,
            $table: $db.watchEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> eventImportSourcesRefs(
    Expression<bool> Function($$EventImportSourcesTableFilterComposer f) f,
  ) {
    final $$EventImportSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.eventImportSources,
      getReferencedColumn: (t) => t.importId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventImportSourcesTableFilterComposer(
            $db: $db,
            $table: $db.eventImportSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ImportsTableOrderingComposer
    extends Composer<_$AppDatabase, $ImportsTable> {
  $$ImportsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceDisplayName => $composableBuilder(
    column: $table.sourceDisplayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceKind => $composableBuilder(
    column: $table.sourceKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parserVersion => $composableBuilder(
    column: $table.parserVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titlePrefix => $composableBuilder(
    column: $table.titlePrefix,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordsTotal => $composableBuilder(
    column: $table.recordsTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eventsNew => $composableBuilder(
    column: $table.eventsNew,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eventsExisting => $composableBuilder(
    column: $table.eventsExisting,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get skipped => $composableBuilder(
    column: $table.skipped,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ImportsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ImportsTable> {
  $$ImportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceDisplayName => $composableBuilder(
    column: $table.sourceDisplayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceKind => $composableBuilder(
    column: $table.sourceKind,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parserVersion => $composableBuilder(
    column: $table.parserVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get titlePrefix => $composableBuilder(
    column: $table.titlePrefix,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get recordsTotal => $composableBuilder(
    column: $table.recordsTotal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get eventsNew =>
      $composableBuilder(column: $table.eventsNew, builder: (column) => column);

  GeneratedColumn<int> get eventsExisting => $composableBuilder(
    column: $table.eventsExisting,
    builder: (column) => column,
  );

  GeneratedColumn<int> get skipped =>
      $composableBuilder(column: $table.skipped, builder: (column) => column);

  Expression<T> watchEventsRefs<T extends Object>(
    Expression<T> Function($$WatchEventsTableAnnotationComposer a) f,
  ) {
    final $$WatchEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.watchEvents,
      getReferencedColumn: (t) => t.firstImportId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WatchEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.watchEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> eventImportSourcesRefs<T extends Object>(
    Expression<T> Function($$EventImportSourcesTableAnnotationComposer a) f,
  ) {
    final $$EventImportSourcesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.eventImportSources,
          getReferencedColumn: (t) => t.importId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EventImportSourcesTableAnnotationComposer(
                $db: $db,
                $table: $db.eventImportSources,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ImportsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ImportsTable,
          ImportRow,
          $$ImportsTableFilterComposer,
          $$ImportsTableOrderingComposer,
          $$ImportsTableAnnotationComposer,
          $$ImportsTableCreateCompanionBuilder,
          $$ImportsTableUpdateCompanionBuilder,
          (ImportRow, $$ImportsTableReferences),
          ImportRow,
          PrefetchHooks Function({
            bool watchEventsRefs,
            bool eventImportSourcesRefs,
          })
        > {
  $$ImportsTableTableManager(_$AppDatabase db, $ImportsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ImportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ImportsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ImportsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> startedAt = const Value.absent(),
                Value<int?> finishedAt = const Value.absent(),
                Value<String> sourceDisplayName = const Value.absent(),
                Value<String> sourceKind = const Value.absent(),
                Value<String> parserVersion = const Value.absent(),
                Value<String?> titlePrefix = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> recordsTotal = const Value.absent(),
                Value<int> eventsNew = const Value.absent(),
                Value<int> eventsExisting = const Value.absent(),
                Value<int> skipped = const Value.absent(),
              }) => ImportsCompanion(
                id: id,
                startedAt: startedAt,
                finishedAt: finishedAt,
                sourceDisplayName: sourceDisplayName,
                sourceKind: sourceKind,
                parserVersion: parserVersion,
                titlePrefix: titlePrefix,
                status: status,
                recordsTotal: recordsTotal,
                eventsNew: eventsNew,
                eventsExisting: eventsExisting,
                skipped: skipped,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int startedAt,
                Value<int?> finishedAt = const Value.absent(),
                required String sourceDisplayName,
                required String sourceKind,
                required String parserVersion,
                Value<String?> titlePrefix = const Value.absent(),
                required String status,
                Value<int> recordsTotal = const Value.absent(),
                Value<int> eventsNew = const Value.absent(),
                Value<int> eventsExisting = const Value.absent(),
                Value<int> skipped = const Value.absent(),
              }) => ImportsCompanion.insert(
                id: id,
                startedAt: startedAt,
                finishedAt: finishedAt,
                sourceDisplayName: sourceDisplayName,
                sourceKind: sourceKind,
                parserVersion: parserVersion,
                titlePrefix: titlePrefix,
                status: status,
                recordsTotal: recordsTotal,
                eventsNew: eventsNew,
                eventsExisting: eventsExisting,
                skipped: skipped,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ImportsTable, ImportRow>(table),
                  $$ImportsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({watchEventsRefs = false, eventImportSourcesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (watchEventsRefs) db.watchEvents,
                    if (eventImportSourcesRefs) db.eventImportSources,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (watchEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          ImportRow,
                          $ImportsTable,
                          WatchEventRow,
                          $WatchEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ImportsTableReferences
                              ._watchEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ImportsTableReferences(
                                db,
                                table,
                                p0,
                              ).watchEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'first_import_id',
                          typedResults: items,
                        ),
                      if (eventImportSourcesRefs)
                        await $_getPrefetchedDataByColumns<
                          ImportRow,
                          $ImportsTable,
                          EventImportSourceRow,
                          $EventImportSourcesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ImportsTableReferences
                              ._eventImportSourcesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ImportsTableReferences(
                                db,
                                table,
                                p0,
                              ).eventImportSourcesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'import_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ImportsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ImportsTable,
      ImportRow,
      $$ImportsTableFilterComposer,
      $$ImportsTableOrderingComposer,
      $$ImportsTableAnnotationComposer,
      $$ImportsTableCreateCompanionBuilder,
      $$ImportsTableUpdateCompanionBuilder,
      (ImportRow, $$ImportsTableReferences),
      ImportRow,
      PrefetchHooks Function({
        bool watchEventsRefs,
        bool eventImportSourcesRefs,
      })
    >;
typedef $$ChannelsTableCreateCompanionBuilder = ChannelsCompanion Function({
  Value<int> id,
  required String channelKey,
  Value<String?> youtubeChannelId,
  Value<String?> name,
  required int firstSeenAt,
  required int lastSeenAt,
});
typedef $$ChannelsTableUpdateCompanionBuilder = ChannelsCompanion Function({
  Value<int> id,
  Value<String> channelKey,
  Value<String?> youtubeChannelId,
  Value<String?> name,
  Value<int> firstSeenAt,
  Value<int> lastSeenAt,
});

final class $$ChannelsTableReferences
    extends BaseReferences<_$AppDatabase, $ChannelsTable, ChannelRow> {
  $$ChannelsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VideosTable, List<VideoRow>> _videosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.videos,
    aliasName: 'channels__id__videos__channel_id',
  );

  $$VideosTableProcessedTableManager get videosRefs {
    final manager = $$VideosTableTableManager(
      $_db,
      $_db.videos,
    ).filter((f) => f.channelId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_videosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ChannelsTableFilterComposer
    extends Composer<_$AppDatabase, $ChannelsTable> {
  $$ChannelsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get channelKey => $composableBuilder(
    column: $table.channelKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get youtubeChannelId => $composableBuilder(
    column: $table.youtubeChannelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get firstSeenAt => $composableBuilder(
    column: $table.firstSeenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> videosRefs(
    Expression<bool> Function($$VideosTableFilterComposer f) f,
  ) {
    final $$VideosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.channelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableFilterComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChannelsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChannelsTable> {
  $$ChannelsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get channelKey => $composableBuilder(
    column: $table.channelKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get youtubeChannelId => $composableBuilder(
    column: $table.youtubeChannelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get firstSeenAt => $composableBuilder(
    column: $table.firstSeenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChannelsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChannelsTable> {
  $$ChannelsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get channelKey => $composableBuilder(
    column: $table.channelKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get youtubeChannelId => $composableBuilder(
    column: $table.youtubeChannelId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get firstSeenAt => $composableBuilder(
    column: $table.firstSeenAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => column,
  );

  Expression<T> videosRefs<T extends Object>(
    Expression<T> Function($$VideosTableAnnotationComposer a) f,
  ) {
    final $$VideosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.channelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableAnnotationComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChannelsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChannelsTable,
          ChannelRow,
          $$ChannelsTableFilterComposer,
          $$ChannelsTableOrderingComposer,
          $$ChannelsTableAnnotationComposer,
          $$ChannelsTableCreateCompanionBuilder,
          $$ChannelsTableUpdateCompanionBuilder,
          (ChannelRow, $$ChannelsTableReferences),
          ChannelRow,
          PrefetchHooks Function({bool videosRefs})
        > {
  $$ChannelsTableTableManager(_$AppDatabase db, $ChannelsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChannelsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChannelsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChannelsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> channelKey = const Value.absent(),
                Value<String?> youtubeChannelId = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<int> firstSeenAt = const Value.absent(),
                Value<int> lastSeenAt = const Value.absent(),
              }) => ChannelsCompanion(
                id: id,
                channelKey: channelKey,
                youtubeChannelId: youtubeChannelId,
                name: name,
                firstSeenAt: firstSeenAt,
                lastSeenAt: lastSeenAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String channelKey,
                Value<String?> youtubeChannelId = const Value.absent(),
                Value<String?> name = const Value.absent(),
                required int firstSeenAt,
                required int lastSeenAt,
              }) => ChannelsCompanion.insert(
                id: id,
                channelKey: channelKey,
                youtubeChannelId: youtubeChannelId,
                name: name,
                firstSeenAt: firstSeenAt,
                lastSeenAt: lastSeenAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChannelsTable, ChannelRow>(table),
                  $$ChannelsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({videosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (videosRefs) db.videos],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (videosRefs)
                    await $_getPrefetchedDataByColumns<
                      ChannelRow,
                      $ChannelsTable,
                      VideoRow,
                      $VideosTable
                    >(
                      currentTable: table,
                      referencedTable: $$ChannelsTableReferences
                          ._videosRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ChannelsTableReferences(db, table, p0).videosRefs,
                      currentColumn: 'id',
                      referencedColumn: 'channel_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ChannelsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChannelsTable,
      ChannelRow,
      $$ChannelsTableFilterComposer,
      $$ChannelsTableOrderingComposer,
      $$ChannelsTableAnnotationComposer,
      $$ChannelsTableCreateCompanionBuilder,
      $$ChannelsTableUpdateCompanionBuilder,
      (ChannelRow, $$ChannelsTableReferences),
      ChannelRow,
      PrefetchHooks Function({bool videosRefs})
    >;
typedef $$VideosTableCreateCompanionBuilder = VideosCompanion Function({
  Value<int> id,
  required String videoKey,
  Value<String?> youtubeVideoId,
  Value<String> identityConfidence,
  Value<int?> channelId,
  Value<String?> currentTitle,
  required String product,
  required int lastSeenAt,
});
typedef $$VideosTableUpdateCompanionBuilder = VideosCompanion Function({
  Value<int> id,
  Value<String> videoKey,
  Value<String?> youtubeVideoId,
  Value<String> identityConfidence,
  Value<int?> channelId,
  Value<String?> currentTitle,
  Value<String> product,
  Value<int> lastSeenAt,
});

final class $$VideosTableReferences
    extends BaseReferences<_$AppDatabase, $VideosTable, VideoRow> {
  $$VideosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChannelsTable _channelIdTable(_$AppDatabase db) =>
      db.channels.createAlias('videos__channel_id__channels__id');

  $$ChannelsTableProcessedTableManager? get channelId {
    final $_column = $_itemColumn<int>('channel_id');
    if ($_column == null) return null;
    final manager = $$ChannelsTableTableManager(
      $_db,
      $_db.channels,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_channelIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$VideoTitlesTable, List<VideoTitleRow>>
  _videoTitlesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.videoTitles,
    aliasName: 'videos__id__video_titles__video_id',
  );

  $$VideoTitlesTableProcessedTableManager get videoTitlesRefs {
    final manager = $$VideoTitlesTableTableManager(
      $_db,
      $_db.videoTitles,
    ).filter((f) => f.videoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_videoTitlesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WatchEventsTable, List<WatchEventRow>>
  _watchEventsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.watchEvents,
    aliasName: 'videos__id__watch_events__video_id',
  );

  $$WatchEventsTableProcessedTableManager get watchEventsRefs {
    final manager = $$WatchEventsTableTableManager(
      $_db,
      $_db.watchEvents,
    ).filter((f) => f.videoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_watchEventsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VideosTableFilterComposer
    extends Composer<_$AppDatabase, $VideosTable> {
  $$VideosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get videoKey => $composableBuilder(
    column: $table.videoKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get youtubeVideoId => $composableBuilder(
    column: $table.youtubeVideoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get identityConfidence => $composableBuilder(
    column: $table.identityConfidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currentTitle => $composableBuilder(
    column: $table.currentTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get product => $composableBuilder(
    column: $table.product,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ChannelsTableFilterComposer get channelId {
    final $$ChannelsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelId,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableFilterComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> videoTitlesRefs(
    Expression<bool> Function($$VideoTitlesTableFilterComposer f) f,
  ) {
    final $$VideoTitlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoTitles,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoTitlesTableFilterComposer(
            $db: $db,
            $table: $db.videoTitles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> watchEventsRefs(
    Expression<bool> Function($$WatchEventsTableFilterComposer f) f,
  ) {
    final $$WatchEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.watchEvents,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WatchEventsTableFilterComposer(
            $db: $db,
            $table: $db.watchEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VideosTableOrderingComposer
    extends Composer<_$AppDatabase, $VideosTable> {
  $$VideosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get videoKey => $composableBuilder(
    column: $table.videoKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get youtubeVideoId => $composableBuilder(
    column: $table.youtubeVideoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get identityConfidence => $composableBuilder(
    column: $table.identityConfidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currentTitle => $composableBuilder(
    column: $table.currentTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get product => $composableBuilder(
    column: $table.product,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChannelsTableOrderingComposer get channelId {
    final $$ChannelsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelId,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableOrderingComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideosTableAnnotationComposer
    extends Composer<_$AppDatabase, $VideosTable> {
  $$VideosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get videoKey =>
      $composableBuilder(column: $table.videoKey, builder: (column) => column);

  GeneratedColumn<String> get youtubeVideoId => $composableBuilder(
    column: $table.youtubeVideoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get identityConfidence => $composableBuilder(
    column: $table.identityConfidence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currentTitle => $composableBuilder(
    column: $table.currentTitle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get product =>
      $composableBuilder(column: $table.product, builder: (column) => column);

  GeneratedColumn<int> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => column,
  );

  $$ChannelsTableAnnotationComposer get channelId {
    final $$ChannelsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelId,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableAnnotationComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> videoTitlesRefs<T extends Object>(
    Expression<T> Function($$VideoTitlesTableAnnotationComposer a) f,
  ) {
    final $$VideoTitlesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoTitles,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoTitlesTableAnnotationComposer(
            $db: $db,
            $table: $db.videoTitles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> watchEventsRefs<T extends Object>(
    Expression<T> Function($$WatchEventsTableAnnotationComposer a) f,
  ) {
    final $$WatchEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.watchEvents,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WatchEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.watchEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VideosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VideosTable,
          VideoRow,
          $$VideosTableFilterComposer,
          $$VideosTableOrderingComposer,
          $$VideosTableAnnotationComposer,
          $$VideosTableCreateCompanionBuilder,
          $$VideosTableUpdateCompanionBuilder,
          (VideoRow, $$VideosTableReferences),
          VideoRow,
          PrefetchHooks Function({
            bool channelId,
            bool videoTitlesRefs,
            bool watchEventsRefs,
          })
        > {
  $$VideosTableTableManager(_$AppDatabase db, $VideosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VideosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VideosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VideosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> videoKey = const Value.absent(),
                Value<String?> youtubeVideoId = const Value.absent(),
                Value<String> identityConfidence = const Value.absent(),
                Value<int?> channelId = const Value.absent(),
                Value<String?> currentTitle = const Value.absent(),
                Value<String> product = const Value.absent(),
                Value<int> lastSeenAt = const Value.absent(),
              }) => VideosCompanion(
                id: id,
                videoKey: videoKey,
                youtubeVideoId: youtubeVideoId,
                identityConfidence: identityConfidence,
                channelId: channelId,
                currentTitle: currentTitle,
                product: product,
                lastSeenAt: lastSeenAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String videoKey,
                Value<String?> youtubeVideoId = const Value.absent(),
                Value<String> identityConfidence = const Value.absent(),
                Value<int?> channelId = const Value.absent(),
                Value<String?> currentTitle = const Value.absent(),
                required String product,
                required int lastSeenAt,
              }) => VideosCompanion.insert(
                id: id,
                videoKey: videoKey,
                youtubeVideoId: youtubeVideoId,
                identityConfidence: identityConfidence,
                channelId: channelId,
                currentTitle: currentTitle,
                product: product,
                lastSeenAt: lastSeenAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VideosTable, VideoRow>(table),
                  $$VideosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                channelId = false,
                videoTitlesRefs = false,
                watchEventsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (videoTitlesRefs) db.videoTitles,
                    if (watchEventsRefs) db.watchEvents,
                  ],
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
                        if (channelId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.channelId,
                            referencedTable: $$VideosTableReferences
                                ._channelIdTable(db),
                            referencedColumn: $$VideosTableReferences
                                ._channelIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (videoTitlesRefs)
                        await $_getPrefetchedDataByColumns<
                          VideoRow,
                          $VideosTable,
                          VideoTitleRow,
                          $VideoTitlesTable
                        >(
                          currentTable: table,
                          referencedTable: $$VideosTableReferences
                              ._videoTitlesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VideosTableReferences(
                                db,
                                table,
                                p0,
                              ).videoTitlesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'video_id',
                          typedResults: items,
                        ),
                      if (watchEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          VideoRow,
                          $VideosTable,
                          WatchEventRow,
                          $WatchEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VideosTableReferences
                              ._watchEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VideosTableReferences(
                                db,
                                table,
                                p0,
                              ).watchEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'video_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VideosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VideosTable,
      VideoRow,
      $$VideosTableFilterComposer,
      $$VideosTableOrderingComposer,
      $$VideosTableAnnotationComposer,
      $$VideosTableCreateCompanionBuilder,
      $$VideosTableUpdateCompanionBuilder,
      (VideoRow, $$VideosTableReferences),
      VideoRow,
      PrefetchHooks Function({
        bool channelId,
        bool videoTitlesRefs,
        bool watchEventsRefs,
      })
    >;
typedef $$VideoTitlesTableCreateCompanionBuilder =
    VideoTitlesCompanion Function({
      required int videoId,
      required String title,
      required int firstSeenAt,
      Value<int> rowid,
    });
typedef $$VideoTitlesTableUpdateCompanionBuilder =
    VideoTitlesCompanion Function({
      Value<int> videoId,
      Value<String> title,
      Value<int> firstSeenAt,
      Value<int> rowid,
    });

final class $$VideoTitlesTableReferences
    extends BaseReferences<_$AppDatabase, $VideoTitlesTable, VideoTitleRow> {
  $$VideoTitlesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VideosTable _videoIdTable(_$AppDatabase db) =>
      db.videos.createAlias('video_titles__video_id__videos__id');

  $$VideosTableProcessedTableManager get videoId {
    final $_column = $_itemColumn<int>('video_id')!;

    final manager = $$VideosTableTableManager(
      $_db,
      $_db.videos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_videoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VideoTitlesTableFilterComposer
    extends Composer<_$AppDatabase, $VideoTitlesTable> {
  $$VideoTitlesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get firstSeenAt => $composableBuilder(
    column: $table.firstSeenAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VideosTableFilterComposer get videoId {
    final $$VideosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableFilterComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoTitlesTableOrderingComposer
    extends Composer<_$AppDatabase, $VideoTitlesTable> {
  $$VideoTitlesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get firstSeenAt => $composableBuilder(
    column: $table.firstSeenAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VideosTableOrderingComposer get videoId {
    final $$VideosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableOrderingComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoTitlesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VideoTitlesTable> {
  $$VideoTitlesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get firstSeenAt => $composableBuilder(
    column: $table.firstSeenAt,
    builder: (column) => column,
  );

  $$VideosTableAnnotationComposer get videoId {
    final $$VideosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableAnnotationComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoTitlesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VideoTitlesTable,
          VideoTitleRow,
          $$VideoTitlesTableFilterComposer,
          $$VideoTitlesTableOrderingComposer,
          $$VideoTitlesTableAnnotationComposer,
          $$VideoTitlesTableCreateCompanionBuilder,
          $$VideoTitlesTableUpdateCompanionBuilder,
          (VideoTitleRow, $$VideoTitlesTableReferences),
          VideoTitleRow,
          PrefetchHooks Function({bool videoId})
        > {
  $$VideoTitlesTableTableManager(_$AppDatabase db, $VideoTitlesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VideoTitlesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VideoTitlesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VideoTitlesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> videoId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> firstSeenAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VideoTitlesCompanion(
                videoId: videoId,
                title: title,
                firstSeenAt: firstSeenAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int videoId,
                required String title,
                required int firstSeenAt,
                Value<int> rowid = const Value.absent(),
              }) => VideoTitlesCompanion.insert(
                videoId: videoId,
                title: title,
                firstSeenAt: firstSeenAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VideoTitlesTable, VideoTitleRow>(table),
                  $$VideoTitlesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({videoId = false}) {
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
                    if (videoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.videoId,
                        referencedTable: $$VideoTitlesTableReferences
                            ._videoIdTable(db),
                        referencedColumn: $$VideoTitlesTableReferences
                            ._videoIdTable(db)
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

typedef $$VideoTitlesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VideoTitlesTable,
      VideoTitleRow,
      $$VideoTitlesTableFilterComposer,
      $$VideoTitlesTableOrderingComposer,
      $$VideoTitlesTableAnnotationComposer,
      $$VideoTitlesTableCreateCompanionBuilder,
      $$VideoTitlesTableUpdateCompanionBuilder,
      (VideoTitleRow, $$VideoTitlesTableReferences),
      VideoTitleRow,
      PrefetchHooks Function({bool videoId})
    >;
typedef $$WatchEventsTableCreateCompanionBuilder =
    WatchEventsCompanion Function({
      Value<int> id,
      required String eventKey,
      Value<int?> videoId,
      required int watchedAtUtc,
      required String rawTime,
      required String product,
      required bool isAd,
      Value<int?> firstImportId,
    });
typedef $$WatchEventsTableUpdateCompanionBuilder =
    WatchEventsCompanion Function({
      Value<int> id,
      Value<String> eventKey,
      Value<int?> videoId,
      Value<int> watchedAtUtc,
      Value<String> rawTime,
      Value<String> product,
      Value<bool> isAd,
      Value<int?> firstImportId,
    });

final class $$WatchEventsTableReferences
    extends BaseReferences<_$AppDatabase, $WatchEventsTable, WatchEventRow> {
  $$WatchEventsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VideosTable _videoIdTable(_$AppDatabase db) =>
      db.videos.createAlias('watch_events__video_id__videos__id');

  $$VideosTableProcessedTableManager? get videoId {
    final $_column = $_itemColumn<int>('video_id');
    if ($_column == null) return null;
    final manager = $$VideosTableTableManager(
      $_db,
      $_db.videos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_videoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ImportsTable _firstImportIdTable(_$AppDatabase db) =>
      db.imports.createAlias('watch_events__first_import_id__imports__id');

  $$ImportsTableProcessedTableManager? get firstImportId {
    final $_column = $_itemColumn<int>('first_import_id');
    if ($_column == null) return null;
    final manager = $$ImportsTableTableManager(
      $_db,
      $_db.imports,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_firstImportIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $EventImportSourcesTable,
    List<EventImportSourceRow>
  >
  _eventImportSourcesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.eventImportSources,
        aliasName: 'watch_events__id__event_import_sources__event_id',
      );

  $$EventImportSourcesTableProcessedTableManager get eventImportSourcesRefs {
    final manager = $$EventImportSourcesTableTableManager(
      $_db,
      $_db.eventImportSources,
    ).filter((f) => f.eventId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _eventImportSourcesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WatchEventsTableFilterComposer
    extends Composer<_$AppDatabase, $WatchEventsTable> {
  $$WatchEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventKey => $composableBuilder(
    column: $table.eventKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get watchedAtUtc => $composableBuilder(
    column: $table.watchedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawTime => $composableBuilder(
    column: $table.rawTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get product => $composableBuilder(
    column: $table.product,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAd => $composableBuilder(
    column: $table.isAd,
    builder: (column) => ColumnFilters(column),
  );

  $$VideosTableFilterComposer get videoId {
    final $$VideosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableFilterComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ImportsTableFilterComposer get firstImportId {
    final $$ImportsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.firstImportId,
      referencedTable: $db.imports,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ImportsTableFilterComposer(
            $db: $db,
            $table: $db.imports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> eventImportSourcesRefs(
    Expression<bool> Function($$EventImportSourcesTableFilterComposer f) f,
  ) {
    final $$EventImportSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.eventImportSources,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventImportSourcesTableFilterComposer(
            $db: $db,
            $table: $db.eventImportSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WatchEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $WatchEventsTable> {
  $$WatchEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventKey => $composableBuilder(
    column: $table.eventKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get watchedAtUtc => $composableBuilder(
    column: $table.watchedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawTime => $composableBuilder(
    column: $table.rawTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get product => $composableBuilder(
    column: $table.product,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAd => $composableBuilder(
    column: $table.isAd,
    builder: (column) => ColumnOrderings(column),
  );

  $$VideosTableOrderingComposer get videoId {
    final $$VideosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableOrderingComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ImportsTableOrderingComposer get firstImportId {
    final $$ImportsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.firstImportId,
      referencedTable: $db.imports,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ImportsTableOrderingComposer(
            $db: $db,
            $table: $db.imports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WatchEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WatchEventsTable> {
  $$WatchEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get eventKey =>
      $composableBuilder(column: $table.eventKey, builder: (column) => column);

  GeneratedColumn<int> get watchedAtUtc => $composableBuilder(
    column: $table.watchedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rawTime =>
      $composableBuilder(column: $table.rawTime, builder: (column) => column);

  GeneratedColumn<String> get product =>
      $composableBuilder(column: $table.product, builder: (column) => column);

  GeneratedColumn<bool> get isAd =>
      $composableBuilder(column: $table.isAd, builder: (column) => column);

  $$VideosTableAnnotationComposer get videoId {
    final $$VideosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.videoId,
      referencedTable: $db.videos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideosTableAnnotationComposer(
            $db: $db,
            $table: $db.videos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ImportsTableAnnotationComposer get firstImportId {
    final $$ImportsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.firstImportId,
      referencedTable: $db.imports,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ImportsTableAnnotationComposer(
            $db: $db,
            $table: $db.imports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> eventImportSourcesRefs<T extends Object>(
    Expression<T> Function($$EventImportSourcesTableAnnotationComposer a) f,
  ) {
    final $$EventImportSourcesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.eventImportSources,
          getReferencedColumn: (t) => t.eventId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EventImportSourcesTableAnnotationComposer(
                $db: $db,
                $table: $db.eventImportSources,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$WatchEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WatchEventsTable,
          WatchEventRow,
          $$WatchEventsTableFilterComposer,
          $$WatchEventsTableOrderingComposer,
          $$WatchEventsTableAnnotationComposer,
          $$WatchEventsTableCreateCompanionBuilder,
          $$WatchEventsTableUpdateCompanionBuilder,
          (WatchEventRow, $$WatchEventsTableReferences),
          WatchEventRow,
          PrefetchHooks Function({
            bool videoId,
            bool firstImportId,
            bool eventImportSourcesRefs,
          })
        > {
  $$WatchEventsTableTableManager(_$AppDatabase db, $WatchEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WatchEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WatchEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WatchEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> eventKey = const Value.absent(),
                Value<int?> videoId = const Value.absent(),
                Value<int> watchedAtUtc = const Value.absent(),
                Value<String> rawTime = const Value.absent(),
                Value<String> product = const Value.absent(),
                Value<bool> isAd = const Value.absent(),
                Value<int?> firstImportId = const Value.absent(),
              }) => WatchEventsCompanion(
                id: id,
                eventKey: eventKey,
                videoId: videoId,
                watchedAtUtc: watchedAtUtc,
                rawTime: rawTime,
                product: product,
                isAd: isAd,
                firstImportId: firstImportId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String eventKey,
                Value<int?> videoId = const Value.absent(),
                required int watchedAtUtc,
                required String rawTime,
                required String product,
                required bool isAd,
                Value<int?> firstImportId = const Value.absent(),
              }) => WatchEventsCompanion.insert(
                id: id,
                eventKey: eventKey,
                videoId: videoId,
                watchedAtUtc: watchedAtUtc,
                rawTime: rawTime,
                product: product,
                isAd: isAd,
                firstImportId: firstImportId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WatchEventsTable, WatchEventRow>(table),
                  $$WatchEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                videoId = false,
                firstImportId = false,
                eventImportSourcesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (eventImportSourcesRefs) db.eventImportSources,
                  ],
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
                        if (videoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.videoId,
                            referencedTable: $$WatchEventsTableReferences
                                ._videoIdTable(db),
                            referencedColumn: $$WatchEventsTableReferences
                                ._videoIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (firstImportId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.firstImportId,
                            referencedTable: $$WatchEventsTableReferences
                                ._firstImportIdTable(db),
                            referencedColumn: $$WatchEventsTableReferences
                                ._firstImportIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (eventImportSourcesRefs)
                        await $_getPrefetchedDataByColumns<
                          WatchEventRow,
                          $WatchEventsTable,
                          EventImportSourceRow,
                          $EventImportSourcesTable
                        >(
                          currentTable: table,
                          referencedTable: $$WatchEventsTableReferences
                              ._eventImportSourcesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WatchEventsTableReferences(
                                db,
                                table,
                                p0,
                              ).eventImportSourcesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'event_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$WatchEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WatchEventsTable,
      WatchEventRow,
      $$WatchEventsTableFilterComposer,
      $$WatchEventsTableOrderingComposer,
      $$WatchEventsTableAnnotationComposer,
      $$WatchEventsTableCreateCompanionBuilder,
      $$WatchEventsTableUpdateCompanionBuilder,
      (WatchEventRow, $$WatchEventsTableReferences),
      WatchEventRow,
      PrefetchHooks Function({
        bool videoId,
        bool firstImportId,
        bool eventImportSourcesRefs,
      })
    >;
typedef $$EventImportSourcesTableCreateCompanionBuilder =
    EventImportSourcesCompanion Function({
      required int eventId,
      required int importId,
      Value<int> rowid,
    });
typedef $$EventImportSourcesTableUpdateCompanionBuilder =
    EventImportSourcesCompanion Function({
      Value<int> eventId,
      Value<int> importId,
      Value<int> rowid,
    });

final class $$EventImportSourcesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EventImportSourcesTable,
          EventImportSourceRow
        > {
  $$EventImportSourcesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $WatchEventsTable _eventIdTable(_$AppDatabase db) => db.watchEvents
      .createAlias('event_import_sources__event_id__watch_events__id');

  $$WatchEventsTableProcessedTableManager get eventId {
    final $_column = $_itemColumn<int>('event_id')!;

    final manager = $$WatchEventsTableTableManager(
      $_db,
      $_db.watchEvents,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_eventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ImportsTable _importIdTable(_$AppDatabase db) =>
      db.imports.createAlias('event_import_sources__import_id__imports__id');

  $$ImportsTableProcessedTableManager get importId {
    final $_column = $_itemColumn<int>('import_id')!;

    final manager = $$ImportsTableTableManager(
      $_db,
      $_db.imports,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_importIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EventImportSourcesTableFilterComposer
    extends Composer<_$AppDatabase, $EventImportSourcesTable> {
  $$EventImportSourcesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WatchEventsTableFilterComposer get eventId {
    final $$WatchEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.watchEvents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WatchEventsTableFilterComposer(
            $db: $db,
            $table: $db.watchEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ImportsTableFilterComposer get importId {
    final $$ImportsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.importId,
      referencedTable: $db.imports,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ImportsTableFilterComposer(
            $db: $db,
            $table: $db.imports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EventImportSourcesTableOrderingComposer
    extends Composer<_$AppDatabase, $EventImportSourcesTable> {
  $$EventImportSourcesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WatchEventsTableOrderingComposer get eventId {
    final $$WatchEventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.watchEvents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WatchEventsTableOrderingComposer(
            $db: $db,
            $table: $db.watchEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ImportsTableOrderingComposer get importId {
    final $$ImportsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.importId,
      referencedTable: $db.imports,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ImportsTableOrderingComposer(
            $db: $db,
            $table: $db.imports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EventImportSourcesTableAnnotationComposer
    extends Composer<_$AppDatabase, $EventImportSourcesTable> {
  $$EventImportSourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WatchEventsTableAnnotationComposer get eventId {
    final $$WatchEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.watchEvents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WatchEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.watchEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ImportsTableAnnotationComposer get importId {
    final $$ImportsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.importId,
      referencedTable: $db.imports,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ImportsTableAnnotationComposer(
            $db: $db,
            $table: $db.imports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EventImportSourcesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EventImportSourcesTable,
          EventImportSourceRow,
          $$EventImportSourcesTableFilterComposer,
          $$EventImportSourcesTableOrderingComposer,
          $$EventImportSourcesTableAnnotationComposer,
          $$EventImportSourcesTableCreateCompanionBuilder,
          $$EventImportSourcesTableUpdateCompanionBuilder,
          (EventImportSourceRow, $$EventImportSourcesTableReferences),
          EventImportSourceRow,
          PrefetchHooks Function({bool eventId, bool importId})
        > {
  $$EventImportSourcesTableTableManager(
    _$AppDatabase db,
    $EventImportSourcesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EventImportSourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EventImportSourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EventImportSourcesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> eventId = const Value.absent(),
                Value<int> importId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EventImportSourcesCompanion(
                eventId: eventId,
                importId: importId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int eventId,
                required int importId,
                Value<int> rowid = const Value.absent(),
              }) => EventImportSourcesCompanion.insert(
                eventId: eventId,
                importId: importId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EventImportSourcesTable, EventImportSourceRow>(
                    table,
                  ),
                  $$EventImportSourcesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({eventId = false, importId = false}) {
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
                    if (eventId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.eventId,
                        referencedTable: $$EventImportSourcesTableReferences
                            ._eventIdTable(db),
                        referencedColumn: $$EventImportSourcesTableReferences
                            ._eventIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (importId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.importId,
                        referencedTable: $$EventImportSourcesTableReferences
                            ._importIdTable(db),
                        referencedColumn: $$EventImportSourcesTableReferences
                            ._importIdTable(db)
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

typedef $$EventImportSourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EventImportSourcesTable,
      EventImportSourceRow,
      $$EventImportSourcesTableFilterComposer,
      $$EventImportSourcesTableOrderingComposer,
      $$EventImportSourcesTableAnnotationComposer,
      $$EventImportSourcesTableCreateCompanionBuilder,
      $$EventImportSourcesTableUpdateCompanionBuilder,
      (EventImportSourceRow, $$EventImportSourcesTableReferences),
      EventImportSourceRow,
      PrefetchHooks Function({bool eventId, bool importId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ImportsTableTableManager get imports =>
      $$ImportsTableTableManager(_db, _db.imports);
  $$ChannelsTableTableManager get channels =>
      $$ChannelsTableTableManager(_db, _db.channels);
  $$VideosTableTableManager get videos =>
      $$VideosTableTableManager(_db, _db.videos);
  $$VideoTitlesTableTableManager get videoTitles =>
      $$VideoTitlesTableTableManager(_db, _db.videoTitles);
  $$WatchEventsTableTableManager get watchEvents =>
      $$WatchEventsTableTableManager(_db, _db.watchEvents);
  $$EventImportSourcesTableTableManager get eventImportSources =>
      $$EventImportSourcesTableTableManager(_db, _db.eventImportSources);
}
