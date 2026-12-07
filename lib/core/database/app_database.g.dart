// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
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

class $TopicsTable extends Topics with TableInfo<$TopicsTable, TopicRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TopicsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<int> parentId = GeneratedColumn<int>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES topics (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<String> level = GeneratedColumn<String>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
    'origin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taxonomyVersionMeta = const VerificationMeta(
    'taxonomyVersion',
  );
  @override
  late final GeneratedColumn<int> taxonomyVersion = GeneratedColumn<int>(
    'taxonomy_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSensitiveMeta = const VerificationMeta(
    'isSensitive',
  );
  @override
  late final GeneratedColumn<bool> isSensitive = GeneratedColumn<bool>(
    'is_sensitive',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_sensitive" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slug,
    parentId,
    level,
    displayName,
    origin,
    taxonomyVersion,
    isSensitive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'topics';
  @override
  VerificationContext validateIntegrity(
    Insertable<TopicRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
      );
    } else if (isInserting) {
      context.missing(_originMeta);
    }
    if (data.containsKey('taxonomy_version')) {
      context.handle(
        _taxonomyVersionMeta,
        taxonomyVersion.isAcceptableOrUnknown(
          data['taxonomy_version']!,
          _taxonomyVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_taxonomyVersionMeta);
    }
    if (data.containsKey('is_sensitive')) {
      context.handle(
        _isSensitiveMeta,
        isSensitive.isAcceptableOrUnknown(
          data['is_sensitive']!,
          _isSensitiveMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TopicRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TopicRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}parent_id'],
      ),
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin'],
      )!,
      taxonomyVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}taxonomy_version'],
      )!,
      isSensitive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_sensitive'],
      )!,
    );
  }

  @override
  $TopicsTable createAlias(String alias) {
    return $TopicsTable(attachedDatabase, alias);
  }
}

class TopicRow extends DataClass implements Insertable<TopicRow> {
  final int id;
  final String slug;
  final int? parentId;

  /// category / topic / subtopic
  final String level;
  final String displayName;

  /// seed / user / suggested
  final String origin;
  final int taxonomyVersion;
  final bool isSensitive;
  const TopicRow({
    required this.id,
    required this.slug,
    this.parentId,
    required this.level,
    required this.displayName,
    required this.origin,
    required this.taxonomyVersion,
    required this.isSensitive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['slug'] = Variable<String>(slug);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<int>(parentId);
    }
    map['level'] = Variable<String>(level);
    map['display_name'] = Variable<String>(displayName);
    map['origin'] = Variable<String>(origin);
    map['taxonomy_version'] = Variable<int>(taxonomyVersion);
    map['is_sensitive'] = Variable<bool>(isSensitive);
    return map;
  }

  TopicsCompanion toCompanion(bool nullToAbsent) {
    return TopicsCompanion(
      id: Value(id),
      slug: Value(slug),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      level: Value(level),
      displayName: Value(displayName),
      origin: Value(origin),
      taxonomyVersion: Value(taxonomyVersion),
      isSensitive: Value(isSensitive),
    );
  }

  factory TopicRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TopicRow(
      id: serializer.fromJson<int>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      parentId: serializer.fromJson<int?>(json['parentId']),
      level: serializer.fromJson<String>(json['level']),
      displayName: serializer.fromJson<String>(json['displayName']),
      origin: serializer.fromJson<String>(json['origin']),
      taxonomyVersion: serializer.fromJson<int>(json['taxonomyVersion']),
      isSensitive: serializer.fromJson<bool>(json['isSensitive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'slug': serializer.toJson<String>(slug),
      'parentId': serializer.toJson<int?>(parentId),
      'level': serializer.toJson<String>(level),
      'displayName': serializer.toJson<String>(displayName),
      'origin': serializer.toJson<String>(origin),
      'taxonomyVersion': serializer.toJson<int>(taxonomyVersion),
      'isSensitive': serializer.toJson<bool>(isSensitive),
    };
  }

  TopicRow copyWith({
    int? id,
    String? slug,
    Value<int?> parentId = const Value.absent(),
    String? level,
    String? displayName,
    String? origin,
    int? taxonomyVersion,
    bool? isSensitive,
  }) => TopicRow(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    parentId: parentId.present ? parentId.value : this.parentId,
    level: level ?? this.level,
    displayName: displayName ?? this.displayName,
    origin: origin ?? this.origin,
    taxonomyVersion: taxonomyVersion ?? this.taxonomyVersion,
    isSensitive: isSensitive ?? this.isSensitive,
  );
  TopicRow copyWithCompanion(TopicsCompanion data) {
    return TopicRow(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      level: data.level.present ? data.level.value : this.level,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      origin: data.origin.present ? data.origin.value : this.origin,
      taxonomyVersion: data.taxonomyVersion.present
          ? data.taxonomyVersion.value
          : this.taxonomyVersion,
      isSensitive: data.isSensitive.present
          ? data.isSensitive.value
          : this.isSensitive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TopicRow(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('parentId: $parentId, ')
          ..write('level: $level, ')
          ..write('displayName: $displayName, ')
          ..write('origin: $origin, ')
          ..write('taxonomyVersion: $taxonomyVersion, ')
          ..write('isSensitive: $isSensitive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    slug,
    parentId,
    level,
    displayName,
    origin,
    taxonomyVersion,
    isSensitive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TopicRow &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.parentId == this.parentId &&
          other.level == this.level &&
          other.displayName == this.displayName &&
          other.origin == this.origin &&
          other.taxonomyVersion == this.taxonomyVersion &&
          other.isSensitive == this.isSensitive);
}

class TopicsCompanion extends UpdateCompanion<TopicRow> {
  final Value<int> id;
  final Value<String> slug;
  final Value<int?> parentId;
  final Value<String> level;
  final Value<String> displayName;
  final Value<String> origin;
  final Value<int> taxonomyVersion;
  final Value<bool> isSensitive;
  const TopicsCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.parentId = const Value.absent(),
    this.level = const Value.absent(),
    this.displayName = const Value.absent(),
    this.origin = const Value.absent(),
    this.taxonomyVersion = const Value.absent(),
    this.isSensitive = const Value.absent(),
  });
  TopicsCompanion.insert({
    this.id = const Value.absent(),
    required String slug,
    this.parentId = const Value.absent(),
    required String level,
    required String displayName,
    required String origin,
    required int taxonomyVersion,
    this.isSensitive = const Value.absent(),
  }) : slug = Value(slug),
       level = Value(level),
       displayName = Value(displayName),
       origin = Value(origin),
       taxonomyVersion = Value(taxonomyVersion);
  static Insertable<TopicRow> custom({
    Expression<int>? id,
    Expression<String>? slug,
    Expression<int>? parentId,
    Expression<String>? level,
    Expression<String>? displayName,
    Expression<String>? origin,
    Expression<int>? taxonomyVersion,
    Expression<bool>? isSensitive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (parentId != null) 'parent_id': parentId,
      if (level != null) 'level': level,
      if (displayName != null) 'display_name': displayName,
      if (origin != null) 'origin': origin,
      if (taxonomyVersion != null) 'taxonomy_version': taxonomyVersion,
      if (isSensitive != null) 'is_sensitive': isSensitive,
    });
  }

  TopicsCompanion copyWith({
    Value<int>? id,
    Value<String>? slug,
    Value<int?>? parentId,
    Value<String>? level,
    Value<String>? displayName,
    Value<String>? origin,
    Value<int>? taxonomyVersion,
    Value<bool>? isSensitive,
  }) {
    return TopicsCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      parentId: parentId ?? this.parentId,
      level: level ?? this.level,
      displayName: displayName ?? this.displayName,
      origin: origin ?? this.origin,
      taxonomyVersion: taxonomyVersion ?? this.taxonomyVersion,
      isSensitive: isSensitive ?? this.isSensitive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<int>(parentId.value);
    }
    if (level.present) {
      map['level'] = Variable<String>(level.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    if (taxonomyVersion.present) {
      map['taxonomy_version'] = Variable<int>(taxonomyVersion.value);
    }
    if (isSensitive.present) {
      map['is_sensitive'] = Variable<bool>(isSensitive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TopicsCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('parentId: $parentId, ')
          ..write('level: $level, ')
          ..write('displayName: $displayName, ')
          ..write('origin: $origin, ')
          ..write('taxonomyVersion: $taxonomyVersion, ')
          ..write('isSensitive: $isSensitive')
          ..write(')'))
        .toString();
  }
}

class $UserVideoCorrectionsTable extends UserVideoCorrections
    with TableInfo<$UserVideoCorrectionsTable, UserVideoCorrectionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserVideoCorrectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _videoIdMeta = const VerificationMeta(
    'videoId',
  );
  @override
  late final GeneratedColumn<int> videoId = GeneratedColumn<int>(
    'video_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES videos (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _topicIdMeta = const VerificationMeta(
    'topicId',
  );
  @override
  late final GeneratedColumn<int> topicId = GeneratedColumn<int>(
    'topic_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES topics (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _subtopicIdMeta = const VerificationMeta(
    'subtopicId',
  );
  @override
  late final GeneratedColumn<int> subtopicId = GeneratedColumn<int>(
    'subtopic_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES topics (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _markUnclassifiedMeta = const VerificationMeta(
    'markUnclassified',
  );
  @override
  late final GeneratedColumn<bool> markUnclassified = GeneratedColumn<bool>(
    'mark_unclassified',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("mark_unclassified" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    videoId,
    topicId,
    subtopicId,
    markUnclassified,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_video_corrections';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserVideoCorrectionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('video_id')) {
      context.handle(
        _videoIdMeta,
        videoId.isAcceptableOrUnknown(data['video_id']!, _videoIdMeta),
      );
    }
    if (data.containsKey('topic_id')) {
      context.handle(
        _topicIdMeta,
        topicId.isAcceptableOrUnknown(data['topic_id']!, _topicIdMeta),
      );
    }
    if (data.containsKey('subtopic_id')) {
      context.handle(
        _subtopicIdMeta,
        subtopicId.isAcceptableOrUnknown(data['subtopic_id']!, _subtopicIdMeta),
      );
    }
    if (data.containsKey('mark_unclassified')) {
      context.handle(
        _markUnclassifiedMeta,
        markUnclassified.isAcceptableOrUnknown(
          data['mark_unclassified']!,
          _markUnclassifiedMeta,
        ),
      );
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {videoId};
  @override
  UserVideoCorrectionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserVideoCorrectionRow(
      videoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}video_id'],
      )!,
      topicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}topic_id'],
      ),
      subtopicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtopic_id'],
      ),
      markUnclassified: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}mark_unclassified'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserVideoCorrectionsTable createAlias(String alias) {
    return $UserVideoCorrectionsTable(attachedDatabase, alias);
  }
}

class UserVideoCorrectionRow extends DataClass
    implements Insertable<UserVideoCorrectionRow> {
  final int videoId;
  final int? topicId;
  final int? subtopicId;

  /// True when the user said "this video has no topic".
  final bool markUnclassified;
  final int createdAt;
  final int updatedAt;
  const UserVideoCorrectionRow({
    required this.videoId,
    this.topicId,
    this.subtopicId,
    required this.markUnclassified,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['video_id'] = Variable<int>(videoId);
    if (!nullToAbsent || topicId != null) {
      map['topic_id'] = Variable<int>(topicId);
    }
    if (!nullToAbsent || subtopicId != null) {
      map['subtopic_id'] = Variable<int>(subtopicId);
    }
    map['mark_unclassified'] = Variable<bool>(markUnclassified);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  UserVideoCorrectionsCompanion toCompanion(bool nullToAbsent) {
    return UserVideoCorrectionsCompanion(
      videoId: Value(videoId),
      topicId: topicId == null && nullToAbsent
          ? const Value.absent()
          : Value(topicId),
      subtopicId: subtopicId == null && nullToAbsent
          ? const Value.absent()
          : Value(subtopicId),
      markUnclassified: Value(markUnclassified),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserVideoCorrectionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserVideoCorrectionRow(
      videoId: serializer.fromJson<int>(json['videoId']),
      topicId: serializer.fromJson<int?>(json['topicId']),
      subtopicId: serializer.fromJson<int?>(json['subtopicId']),
      markUnclassified: serializer.fromJson<bool>(json['markUnclassified']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'videoId': serializer.toJson<int>(videoId),
      'topicId': serializer.toJson<int?>(topicId),
      'subtopicId': serializer.toJson<int?>(subtopicId),
      'markUnclassified': serializer.toJson<bool>(markUnclassified),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  UserVideoCorrectionRow copyWith({
    int? videoId,
    Value<int?> topicId = const Value.absent(),
    Value<int?> subtopicId = const Value.absent(),
    bool? markUnclassified,
    int? createdAt,
    int? updatedAt,
  }) => UserVideoCorrectionRow(
    videoId: videoId ?? this.videoId,
    topicId: topicId.present ? topicId.value : this.topicId,
    subtopicId: subtopicId.present ? subtopicId.value : this.subtopicId,
    markUnclassified: markUnclassified ?? this.markUnclassified,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserVideoCorrectionRow copyWithCompanion(UserVideoCorrectionsCompanion data) {
    return UserVideoCorrectionRow(
      videoId: data.videoId.present ? data.videoId.value : this.videoId,
      topicId: data.topicId.present ? data.topicId.value : this.topicId,
      subtopicId: data.subtopicId.present
          ? data.subtopicId.value
          : this.subtopicId,
      markUnclassified: data.markUnclassified.present
          ? data.markUnclassified.value
          : this.markUnclassified,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserVideoCorrectionRow(')
          ..write('videoId: $videoId, ')
          ..write('topicId: $topicId, ')
          ..write('subtopicId: $subtopicId, ')
          ..write('markUnclassified: $markUnclassified, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    videoId,
    topicId,
    subtopicId,
    markUnclassified,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserVideoCorrectionRow &&
          other.videoId == this.videoId &&
          other.topicId == this.topicId &&
          other.subtopicId == this.subtopicId &&
          other.markUnclassified == this.markUnclassified &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserVideoCorrectionsCompanion
    extends UpdateCompanion<UserVideoCorrectionRow> {
  final Value<int> videoId;
  final Value<int?> topicId;
  final Value<int?> subtopicId;
  final Value<bool> markUnclassified;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const UserVideoCorrectionsCompanion({
    this.videoId = const Value.absent(),
    this.topicId = const Value.absent(),
    this.subtopicId = const Value.absent(),
    this.markUnclassified = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UserVideoCorrectionsCompanion.insert({
    this.videoId = const Value.absent(),
    this.topicId = const Value.absent(),
    this.subtopicId = const Value.absent(),
    this.markUnclassified = const Value.absent(),
    required int createdAt,
    required int updatedAt,
  }) : createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<UserVideoCorrectionRow> custom({
    Expression<int>? videoId,
    Expression<int>? topicId,
    Expression<int>? subtopicId,
    Expression<bool>? markUnclassified,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (videoId != null) 'video_id': videoId,
      if (topicId != null) 'topic_id': topicId,
      if (subtopicId != null) 'subtopic_id': subtopicId,
      if (markUnclassified != null) 'mark_unclassified': markUnclassified,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UserVideoCorrectionsCompanion copyWith({
    Value<int>? videoId,
    Value<int?>? topicId,
    Value<int?>? subtopicId,
    Value<bool>? markUnclassified,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return UserVideoCorrectionsCompanion(
      videoId: videoId ?? this.videoId,
      topicId: topicId ?? this.topicId,
      subtopicId: subtopicId ?? this.subtopicId,
      markUnclassified: markUnclassified ?? this.markUnclassified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (videoId.present) {
      map['video_id'] = Variable<int>(videoId.value);
    }
    if (topicId.present) {
      map['topic_id'] = Variable<int>(topicId.value);
    }
    if (subtopicId.present) {
      map['subtopic_id'] = Variable<int>(subtopicId.value);
    }
    if (markUnclassified.present) {
      map['mark_unclassified'] = Variable<bool>(markUnclassified.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserVideoCorrectionsCompanion(')
          ..write('videoId: $videoId, ')
          ..write('topicId: $topicId, ')
          ..write('subtopicId: $subtopicId, ')
          ..write('markUnclassified: $markUnclassified, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $UserChannelRulesTable extends UserChannelRules
    with TableInfo<$UserChannelRulesTable, UserChannelRuleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserChannelRulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _channelIdMeta = const VerificationMeta(
    'channelId',
  );
  @override
  late final GeneratedColumn<int> channelId = GeneratedColumn<int>(
    'channel_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES channels (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _topicIdMeta = const VerificationMeta(
    'topicId',
  );
  @override
  late final GeneratedColumn<int> topicId = GeneratedColumn<int>(
    'topic_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES topics (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [channelId, topicId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_channel_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserChannelRuleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('channel_id')) {
      context.handle(
        _channelIdMeta,
        channelId.isAcceptableOrUnknown(data['channel_id']!, _channelIdMeta),
      );
    }
    if (data.containsKey('topic_id')) {
      context.handle(
        _topicIdMeta,
        topicId.isAcceptableOrUnknown(data['topic_id']!, _topicIdMeta),
      );
    } else if (isInserting) {
      context.missing(_topicIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {channelId};
  @override
  UserChannelRuleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserChannelRuleRow(
      channelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}channel_id'],
      )!,
      topicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}topic_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $UserChannelRulesTable createAlias(String alias) {
    return $UserChannelRulesTable(attachedDatabase, alias);
  }
}

class UserChannelRuleRow extends DataClass
    implements Insertable<UserChannelRuleRow> {
  final int channelId;
  final int topicId;
  final int createdAt;
  const UserChannelRuleRow({
    required this.channelId,
    required this.topicId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['channel_id'] = Variable<int>(channelId);
    map['topic_id'] = Variable<int>(topicId);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  UserChannelRulesCompanion toCompanion(bool nullToAbsent) {
    return UserChannelRulesCompanion(
      channelId: Value(channelId),
      topicId: Value(topicId),
      createdAt: Value(createdAt),
    );
  }

  factory UserChannelRuleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserChannelRuleRow(
      channelId: serializer.fromJson<int>(json['channelId']),
      topicId: serializer.fromJson<int>(json['topicId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'channelId': serializer.toJson<int>(channelId),
      'topicId': serializer.toJson<int>(topicId),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  UserChannelRuleRow copyWith({int? channelId, int? topicId, int? createdAt}) =>
      UserChannelRuleRow(
        channelId: channelId ?? this.channelId,
        topicId: topicId ?? this.topicId,
        createdAt: createdAt ?? this.createdAt,
      );
  UserChannelRuleRow copyWithCompanion(UserChannelRulesCompanion data) {
    return UserChannelRuleRow(
      channelId: data.channelId.present ? data.channelId.value : this.channelId,
      topicId: data.topicId.present ? data.topicId.value : this.topicId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserChannelRuleRow(')
          ..write('channelId: $channelId, ')
          ..write('topicId: $topicId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(channelId, topicId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserChannelRuleRow &&
          other.channelId == this.channelId &&
          other.topicId == this.topicId &&
          other.createdAt == this.createdAt);
}

class UserChannelRulesCompanion extends UpdateCompanion<UserChannelRuleRow> {
  final Value<int> channelId;
  final Value<int> topicId;
  final Value<int> createdAt;
  const UserChannelRulesCompanion({
    this.channelId = const Value.absent(),
    this.topicId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  UserChannelRulesCompanion.insert({
    this.channelId = const Value.absent(),
    required int topicId,
    required int createdAt,
  }) : topicId = Value(topicId),
       createdAt = Value(createdAt);
  static Insertable<UserChannelRuleRow> custom({
    Expression<int>? channelId,
    Expression<int>? topicId,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (channelId != null) 'channel_id': channelId,
      if (topicId != null) 'topic_id': topicId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  UserChannelRulesCompanion copyWith({
    Value<int>? channelId,
    Value<int>? topicId,
    Value<int>? createdAt,
  }) {
    return UserChannelRulesCompanion(
      channelId: channelId ?? this.channelId,
      topicId: topicId ?? this.topicId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (channelId.present) {
      map['channel_id'] = Variable<int>(channelId.value);
    }
    if (topicId.present) {
      map['topic_id'] = Variable<int>(topicId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserChannelRulesCompanion(')
          ..write('channelId: $channelId, ')
          ..write('topicId: $topicId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ClassificationsTable extends Classifications
    with TableInfo<$ClassificationsTable, ClassificationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClassificationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localModelIdMeta = const VerificationMeta(
    'localModelId',
  );
  @override
  late final GeneratedColumn<int> localModelId = GeneratedColumn<int>(
    'local_model_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _taxonomyVersionMeta = const VerificationMeta(
    'taxonomyVersion',
  );
  @override
  late final GeneratedColumn<int> taxonomyVersion = GeneratedColumn<int>(
    'taxonomy_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _promptVersionMeta = const VerificationMeta(
    'promptVersion',
  );
  @override
  late final GeneratedColumn<int> promptVersion = GeneratedColumn<int>(
    'prompt_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inputHashMeta = const VerificationMeta(
    'inputHash',
  );
  @override
  late final GeneratedColumn<String> inputHash = GeneratedColumn<String>(
    'input_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _topicIdMeta = const VerificationMeta(
    'topicId',
  );
  @override
  late final GeneratedColumn<int> topicId = GeneratedColumn<int>(
    'topic_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES topics (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _subtopicIdMeta = const VerificationMeta(
    'subtopicId',
  );
  @override
  late final GeneratedColumn<int> subtopicId = GeneratedColumn<int>(
    'subtopic_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES topics (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<String> confidence = GeneratedColumn<String>(
    'confidence',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<double> score = GeneratedColumn<double>(
    'score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _insufficientEvidenceMeta =
      const VerificationMeta('insufficientEvidence');
  @override
  late final GeneratedColumn<bool> insufficientEvidence = GeneratedColumn<bool>(
    'insufficient_evidence',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("insufficient_evidence" IN (0, 1))',
    ),
  );
  static const VerificationMeta _rationaleMeta = const VerificationMeta(
    'rationale',
  );
  @override
  late final GeneratedColumn<String> rationale = GeneratedColumn<String>(
    'rationale',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCurrentMeta = const VerificationMeta(
    'isCurrent',
  );
  @override
  late final GeneratedColumn<bool> isCurrent = GeneratedColumn<bool>(
    'is_current',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_current" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    videoId,
    method,
    localModelId,
    taxonomyVersion,
    schemaVersion,
    promptVersion,
    inputHash,
    topicId,
    subtopicId,
    confidence,
    score,
    insufficientEvidence,
    rationale,
    summary,
    createdAt,
    isCurrent,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'classifications';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClassificationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('video_id')) {
      context.handle(
        _videoIdMeta,
        videoId.isAcceptableOrUnknown(data['video_id']!, _videoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_videoIdMeta);
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    } else if (isInserting) {
      context.missing(_methodMeta);
    }
    if (data.containsKey('local_model_id')) {
      context.handle(
        _localModelIdMeta,
        localModelId.isAcceptableOrUnknown(
          data['local_model_id']!,
          _localModelIdMeta,
        ),
      );
    }
    if (data.containsKey('taxonomy_version')) {
      context.handle(
        _taxonomyVersionMeta,
        taxonomyVersion.isAcceptableOrUnknown(
          data['taxonomy_version']!,
          _taxonomyVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_taxonomyVersionMeta);
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_schemaVersionMeta);
    }
    if (data.containsKey('prompt_version')) {
      context.handle(
        _promptVersionMeta,
        promptVersion.isAcceptableOrUnknown(
          data['prompt_version']!,
          _promptVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_promptVersionMeta);
    }
    if (data.containsKey('input_hash')) {
      context.handle(
        _inputHashMeta,
        inputHash.isAcceptableOrUnknown(data['input_hash']!, _inputHashMeta),
      );
    } else if (isInserting) {
      context.missing(_inputHashMeta);
    }
    if (data.containsKey('topic_id')) {
      context.handle(
        _topicIdMeta,
        topicId.isAcceptableOrUnknown(data['topic_id']!, _topicIdMeta),
      );
    }
    if (data.containsKey('subtopic_id')) {
      context.handle(
        _subtopicIdMeta,
        subtopicId.isAcceptableOrUnknown(data['subtopic_id']!, _subtopicIdMeta),
      );
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    } else if (isInserting) {
      context.missing(_confidenceMeta);
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    }
    if (data.containsKey('insufficient_evidence')) {
      context.handle(
        _insufficientEvidenceMeta,
        insufficientEvidence.isAcceptableOrUnknown(
          data['insufficient_evidence']!,
          _insufficientEvidenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_insufficientEvidenceMeta);
    }
    if (data.containsKey('rationale')) {
      context.handle(
        _rationaleMeta,
        rationale.isAcceptableOrUnknown(data['rationale']!, _rationaleMeta),
      );
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('is_current')) {
      context.handle(
        _isCurrentMeta,
        isCurrent.isAcceptableOrUnknown(data['is_current']!, _isCurrentMeta),
      );
    } else if (isInserting) {
      context.missing(_isCurrentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClassificationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClassificationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      videoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}video_id'],
      )!,
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      localModelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}local_model_id'],
      ),
      taxonomyVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}taxonomy_version'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      promptVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prompt_version'],
      )!,
      inputHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}input_hash'],
      )!,
      topicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}topic_id'],
      ),
      subtopicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtopic_id'],
      ),
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confidence'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}score'],
      ),
      insufficientEvidence: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}insufficient_evidence'],
      )!,
      rationale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rationale'],
      ),
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      isCurrent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_current'],
      )!,
    );
  }

  @override
  $ClassificationsTable createAlias(String alias) {
    return $ClassificationsTable(attachedDatabase, alias);
  }
}

class ClassificationRow extends DataClass
    implements Insertable<ClassificationRow> {
  final int id;
  final int videoId;

  /// rules / embedding / llm
  final String method;
  final int? localModelId;
  final int taxonomyVersion;
  final int schemaVersion;
  final int promptVersion;
  final String inputHash;
  final int? topicId;
  final int? subtopicId;

  /// high / medium / low
  final String confidence;
  final double? score;
  final bool insufficientEvidence;
  final String? rationale;
  final String? summary;
  final int createdAt;
  final bool isCurrent;
  const ClassificationRow({
    required this.id,
    required this.videoId,
    required this.method,
    this.localModelId,
    required this.taxonomyVersion,
    required this.schemaVersion,
    required this.promptVersion,
    required this.inputHash,
    this.topicId,
    this.subtopicId,
    required this.confidence,
    this.score,
    required this.insufficientEvidence,
    this.rationale,
    this.summary,
    required this.createdAt,
    required this.isCurrent,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['video_id'] = Variable<int>(videoId);
    map['method'] = Variable<String>(method);
    if (!nullToAbsent || localModelId != null) {
      map['local_model_id'] = Variable<int>(localModelId);
    }
    map['taxonomy_version'] = Variable<int>(taxonomyVersion);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['prompt_version'] = Variable<int>(promptVersion);
    map['input_hash'] = Variable<String>(inputHash);
    if (!nullToAbsent || topicId != null) {
      map['topic_id'] = Variable<int>(topicId);
    }
    if (!nullToAbsent || subtopicId != null) {
      map['subtopic_id'] = Variable<int>(subtopicId);
    }
    map['confidence'] = Variable<String>(confidence);
    if (!nullToAbsent || score != null) {
      map['score'] = Variable<double>(score);
    }
    map['insufficient_evidence'] = Variable<bool>(insufficientEvidence);
    if (!nullToAbsent || rationale != null) {
      map['rationale'] = Variable<String>(rationale);
    }
    if (!nullToAbsent || summary != null) {
      map['summary'] = Variable<String>(summary);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['is_current'] = Variable<bool>(isCurrent);
    return map;
  }

  ClassificationsCompanion toCompanion(bool nullToAbsent) {
    return ClassificationsCompanion(
      id: Value(id),
      videoId: Value(videoId),
      method: Value(method),
      localModelId: localModelId == null && nullToAbsent
          ? const Value.absent()
          : Value(localModelId),
      taxonomyVersion: Value(taxonomyVersion),
      schemaVersion: Value(schemaVersion),
      promptVersion: Value(promptVersion),
      inputHash: Value(inputHash),
      topicId: topicId == null && nullToAbsent
          ? const Value.absent()
          : Value(topicId),
      subtopicId: subtopicId == null && nullToAbsent
          ? const Value.absent()
          : Value(subtopicId),
      confidence: Value(confidence),
      score: score == null && nullToAbsent
          ? const Value.absent()
          : Value(score),
      insufficientEvidence: Value(insufficientEvidence),
      rationale: rationale == null && nullToAbsent
          ? const Value.absent()
          : Value(rationale),
      summary: summary == null && nullToAbsent
          ? const Value.absent()
          : Value(summary),
      createdAt: Value(createdAt),
      isCurrent: Value(isCurrent),
    );
  }

  factory ClassificationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClassificationRow(
      id: serializer.fromJson<int>(json['id']),
      videoId: serializer.fromJson<int>(json['videoId']),
      method: serializer.fromJson<String>(json['method']),
      localModelId: serializer.fromJson<int?>(json['localModelId']),
      taxonomyVersion: serializer.fromJson<int>(json['taxonomyVersion']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      promptVersion: serializer.fromJson<int>(json['promptVersion']),
      inputHash: serializer.fromJson<String>(json['inputHash']),
      topicId: serializer.fromJson<int?>(json['topicId']),
      subtopicId: serializer.fromJson<int?>(json['subtopicId']),
      confidence: serializer.fromJson<String>(json['confidence']),
      score: serializer.fromJson<double?>(json['score']),
      insufficientEvidence: serializer.fromJson<bool>(
        json['insufficientEvidence'],
      ),
      rationale: serializer.fromJson<String?>(json['rationale']),
      summary: serializer.fromJson<String?>(json['summary']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      isCurrent: serializer.fromJson<bool>(json['isCurrent']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'videoId': serializer.toJson<int>(videoId),
      'method': serializer.toJson<String>(method),
      'localModelId': serializer.toJson<int?>(localModelId),
      'taxonomyVersion': serializer.toJson<int>(taxonomyVersion),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'promptVersion': serializer.toJson<int>(promptVersion),
      'inputHash': serializer.toJson<String>(inputHash),
      'topicId': serializer.toJson<int?>(topicId),
      'subtopicId': serializer.toJson<int?>(subtopicId),
      'confidence': serializer.toJson<String>(confidence),
      'score': serializer.toJson<double?>(score),
      'insufficientEvidence': serializer.toJson<bool>(insufficientEvidence),
      'rationale': serializer.toJson<String?>(rationale),
      'summary': serializer.toJson<String?>(summary),
      'createdAt': serializer.toJson<int>(createdAt),
      'isCurrent': serializer.toJson<bool>(isCurrent),
    };
  }

  ClassificationRow copyWith({
    int? id,
    int? videoId,
    String? method,
    Value<int?> localModelId = const Value.absent(),
    int? taxonomyVersion,
    int? schemaVersion,
    int? promptVersion,
    String? inputHash,
    Value<int?> topicId = const Value.absent(),
    Value<int?> subtopicId = const Value.absent(),
    String? confidence,
    Value<double?> score = const Value.absent(),
    bool? insufficientEvidence,
    Value<String?> rationale = const Value.absent(),
    Value<String?> summary = const Value.absent(),
    int? createdAt,
    bool? isCurrent,
  }) => ClassificationRow(
    id: id ?? this.id,
    videoId: videoId ?? this.videoId,
    method: method ?? this.method,
    localModelId: localModelId.present ? localModelId.value : this.localModelId,
    taxonomyVersion: taxonomyVersion ?? this.taxonomyVersion,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    promptVersion: promptVersion ?? this.promptVersion,
    inputHash: inputHash ?? this.inputHash,
    topicId: topicId.present ? topicId.value : this.topicId,
    subtopicId: subtopicId.present ? subtopicId.value : this.subtopicId,
    confidence: confidence ?? this.confidence,
    score: score.present ? score.value : this.score,
    insufficientEvidence: insufficientEvidence ?? this.insufficientEvidence,
    rationale: rationale.present ? rationale.value : this.rationale,
    summary: summary.present ? summary.value : this.summary,
    createdAt: createdAt ?? this.createdAt,
    isCurrent: isCurrent ?? this.isCurrent,
  );
  ClassificationRow copyWithCompanion(ClassificationsCompanion data) {
    return ClassificationRow(
      id: data.id.present ? data.id.value : this.id,
      videoId: data.videoId.present ? data.videoId.value : this.videoId,
      method: data.method.present ? data.method.value : this.method,
      localModelId: data.localModelId.present
          ? data.localModelId.value
          : this.localModelId,
      taxonomyVersion: data.taxonomyVersion.present
          ? data.taxonomyVersion.value
          : this.taxonomyVersion,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      promptVersion: data.promptVersion.present
          ? data.promptVersion.value
          : this.promptVersion,
      inputHash: data.inputHash.present ? data.inputHash.value : this.inputHash,
      topicId: data.topicId.present ? data.topicId.value : this.topicId,
      subtopicId: data.subtopicId.present
          ? data.subtopicId.value
          : this.subtopicId,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      score: data.score.present ? data.score.value : this.score,
      insufficientEvidence: data.insufficientEvidence.present
          ? data.insufficientEvidence.value
          : this.insufficientEvidence,
      rationale: data.rationale.present ? data.rationale.value : this.rationale,
      summary: data.summary.present ? data.summary.value : this.summary,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      isCurrent: data.isCurrent.present ? data.isCurrent.value : this.isCurrent,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClassificationRow(')
          ..write('id: $id, ')
          ..write('videoId: $videoId, ')
          ..write('method: $method, ')
          ..write('localModelId: $localModelId, ')
          ..write('taxonomyVersion: $taxonomyVersion, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('promptVersion: $promptVersion, ')
          ..write('inputHash: $inputHash, ')
          ..write('topicId: $topicId, ')
          ..write('subtopicId: $subtopicId, ')
          ..write('confidence: $confidence, ')
          ..write('score: $score, ')
          ..write('insufficientEvidence: $insufficientEvidence, ')
          ..write('rationale: $rationale, ')
          ..write('summary: $summary, ')
          ..write('createdAt: $createdAt, ')
          ..write('isCurrent: $isCurrent')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    videoId,
    method,
    localModelId,
    taxonomyVersion,
    schemaVersion,
    promptVersion,
    inputHash,
    topicId,
    subtopicId,
    confidence,
    score,
    insufficientEvidence,
    rationale,
    summary,
    createdAt,
    isCurrent,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClassificationRow &&
          other.id == this.id &&
          other.videoId == this.videoId &&
          other.method == this.method &&
          other.localModelId == this.localModelId &&
          other.taxonomyVersion == this.taxonomyVersion &&
          other.schemaVersion == this.schemaVersion &&
          other.promptVersion == this.promptVersion &&
          other.inputHash == this.inputHash &&
          other.topicId == this.topicId &&
          other.subtopicId == this.subtopicId &&
          other.confidence == this.confidence &&
          other.score == this.score &&
          other.insufficientEvidence == this.insufficientEvidence &&
          other.rationale == this.rationale &&
          other.summary == this.summary &&
          other.createdAt == this.createdAt &&
          other.isCurrent == this.isCurrent);
}

class ClassificationsCompanion extends UpdateCompanion<ClassificationRow> {
  final Value<int> id;
  final Value<int> videoId;
  final Value<String> method;
  final Value<int?> localModelId;
  final Value<int> taxonomyVersion;
  final Value<int> schemaVersion;
  final Value<int> promptVersion;
  final Value<String> inputHash;
  final Value<int?> topicId;
  final Value<int?> subtopicId;
  final Value<String> confidence;
  final Value<double?> score;
  final Value<bool> insufficientEvidence;
  final Value<String?> rationale;
  final Value<String?> summary;
  final Value<int> createdAt;
  final Value<bool> isCurrent;
  const ClassificationsCompanion({
    this.id = const Value.absent(),
    this.videoId = const Value.absent(),
    this.method = const Value.absent(),
    this.localModelId = const Value.absent(),
    this.taxonomyVersion = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.promptVersion = const Value.absent(),
    this.inputHash = const Value.absent(),
    this.topicId = const Value.absent(),
    this.subtopicId = const Value.absent(),
    this.confidence = const Value.absent(),
    this.score = const Value.absent(),
    this.insufficientEvidence = const Value.absent(),
    this.rationale = const Value.absent(),
    this.summary = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.isCurrent = const Value.absent(),
  });
  ClassificationsCompanion.insert({
    this.id = const Value.absent(),
    required int videoId,
    required String method,
    this.localModelId = const Value.absent(),
    required int taxonomyVersion,
    required int schemaVersion,
    required int promptVersion,
    required String inputHash,
    this.topicId = const Value.absent(),
    this.subtopicId = const Value.absent(),
    required String confidence,
    this.score = const Value.absent(),
    required bool insufficientEvidence,
    this.rationale = const Value.absent(),
    this.summary = const Value.absent(),
    required int createdAt,
    required bool isCurrent,
  }) : videoId = Value(videoId),
       method = Value(method),
       taxonomyVersion = Value(taxonomyVersion),
       schemaVersion = Value(schemaVersion),
       promptVersion = Value(promptVersion),
       inputHash = Value(inputHash),
       confidence = Value(confidence),
       insufficientEvidence = Value(insufficientEvidence),
       createdAt = Value(createdAt),
       isCurrent = Value(isCurrent);
  static Insertable<ClassificationRow> custom({
    Expression<int>? id,
    Expression<int>? videoId,
    Expression<String>? method,
    Expression<int>? localModelId,
    Expression<int>? taxonomyVersion,
    Expression<int>? schemaVersion,
    Expression<int>? promptVersion,
    Expression<String>? inputHash,
    Expression<int>? topicId,
    Expression<int>? subtopicId,
    Expression<String>? confidence,
    Expression<double>? score,
    Expression<bool>? insufficientEvidence,
    Expression<String>? rationale,
    Expression<String>? summary,
    Expression<int>? createdAt,
    Expression<bool>? isCurrent,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (videoId != null) 'video_id': videoId,
      if (method != null) 'method': method,
      if (localModelId != null) 'local_model_id': localModelId,
      if (taxonomyVersion != null) 'taxonomy_version': taxonomyVersion,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (promptVersion != null) 'prompt_version': promptVersion,
      if (inputHash != null) 'input_hash': inputHash,
      if (topicId != null) 'topic_id': topicId,
      if (subtopicId != null) 'subtopic_id': subtopicId,
      if (confidence != null) 'confidence': confidence,
      if (score != null) 'score': score,
      if (insufficientEvidence != null)
        'insufficient_evidence': insufficientEvidence,
      if (rationale != null) 'rationale': rationale,
      if (summary != null) 'summary': summary,
      if (createdAt != null) 'created_at': createdAt,
      if (isCurrent != null) 'is_current': isCurrent,
    });
  }

  ClassificationsCompanion copyWith({
    Value<int>? id,
    Value<int>? videoId,
    Value<String>? method,
    Value<int?>? localModelId,
    Value<int>? taxonomyVersion,
    Value<int>? schemaVersion,
    Value<int>? promptVersion,
    Value<String>? inputHash,
    Value<int?>? topicId,
    Value<int?>? subtopicId,
    Value<String>? confidence,
    Value<double?>? score,
    Value<bool>? insufficientEvidence,
    Value<String?>? rationale,
    Value<String?>? summary,
    Value<int>? createdAt,
    Value<bool>? isCurrent,
  }) {
    return ClassificationsCompanion(
      id: id ?? this.id,
      videoId: videoId ?? this.videoId,
      method: method ?? this.method,
      localModelId: localModelId ?? this.localModelId,
      taxonomyVersion: taxonomyVersion ?? this.taxonomyVersion,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      promptVersion: promptVersion ?? this.promptVersion,
      inputHash: inputHash ?? this.inputHash,
      topicId: topicId ?? this.topicId,
      subtopicId: subtopicId ?? this.subtopicId,
      confidence: confidence ?? this.confidence,
      score: score ?? this.score,
      insufficientEvidence: insufficientEvidence ?? this.insufficientEvidence,
      rationale: rationale ?? this.rationale,
      summary: summary ?? this.summary,
      createdAt: createdAt ?? this.createdAt,
      isCurrent: isCurrent ?? this.isCurrent,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (videoId.present) {
      map['video_id'] = Variable<int>(videoId.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (localModelId.present) {
      map['local_model_id'] = Variable<int>(localModelId.value);
    }
    if (taxonomyVersion.present) {
      map['taxonomy_version'] = Variable<int>(taxonomyVersion.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (promptVersion.present) {
      map['prompt_version'] = Variable<int>(promptVersion.value);
    }
    if (inputHash.present) {
      map['input_hash'] = Variable<String>(inputHash.value);
    }
    if (topicId.present) {
      map['topic_id'] = Variable<int>(topicId.value);
    }
    if (subtopicId.present) {
      map['subtopic_id'] = Variable<int>(subtopicId.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<String>(confidence.value);
    }
    if (score.present) {
      map['score'] = Variable<double>(score.value);
    }
    if (insufficientEvidence.present) {
      map['insufficient_evidence'] = Variable<bool>(insufficientEvidence.value);
    }
    if (rationale.present) {
      map['rationale'] = Variable<String>(rationale.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (isCurrent.present) {
      map['is_current'] = Variable<bool>(isCurrent.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClassificationsCompanion(')
          ..write('id: $id, ')
          ..write('videoId: $videoId, ')
          ..write('method: $method, ')
          ..write('localModelId: $localModelId, ')
          ..write('taxonomyVersion: $taxonomyVersion, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('promptVersion: $promptVersion, ')
          ..write('inputHash: $inputHash, ')
          ..write('topicId: $topicId, ')
          ..write('subtopicId: $subtopicId, ')
          ..write('confidence: $confidence, ')
          ..write('score: $score, ')
          ..write('insufficientEvidence: $insufficientEvidence, ')
          ..write('rationale: $rationale, ')
          ..write('summary: $summary, ')
          ..write('createdAt: $createdAt, ')
          ..write('isCurrent: $isCurrent')
          ..write(')'))
        .toString();
  }
}

class EffectiveVideoTopic extends DataClass {
  final int videoId;
  final int? topicId;
  final int? subtopicId;
  final String? source;
  final String? confidence;
  const EffectiveVideoTopic({
    required this.videoId,
    this.topicId,
    this.subtopicId,
    this.source,
    this.confidence,
  });
  factory EffectiveVideoTopic.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EffectiveVideoTopic(
      videoId: serializer.fromJson<int>(json['video_id']),
      topicId: serializer.fromJson<int?>(json['topic_id']),
      subtopicId: serializer.fromJson<int?>(json['subtopic_id']),
      source: serializer.fromJson<String?>(json['source']),
      confidence: serializer.fromJson<String?>(json['confidence']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'video_id': serializer.toJson<int>(videoId),
      'topic_id': serializer.toJson<int?>(topicId),
      'subtopic_id': serializer.toJson<int?>(subtopicId),
      'source': serializer.toJson<String?>(source),
      'confidence': serializer.toJson<String?>(confidence),
    };
  }

  EffectiveVideoTopic copyWith({
    int? videoId,
    Value<int?> topicId = const Value.absent(),
    Value<int?> subtopicId = const Value.absent(),
    Value<String?> source = const Value.absent(),
    Value<String?> confidence = const Value.absent(),
  }) => EffectiveVideoTopic(
    videoId: videoId ?? this.videoId,
    topicId: topicId.present ? topicId.value : this.topicId,
    subtopicId: subtopicId.present ? subtopicId.value : this.subtopicId,
    source: source.present ? source.value : this.source,
    confidence: confidence.present ? confidence.value : this.confidence,
  );
  @override
  String toString() {
    return (StringBuffer('EffectiveVideoTopic(')
          ..write('videoId: $videoId, ')
          ..write('topicId: $topicId, ')
          ..write('subtopicId: $subtopicId, ')
          ..write('source: $source, ')
          ..write('confidence: $confidence')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(videoId, topicId, subtopicId, source, confidence);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EffectiveVideoTopic &&
          other.videoId == this.videoId &&
          other.topicId == this.topicId &&
          other.subtopicId == this.subtopicId &&
          other.source == this.source &&
          other.confidence == this.confidence);
}

class EffectiveVideoTopics
    extends ViewInfo<EffectiveVideoTopics, EffectiveVideoTopic>
    implements HasResultSet {
  final String? _alias;
  @override
  final _$AppDatabase attachedDatabase;
  EffectiveVideoTopics(this.attachedDatabase, [this._alias]);
  @override
  List<GeneratedColumn> get $columns => [
    videoId,
    topicId,
    subtopicId,
    source,
    confidence,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'effective_video_topics';
  @override
  Map<SqlDialect, String> get createViewStatements => {
    SqlDialect.sqlite: 'CREATE VIEW effective_video_topics AS SELECT v.id AS video_id, CASE WHEN uc.mark_unclassified = 1 THEN NULL WHEN uc.topic_id IS NOT NULL THEN uc.topic_id WHEN r.topic_id IS NOT NULL THEN r.topic_id ELSE mc.topic_id END AS topic_id, CASE WHEN uc.mark_unclassified = 1 THEN NULL WHEN uc.topic_id IS NOT NULL THEN uc.subtopic_id WHEN r.topic_id IS NOT NULL THEN NULL ELSE mc.subtopic_id END AS subtopic_id, CASE WHEN uc.mark_unclassified = 1 THEN \'user\' WHEN uc.topic_id IS NOT NULL THEN \'user\' WHEN r.topic_id IS NOT NULL THEN \'channel_rule\' ELSE mc.method END AS source, CASE WHEN uc.mark_unclassified = 1 OR uc.topic_id IS NOT NULL OR r.topic_id IS NOT NULL THEN \'high\' ELSE mc.confidence END AS confidence FROM videos AS v LEFT JOIN user_video_corrections AS uc ON uc.video_id = v.id LEFT JOIN user_channel_rules AS r ON r.channel_id = v.channel_id LEFT JOIN classifications AS mc ON mc.id = (SELECT c.id FROM classifications AS c WHERE c.video_id = v.id AND c.is_current = 1 AND c.insufficient_evidence = 0 ORDER BY CASE c.method WHEN \'llm\' THEN 3 WHEN \'embedding\' THEN 2 ELSE 1 END DESC LIMIT 1)',
  };
  @override
  EffectiveVideoTopics get asDslTable => this;
  @override
  EffectiveVideoTopic map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EffectiveVideoTopic(
      videoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}video_id'],
      )!,
      topicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}topic_id'],
      ),
      subtopicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtopic_id'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confidence'],
      ),
    );
  }

  late final GeneratedColumn<int> videoId = GeneratedColumn<int>(
    'video_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
  );
  late final GeneratedColumn<int> topicId = GeneratedColumn<int>(
    'topic_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
  );
  late final GeneratedColumn<int> subtopicId = GeneratedColumn<int>(
    'subtopic_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
  );
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
  );
  late final GeneratedColumn<String> confidence = GeneratedColumn<String>(
    'confidence',
    aliasedName,
    true,
    type: DriftSqlType.string,
  );
  @override
  EffectiveVideoTopics createAlias(String alias) {
    return EffectiveVideoTopics(attachedDatabase, alias);
  }

  @override
  Query? get query => null;
  @override
  Set<String> get readTables => const {
    'videos',
    'user_video_corrections',
    'user_channel_rules',
    'classifications',
    'topics',
    'channels',
  };
}

class $TagsTable extends Tags with TableInfo<$TagsTable, TagRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _normalizedMeta = const VerificationMeta(
    'normalized',
  );
  @override
  late final GeneratedColumn<String> normalized = GeneratedColumn<String>(
    'normalized',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _displayMeta = const VerificationMeta(
    'display',
  );
  @override
  late final GeneratedColumn<String> display = GeneratedColumn<String>(
    'display',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
    'origin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, normalized, display, origin];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<TagRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('normalized')) {
      context.handle(
        _normalizedMeta,
        normalized.isAcceptableOrUnknown(data['normalized']!, _normalizedMeta),
      );
    } else if (isInserting) {
      context.missing(_normalizedMeta);
    }
    if (data.containsKey('display')) {
      context.handle(
        _displayMeta,
        display.isAcceptableOrUnknown(data['display']!, _displayMeta),
      );
    } else if (isInserting) {
      context.missing(_displayMeta);
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
      );
    } else if (isInserting) {
      context.missing(_originMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TagRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TagRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      normalized: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized'],
      )!,
      display: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display'],
      )!,
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin'],
      )!,
    );
  }

  @override
  $TagsTable createAlias(String alias) {
    return $TagsTable(attachedDatabase, alias);
  }
}

class TagRow extends DataClass implements Insertable<TagRow> {
  final int id;
  final String normalized;
  final String display;

  /// rules / model / user
  final String origin;
  const TagRow({
    required this.id,
    required this.normalized,
    required this.display,
    required this.origin,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['normalized'] = Variable<String>(normalized);
    map['display'] = Variable<String>(display);
    map['origin'] = Variable<String>(origin);
    return map;
  }

  TagsCompanion toCompanion(bool nullToAbsent) {
    return TagsCompanion(
      id: Value(id),
      normalized: Value(normalized),
      display: Value(display),
      origin: Value(origin),
    );
  }

  factory TagRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TagRow(
      id: serializer.fromJson<int>(json['id']),
      normalized: serializer.fromJson<String>(json['normalized']),
      display: serializer.fromJson<String>(json['display']),
      origin: serializer.fromJson<String>(json['origin']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'normalized': serializer.toJson<String>(normalized),
      'display': serializer.toJson<String>(display),
      'origin': serializer.toJson<String>(origin),
    };
  }

  TagRow copyWith({
    int? id,
    String? normalized,
    String? display,
    String? origin,
  }) => TagRow(
    id: id ?? this.id,
    normalized: normalized ?? this.normalized,
    display: display ?? this.display,
    origin: origin ?? this.origin,
  );
  TagRow copyWithCompanion(TagsCompanion data) {
    return TagRow(
      id: data.id.present ? data.id.value : this.id,
      normalized: data.normalized.present
          ? data.normalized.value
          : this.normalized,
      display: data.display.present ? data.display.value : this.display,
      origin: data.origin.present ? data.origin.value : this.origin,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TagRow(')
          ..write('id: $id, ')
          ..write('normalized: $normalized, ')
          ..write('display: $display, ')
          ..write('origin: $origin')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, normalized, display, origin);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TagRow &&
          other.id == this.id &&
          other.normalized == this.normalized &&
          other.display == this.display &&
          other.origin == this.origin);
}

class TagsCompanion extends UpdateCompanion<TagRow> {
  final Value<int> id;
  final Value<String> normalized;
  final Value<String> display;
  final Value<String> origin;
  const TagsCompanion({
    this.id = const Value.absent(),
    this.normalized = const Value.absent(),
    this.display = const Value.absent(),
    this.origin = const Value.absent(),
  });
  TagsCompanion.insert({
    this.id = const Value.absent(),
    required String normalized,
    required String display,
    required String origin,
  }) : normalized = Value(normalized),
       display = Value(display),
       origin = Value(origin);
  static Insertable<TagRow> custom({
    Expression<int>? id,
    Expression<String>? normalized,
    Expression<String>? display,
    Expression<String>? origin,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (normalized != null) 'normalized': normalized,
      if (display != null) 'display': display,
      if (origin != null) 'origin': origin,
    });
  }

  TagsCompanion copyWith({
    Value<int>? id,
    Value<String>? normalized,
    Value<String>? display,
    Value<String>? origin,
  }) {
    return TagsCompanion(
      id: id ?? this.id,
      normalized: normalized ?? this.normalized,
      display: display ?? this.display,
      origin: origin ?? this.origin,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (normalized.present) {
      map['normalized'] = Variable<String>(normalized.value);
    }
    if (display.present) {
      map['display'] = Variable<String>(display.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagsCompanion(')
          ..write('id: $id, ')
          ..write('normalized: $normalized, ')
          ..write('display: $display, ')
          ..write('origin: $origin')
          ..write(')'))
        .toString();
  }
}

class $ClassificationTagsTable extends ClassificationTags
    with TableInfo<$ClassificationTagsTable, ClassificationTagRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClassificationTagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _classificationIdMeta = const VerificationMeta(
    'classificationId',
  );
  @override
  late final GeneratedColumn<int> classificationId = GeneratedColumn<int>(
    'classification_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES classifications (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<int> tagId = GeneratedColumn<int>(
    'tag_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tags (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<double> score = GeneratedColumn<double>(
    'score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [classificationId, tagId, score];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'classification_tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClassificationTagRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('classification_id')) {
      context.handle(
        _classificationIdMeta,
        classificationId.isAcceptableOrUnknown(
          data['classification_id']!,
          _classificationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_classificationIdMeta);
    }
    if (data.containsKey('tag_id')) {
      context.handle(
        _tagIdMeta,
        tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tagIdMeta);
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {classificationId, tagId};
  @override
  ClassificationTagRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClassificationTagRow(
      classificationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}classification_id'],
      )!,
      tagId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tag_id'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}score'],
      ),
    );
  }

  @override
  $ClassificationTagsTable createAlias(String alias) {
    return $ClassificationTagsTable(attachedDatabase, alias);
  }
}

class ClassificationTagRow extends DataClass
    implements Insertable<ClassificationTagRow> {
  final int classificationId;
  final int tagId;
  final double? score;
  const ClassificationTagRow({
    required this.classificationId,
    required this.tagId,
    this.score,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['classification_id'] = Variable<int>(classificationId);
    map['tag_id'] = Variable<int>(tagId);
    if (!nullToAbsent || score != null) {
      map['score'] = Variable<double>(score);
    }
    return map;
  }

  ClassificationTagsCompanion toCompanion(bool nullToAbsent) {
    return ClassificationTagsCompanion(
      classificationId: Value(classificationId),
      tagId: Value(tagId),
      score: score == null && nullToAbsent
          ? const Value.absent()
          : Value(score),
    );
  }

  factory ClassificationTagRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClassificationTagRow(
      classificationId: serializer.fromJson<int>(json['classificationId']),
      tagId: serializer.fromJson<int>(json['tagId']),
      score: serializer.fromJson<double?>(json['score']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'classificationId': serializer.toJson<int>(classificationId),
      'tagId': serializer.toJson<int>(tagId),
      'score': serializer.toJson<double?>(score),
    };
  }

  ClassificationTagRow copyWith({
    int? classificationId,
    int? tagId,
    Value<double?> score = const Value.absent(),
  }) => ClassificationTagRow(
    classificationId: classificationId ?? this.classificationId,
    tagId: tagId ?? this.tagId,
    score: score.present ? score.value : this.score,
  );
  ClassificationTagRow copyWithCompanion(ClassificationTagsCompanion data) {
    return ClassificationTagRow(
      classificationId: data.classificationId.present
          ? data.classificationId.value
          : this.classificationId,
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
      score: data.score.present ? data.score.value : this.score,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClassificationTagRow(')
          ..write('classificationId: $classificationId, ')
          ..write('tagId: $tagId, ')
          ..write('score: $score')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(classificationId, tagId, score);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClassificationTagRow &&
          other.classificationId == this.classificationId &&
          other.tagId == this.tagId &&
          other.score == this.score);
}

class ClassificationTagsCompanion
    extends UpdateCompanion<ClassificationTagRow> {
  final Value<int> classificationId;
  final Value<int> tagId;
  final Value<double?> score;
  final Value<int> rowid;
  const ClassificationTagsCompanion({
    this.classificationId = const Value.absent(),
    this.tagId = const Value.absent(),
    this.score = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClassificationTagsCompanion.insert({
    required int classificationId,
    required int tagId,
    this.score = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : classificationId = Value(classificationId),
       tagId = Value(tagId);
  static Insertable<ClassificationTagRow> custom({
    Expression<int>? classificationId,
    Expression<int>? tagId,
    Expression<double>? score,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (classificationId != null) 'classification_id': classificationId,
      if (tagId != null) 'tag_id': tagId,
      if (score != null) 'score': score,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClassificationTagsCompanion copyWith({
    Value<int>? classificationId,
    Value<int>? tagId,
    Value<double?>? score,
    Value<int>? rowid,
  }) {
    return ClassificationTagsCompanion(
      classificationId: classificationId ?? this.classificationId,
      tagId: tagId ?? this.tagId,
      score: score ?? this.score,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (classificationId.present) {
      map['classification_id'] = Variable<int>(classificationId.value);
    }
    if (tagId.present) {
      map['tag_id'] = Variable<int>(tagId.value);
    }
    if (score.present) {
      map['score'] = Variable<double>(score.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClassificationTagsCompanion(')
          ..write('classificationId: $classificationId, ')
          ..write('tagId: $tagId, ')
          ..write('score: $score, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserVideoTagsTable extends UserVideoTags
    with TableInfo<$UserVideoTagsTable, UserVideoTagRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserVideoTagsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<int> tagId = GeneratedColumn<int>(
    'tag_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tags (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [videoId, tagId, action];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_video_tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserVideoTagRow> instance, {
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
    if (data.containsKey('tag_id')) {
      context.handle(
        _tagIdMeta,
        tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tagIdMeta);
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {videoId, tagId};
  @override
  UserVideoTagRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserVideoTagRow(
      videoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}video_id'],
      )!,
      tagId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tag_id'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
    );
  }

  @override
  $UserVideoTagsTable createAlias(String alias) {
    return $UserVideoTagsTable(attachedDatabase, alias);
  }
}

class UserVideoTagRow extends DataClass implements Insertable<UserVideoTagRow> {
  final int videoId;
  final int tagId;

  /// add / remove
  final String action;
  const UserVideoTagRow({
    required this.videoId,
    required this.tagId,
    required this.action,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['video_id'] = Variable<int>(videoId);
    map['tag_id'] = Variable<int>(tagId);
    map['action'] = Variable<String>(action);
    return map;
  }

  UserVideoTagsCompanion toCompanion(bool nullToAbsent) {
    return UserVideoTagsCompanion(
      videoId: Value(videoId),
      tagId: Value(tagId),
      action: Value(action),
    );
  }

  factory UserVideoTagRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserVideoTagRow(
      videoId: serializer.fromJson<int>(json['videoId']),
      tagId: serializer.fromJson<int>(json['tagId']),
      action: serializer.fromJson<String>(json['action']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'videoId': serializer.toJson<int>(videoId),
      'tagId': serializer.toJson<int>(tagId),
      'action': serializer.toJson<String>(action),
    };
  }

  UserVideoTagRow copyWith({int? videoId, int? tagId, String? action}) =>
      UserVideoTagRow(
        videoId: videoId ?? this.videoId,
        tagId: tagId ?? this.tagId,
        action: action ?? this.action,
      );
  UserVideoTagRow copyWithCompanion(UserVideoTagsCompanion data) {
    return UserVideoTagRow(
      videoId: data.videoId.present ? data.videoId.value : this.videoId,
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
      action: data.action.present ? data.action.value : this.action,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserVideoTagRow(')
          ..write('videoId: $videoId, ')
          ..write('tagId: $tagId, ')
          ..write('action: $action')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(videoId, tagId, action);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserVideoTagRow &&
          other.videoId == this.videoId &&
          other.tagId == this.tagId &&
          other.action == this.action);
}

class UserVideoTagsCompanion extends UpdateCompanion<UserVideoTagRow> {
  final Value<int> videoId;
  final Value<int> tagId;
  final Value<String> action;
  final Value<int> rowid;
  const UserVideoTagsCompanion({
    this.videoId = const Value.absent(),
    this.tagId = const Value.absent(),
    this.action = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserVideoTagsCompanion.insert({
    required int videoId,
    required int tagId,
    required String action,
    this.rowid = const Value.absent(),
  }) : videoId = Value(videoId),
       tagId = Value(tagId),
       action = Value(action);
  static Insertable<UserVideoTagRow> custom({
    Expression<int>? videoId,
    Expression<int>? tagId,
    Expression<String>? action,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (videoId != null) 'video_id': videoId,
      if (tagId != null) 'tag_id': tagId,
      if (action != null) 'action': action,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserVideoTagsCompanion copyWith({
    Value<int>? videoId,
    Value<int>? tagId,
    Value<String>? action,
    Value<int>? rowid,
  }) {
    return UserVideoTagsCompanion(
      videoId: videoId ?? this.videoId,
      tagId: tagId ?? this.tagId,
      action: action ?? this.action,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (videoId.present) {
      map['video_id'] = Variable<int>(videoId.value);
    }
    if (tagId.present) {
      map['tag_id'] = Variable<int>(tagId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserVideoTagsCompanion(')
          ..write('videoId: $videoId, ')
          ..write('tagId: $tagId, ')
          ..write('action: $action, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class EffectiveVideoTag extends DataClass {
  final int videoId;
  final int tagId;
  const EffectiveVideoTag({required this.videoId, required this.tagId});
  factory EffectiveVideoTag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EffectiveVideoTag(
      videoId: serializer.fromJson<int>(json['video_id']),
      tagId: serializer.fromJson<int>(json['tag_id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'video_id': serializer.toJson<int>(videoId),
      'tag_id': serializer.toJson<int>(tagId),
    };
  }

  EffectiveVideoTag copyWith({int? videoId, int? tagId}) => EffectiveVideoTag(
    videoId: videoId ?? this.videoId,
    tagId: tagId ?? this.tagId,
  );
  @override
  String toString() {
    return (StringBuffer('EffectiveVideoTag(')
          ..write('videoId: $videoId, ')
          ..write('tagId: $tagId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(videoId, tagId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EffectiveVideoTag &&
          other.videoId == this.videoId &&
          other.tagId == this.tagId);
}

class EffectiveVideoTags extends ViewInfo<EffectiveVideoTags, EffectiveVideoTag>
    implements HasResultSet {
  final String? _alias;
  @override
  final _$AppDatabase attachedDatabase;
  EffectiveVideoTags(this.attachedDatabase, [this._alias]);
  @override
  List<GeneratedColumn> get $columns => [videoId, tagId];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'effective_video_tags';
  @override
  Map<SqlDialect, String> get createViewStatements => {
    SqlDialect.sqlite: 'CREATE VIEW effective_video_tags AS SELECT t.video_id AS video_id, t.tag_id AS tag_id FROM (SELECT c.video_id AS video_id, ct.tag_id AS tag_id FROM classification_tags AS ct JOIN classifications AS c ON c.id = ct.classification_id WHERE c.is_current = 1 UNION SELECT video_id, tag_id FROM user_video_tags WHERE "action" = \'add\') AS t WHERE NOT EXISTS (SELECT 1 FROM user_video_tags AS x WHERE x.video_id = t.video_id AND x.tag_id = t.tag_id AND x."action" = \'remove\')',
  };
  @override
  EffectiveVideoTags get asDslTable => this;
  @override
  EffectiveVideoTag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EffectiveVideoTag(
      videoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}video_id'],
      )!,
      tagId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tag_id'],
      )!,
    );
  }

  late final GeneratedColumn<int> videoId = GeneratedColumn<int>(
    'video_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
  );
  late final GeneratedColumn<int> tagId = GeneratedColumn<int>(
    'tag_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
  );
  @override
  EffectiveVideoTags createAlias(String alias) {
    return EffectiveVideoTags(attachedDatabase, alias);
  }

  @override
  Query? get query => null;
  @override
  Set<String> get readTables => const {
    'classification_tags',
    'classifications',
    'user_video_tags',
    'videos',
    'tags',
    'channels',
    'topics',
  };
}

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

class $TagAliasesTable extends TagAliases
    with TableInfo<$TagAliasesTable, TagAliasRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagAliasesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _aliasNormalizedMeta = const VerificationMeta(
    'aliasNormalized',
  );
  @override
  late final GeneratedColumn<String> aliasNormalized = GeneratedColumn<String>(
    'alias_normalized',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<int> tagId = GeneratedColumn<int>(
    'tag_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tags (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [aliasNormalized, tagId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tag_aliases';
  @override
  VerificationContext validateIntegrity(
    Insertable<TagAliasRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('alias_normalized')) {
      context.handle(
        _aliasNormalizedMeta,
        aliasNormalized.isAcceptableOrUnknown(
          data['alias_normalized']!,
          _aliasNormalizedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_aliasNormalizedMeta);
    }
    if (data.containsKey('tag_id')) {
      context.handle(
        _tagIdMeta,
        tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tagIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {aliasNormalized};
  @override
  TagAliasRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TagAliasRow(
      aliasNormalized: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alias_normalized'],
      )!,
      tagId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tag_id'],
      )!,
    );
  }

  @override
  $TagAliasesTable createAlias(String alias) {
    return $TagAliasesTable(attachedDatabase, alias);
  }
}

class TagAliasRow extends DataClass implements Insertable<TagAliasRow> {
  final String aliasNormalized;
  final int tagId;
  const TagAliasRow({required this.aliasNormalized, required this.tagId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['alias_normalized'] = Variable<String>(aliasNormalized);
    map['tag_id'] = Variable<int>(tagId);
    return map;
  }

  TagAliasesCompanion toCompanion(bool nullToAbsent) {
    return TagAliasesCompanion(
      aliasNormalized: Value(aliasNormalized),
      tagId: Value(tagId),
    );
  }

  factory TagAliasRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TagAliasRow(
      aliasNormalized: serializer.fromJson<String>(json['aliasNormalized']),
      tagId: serializer.fromJson<int>(json['tagId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'aliasNormalized': serializer.toJson<String>(aliasNormalized),
      'tagId': serializer.toJson<int>(tagId),
    };
  }

  TagAliasRow copyWith({String? aliasNormalized, int? tagId}) => TagAliasRow(
    aliasNormalized: aliasNormalized ?? this.aliasNormalized,
    tagId: tagId ?? this.tagId,
  );
  TagAliasRow copyWithCompanion(TagAliasesCompanion data) {
    return TagAliasRow(
      aliasNormalized: data.aliasNormalized.present
          ? data.aliasNormalized.value
          : this.aliasNormalized,
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TagAliasRow(')
          ..write('aliasNormalized: $aliasNormalized, ')
          ..write('tagId: $tagId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(aliasNormalized, tagId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TagAliasRow &&
          other.aliasNormalized == this.aliasNormalized &&
          other.tagId == this.tagId);
}

class TagAliasesCompanion extends UpdateCompanion<TagAliasRow> {
  final Value<String> aliasNormalized;
  final Value<int> tagId;
  final Value<int> rowid;
  const TagAliasesCompanion({
    this.aliasNormalized = const Value.absent(),
    this.tagId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TagAliasesCompanion.insert({
    required String aliasNormalized,
    required int tagId,
    this.rowid = const Value.absent(),
  }) : aliasNormalized = Value(aliasNormalized),
       tagId = Value(tagId);
  static Insertable<TagAliasRow> custom({
    Expression<String>? aliasNormalized,
    Expression<int>? tagId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (aliasNormalized != null) 'alias_normalized': aliasNormalized,
      if (tagId != null) 'tag_id': tagId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TagAliasesCompanion copyWith({
    Value<String>? aliasNormalized,
    Value<int>? tagId,
    Value<int>? rowid,
  }) {
    return TagAliasesCompanion(
      aliasNormalized: aliasNormalized ?? this.aliasNormalized,
      tagId: tagId ?? this.tagId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (aliasNormalized.present) {
      map['alias_normalized'] = Variable<String>(aliasNormalized.value);
    }
    if (tagId.present) {
      map['tag_id'] = Variable<int>(tagId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagAliasesCompanion(')
          ..write('aliasNormalized: $aliasNormalized, ')
          ..write('tagId: $tagId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSettingRow> {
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
    Insertable<AppSettingRow> instance, {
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
  AppSettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingRow(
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

class AppSettingRow extends DataClass implements Insertable<AppSettingRow> {
  final String key;
  final String value;
  const AppSettingRow({required this.key, required this.value});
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

  factory AppSettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingRow(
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

  AppSettingRow copyWith({String? key, String? value}) =>
      AppSettingRow(key: key ?? this.key, value: value ?? this.value);
  AppSettingRow copyWithCompanion(AppSettingsCompanion data) {
    return AppSettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingRow(')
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
      (other is AppSettingRow &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingsCompanion extends UpdateCompanion<AppSettingRow> {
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
  static Insertable<AppSettingRow> custom({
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

class $LocalModelsTable extends LocalModels
    with TableInfo<$LocalModelsTable, LocalModelRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalModelsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _runtimeMeta = const VerificationMeta(
    'runtime',
  );
  @override
  late final GeneratedColumn<String> runtime = GeneratedColumn<String>(
    'runtime',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sha256Meta = const VerificationMeta('sha256');
  @override
  late final GeneratedColumn<String> sha256 = GeneratedColumn<String>(
    'sha256',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recognizedAsMeta = const VerificationMeta(
    'recognizedAs',
  );
  @override
  late final GeneratedColumn<String> recognizedAs = GeneratedColumn<String>(
    'recognized_as',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _licenseMeta = const VerificationMeta(
    'license',
  );
  @override
  late final GeneratedColumn<String> license = GeneratedColumn<String>(
    'license',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _licenseAcknowledgedMeta =
      const VerificationMeta('licenseAcknowledged');
  @override
  late final GeneratedColumn<bool> licenseAcknowledged = GeneratedColumn<bool>(
    'license_acknowledged',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("license_acknowledged" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _outputDimsMeta = const VerificationMeta(
    'outputDims',
  );
  @override
  late final GeneratedColumn<int> outputDims = GeneratedColumn<int>(
    'output_dims',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(256),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _loadMsMeta = const VerificationMeta('loadMs');
  @override
  late final GeneratedColumn<int> loadMs = GeneratedColumn<int>(
    'load_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _benchMsMeta = const VerificationMeta(
    'benchMs',
  );
  @override
  late final GeneratedColumn<int> benchMs = GeneratedColumn<int>(
    'bench_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _testCorrectMeta = const VerificationMeta(
    'testCorrect',
  );
  @override
  late final GeneratedColumn<int> testCorrect = GeneratedColumn<int>(
    'test_correct',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _importedAtMeta = const VerificationMeta(
    'importedAt',
  );
  @override
  late final GeneratedColumn<int> importedAt = GeneratedColumn<int>(
    'imported_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    runtime,
    displayName,
    filePath,
    sizeBytes,
    sha256,
    recognizedAs,
    license,
    licenseAcknowledged,
    status,
    enabled,
    outputDims,
    lastError,
    loadMs,
    benchMs,
    testCorrect,
    importedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_models';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalModelRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('runtime')) {
      context.handle(
        _runtimeMeta,
        runtime.isAcceptableOrUnknown(data['runtime']!, _runtimeMeta),
      );
    } else if (isInserting) {
      context.missing(_runtimeMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    if (data.containsKey('sha256')) {
      context.handle(
        _sha256Meta,
        sha256.isAcceptableOrUnknown(data['sha256']!, _sha256Meta),
      );
    } else if (isInserting) {
      context.missing(_sha256Meta);
    }
    if (data.containsKey('recognized_as')) {
      context.handle(
        _recognizedAsMeta,
        recognizedAs.isAcceptableOrUnknown(
          data['recognized_as']!,
          _recognizedAsMeta,
        ),
      );
    }
    if (data.containsKey('license')) {
      context.handle(
        _licenseMeta,
        license.isAcceptableOrUnknown(data['license']!, _licenseMeta),
      );
    }
    if (data.containsKey('license_acknowledged')) {
      context.handle(
        _licenseAcknowledgedMeta,
        licenseAcknowledged.isAcceptableOrUnknown(
          data['license_acknowledged']!,
          _licenseAcknowledgedMeta,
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
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('output_dims')) {
      context.handle(
        _outputDimsMeta,
        outputDims.isAcceptableOrUnknown(data['output_dims']!, _outputDimsMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('load_ms')) {
      context.handle(
        _loadMsMeta,
        loadMs.isAcceptableOrUnknown(data['load_ms']!, _loadMsMeta),
      );
    }
    if (data.containsKey('bench_ms')) {
      context.handle(
        _benchMsMeta,
        benchMs.isAcceptableOrUnknown(data['bench_ms']!, _benchMsMeta),
      );
    }
    if (data.containsKey('test_correct')) {
      context.handle(
        _testCorrectMeta,
        testCorrect.isAcceptableOrUnknown(
          data['test_correct']!,
          _testCorrectMeta,
        ),
      );
    }
    if (data.containsKey('imported_at')) {
      context.handle(
        _importedAtMeta,
        importedAt.isAcceptableOrUnknown(data['imported_at']!, _importedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_importedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalModelRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalModelRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      runtime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}runtime'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      sha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sha256'],
      )!,
      recognizedAs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recognized_as'],
      ),
      license: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license'],
      ),
      licenseAcknowledged: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}license_acknowledged'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      outputDims: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}output_dims'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      loadMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}load_ms'],
      ),
      benchMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bench_ms'],
      ),
      testCorrect: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}test_correct'],
      ),
      importedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_at'],
      )!,
    );
  }

  @override
  $LocalModelsTable createAlias(String alias) {
    return $LocalModelsTable(attachedDatabase, alias);
  }
}

class LocalModelRow extends DataClass implements Insertable<LocalModelRow> {
  final int id;

  /// embedding / llm, read from the file's metadata at import
  final String kind;

  /// litert-lm
  final String runtime;
  final String displayName;

  /// App-private path under files/models/.
  final String filePath;
  final int sizeBytes;
  final String sha256;

  /// Key of a known model whose published checksum matched, or null.
  final String? recognizedAs;
  final String? license;
  final bool licenseAcknowledged;

  /// imported / testing / compatible / incompatible
  final String status;
  final bool enabled;
  final int outputDims;
  final String? lastError;
  final int? loadMs;

  /// LLMs only (schema v4): latency of the synthetic test batch and how many
  /// of its titles were answered as expected.
  final int? benchMs;
  final int? testCorrect;
  final int importedAt;
  const LocalModelRow({
    required this.id,
    required this.kind,
    required this.runtime,
    required this.displayName,
    required this.filePath,
    required this.sizeBytes,
    required this.sha256,
    this.recognizedAs,
    this.license,
    required this.licenseAcknowledged,
    required this.status,
    required this.enabled,
    required this.outputDims,
    this.lastError,
    this.loadMs,
    this.benchMs,
    this.testCorrect,
    required this.importedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['kind'] = Variable<String>(kind);
    map['runtime'] = Variable<String>(runtime);
    map['display_name'] = Variable<String>(displayName);
    map['file_path'] = Variable<String>(filePath);
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['sha256'] = Variable<String>(sha256);
    if (!nullToAbsent || recognizedAs != null) {
      map['recognized_as'] = Variable<String>(recognizedAs);
    }
    if (!nullToAbsent || license != null) {
      map['license'] = Variable<String>(license);
    }
    map['license_acknowledged'] = Variable<bool>(licenseAcknowledged);
    map['status'] = Variable<String>(status);
    map['enabled'] = Variable<bool>(enabled);
    map['output_dims'] = Variable<int>(outputDims);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    if (!nullToAbsent || loadMs != null) {
      map['load_ms'] = Variable<int>(loadMs);
    }
    if (!nullToAbsent || benchMs != null) {
      map['bench_ms'] = Variable<int>(benchMs);
    }
    if (!nullToAbsent || testCorrect != null) {
      map['test_correct'] = Variable<int>(testCorrect);
    }
    map['imported_at'] = Variable<int>(importedAt);
    return map;
  }

  LocalModelsCompanion toCompanion(bool nullToAbsent) {
    return LocalModelsCompanion(
      id: Value(id),
      kind: Value(kind),
      runtime: Value(runtime),
      displayName: Value(displayName),
      filePath: Value(filePath),
      sizeBytes: Value(sizeBytes),
      sha256: Value(sha256),
      recognizedAs: recognizedAs == null && nullToAbsent
          ? const Value.absent()
          : Value(recognizedAs),
      license: license == null && nullToAbsent
          ? const Value.absent()
          : Value(license),
      licenseAcknowledged: Value(licenseAcknowledged),
      status: Value(status),
      enabled: Value(enabled),
      outputDims: Value(outputDims),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      loadMs: loadMs == null && nullToAbsent
          ? const Value.absent()
          : Value(loadMs),
      benchMs: benchMs == null && nullToAbsent
          ? const Value.absent()
          : Value(benchMs),
      testCorrect: testCorrect == null && nullToAbsent
          ? const Value.absent()
          : Value(testCorrect),
      importedAt: Value(importedAt),
    );
  }

  factory LocalModelRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalModelRow(
      id: serializer.fromJson<int>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      runtime: serializer.fromJson<String>(json['runtime']),
      displayName: serializer.fromJson<String>(json['displayName']),
      filePath: serializer.fromJson<String>(json['filePath']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      sha256: serializer.fromJson<String>(json['sha256']),
      recognizedAs: serializer.fromJson<String?>(json['recognizedAs']),
      license: serializer.fromJson<String?>(json['license']),
      licenseAcknowledged: serializer.fromJson<bool>(
        json['licenseAcknowledged'],
      ),
      status: serializer.fromJson<String>(json['status']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      outputDims: serializer.fromJson<int>(json['outputDims']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      loadMs: serializer.fromJson<int?>(json['loadMs']),
      benchMs: serializer.fromJson<int?>(json['benchMs']),
      testCorrect: serializer.fromJson<int?>(json['testCorrect']),
      importedAt: serializer.fromJson<int>(json['importedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'kind': serializer.toJson<String>(kind),
      'runtime': serializer.toJson<String>(runtime),
      'displayName': serializer.toJson<String>(displayName),
      'filePath': serializer.toJson<String>(filePath),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'sha256': serializer.toJson<String>(sha256),
      'recognizedAs': serializer.toJson<String?>(recognizedAs),
      'license': serializer.toJson<String?>(license),
      'licenseAcknowledged': serializer.toJson<bool>(licenseAcknowledged),
      'status': serializer.toJson<String>(status),
      'enabled': serializer.toJson<bool>(enabled),
      'outputDims': serializer.toJson<int>(outputDims),
      'lastError': serializer.toJson<String?>(lastError),
      'loadMs': serializer.toJson<int?>(loadMs),
      'benchMs': serializer.toJson<int?>(benchMs),
      'testCorrect': serializer.toJson<int?>(testCorrect),
      'importedAt': serializer.toJson<int>(importedAt),
    };
  }

  LocalModelRow copyWith({
    int? id,
    String? kind,
    String? runtime,
    String? displayName,
    String? filePath,
    int? sizeBytes,
    String? sha256,
    Value<String?> recognizedAs = const Value.absent(),
    Value<String?> license = const Value.absent(),
    bool? licenseAcknowledged,
    String? status,
    bool? enabled,
    int? outputDims,
    Value<String?> lastError = const Value.absent(),
    Value<int?> loadMs = const Value.absent(),
    Value<int?> benchMs = const Value.absent(),
    Value<int?> testCorrect = const Value.absent(),
    int? importedAt,
  }) => LocalModelRow(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    runtime: runtime ?? this.runtime,
    displayName: displayName ?? this.displayName,
    filePath: filePath ?? this.filePath,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    sha256: sha256 ?? this.sha256,
    recognizedAs: recognizedAs.present ? recognizedAs.value : this.recognizedAs,
    license: license.present ? license.value : this.license,
    licenseAcknowledged: licenseAcknowledged ?? this.licenseAcknowledged,
    status: status ?? this.status,
    enabled: enabled ?? this.enabled,
    outputDims: outputDims ?? this.outputDims,
    lastError: lastError.present ? lastError.value : this.lastError,
    loadMs: loadMs.present ? loadMs.value : this.loadMs,
    benchMs: benchMs.present ? benchMs.value : this.benchMs,
    testCorrect: testCorrect.present ? testCorrect.value : this.testCorrect,
    importedAt: importedAt ?? this.importedAt,
  );
  LocalModelRow copyWithCompanion(LocalModelsCompanion data) {
    return LocalModelRow(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      runtime: data.runtime.present ? data.runtime.value : this.runtime,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      sha256: data.sha256.present ? data.sha256.value : this.sha256,
      recognizedAs: data.recognizedAs.present
          ? data.recognizedAs.value
          : this.recognizedAs,
      license: data.license.present ? data.license.value : this.license,
      licenseAcknowledged: data.licenseAcknowledged.present
          ? data.licenseAcknowledged.value
          : this.licenseAcknowledged,
      status: data.status.present ? data.status.value : this.status,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      outputDims: data.outputDims.present
          ? data.outputDims.value
          : this.outputDims,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      loadMs: data.loadMs.present ? data.loadMs.value : this.loadMs,
      benchMs: data.benchMs.present ? data.benchMs.value : this.benchMs,
      testCorrect: data.testCorrect.present
          ? data.testCorrect.value
          : this.testCorrect,
      importedAt: data.importedAt.present
          ? data.importedAt.value
          : this.importedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalModelRow(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('runtime: $runtime, ')
          ..write('displayName: $displayName, ')
          ..write('filePath: $filePath, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('sha256: $sha256, ')
          ..write('recognizedAs: $recognizedAs, ')
          ..write('license: $license, ')
          ..write('licenseAcknowledged: $licenseAcknowledged, ')
          ..write('status: $status, ')
          ..write('enabled: $enabled, ')
          ..write('outputDims: $outputDims, ')
          ..write('lastError: $lastError, ')
          ..write('loadMs: $loadMs, ')
          ..write('benchMs: $benchMs, ')
          ..write('testCorrect: $testCorrect, ')
          ..write('importedAt: $importedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    runtime,
    displayName,
    filePath,
    sizeBytes,
    sha256,
    recognizedAs,
    license,
    licenseAcknowledged,
    status,
    enabled,
    outputDims,
    lastError,
    loadMs,
    benchMs,
    testCorrect,
    importedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalModelRow &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.runtime == this.runtime &&
          other.displayName == this.displayName &&
          other.filePath == this.filePath &&
          other.sizeBytes == this.sizeBytes &&
          other.sha256 == this.sha256 &&
          other.recognizedAs == this.recognizedAs &&
          other.license == this.license &&
          other.licenseAcknowledged == this.licenseAcknowledged &&
          other.status == this.status &&
          other.enabled == this.enabled &&
          other.outputDims == this.outputDims &&
          other.lastError == this.lastError &&
          other.loadMs == this.loadMs &&
          other.benchMs == this.benchMs &&
          other.testCorrect == this.testCorrect &&
          other.importedAt == this.importedAt);
}

class LocalModelsCompanion extends UpdateCompanion<LocalModelRow> {
  final Value<int> id;
  final Value<String> kind;
  final Value<String> runtime;
  final Value<String> displayName;
  final Value<String> filePath;
  final Value<int> sizeBytes;
  final Value<String> sha256;
  final Value<String?> recognizedAs;
  final Value<String?> license;
  final Value<bool> licenseAcknowledged;
  final Value<String> status;
  final Value<bool> enabled;
  final Value<int> outputDims;
  final Value<String?> lastError;
  final Value<int?> loadMs;
  final Value<int?> benchMs;
  final Value<int?> testCorrect;
  final Value<int> importedAt;
  const LocalModelsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.runtime = const Value.absent(),
    this.displayName = const Value.absent(),
    this.filePath = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.sha256 = const Value.absent(),
    this.recognizedAs = const Value.absent(),
    this.license = const Value.absent(),
    this.licenseAcknowledged = const Value.absent(),
    this.status = const Value.absent(),
    this.enabled = const Value.absent(),
    this.outputDims = const Value.absent(),
    this.lastError = const Value.absent(),
    this.loadMs = const Value.absent(),
    this.benchMs = const Value.absent(),
    this.testCorrect = const Value.absent(),
    this.importedAt = const Value.absent(),
  });
  LocalModelsCompanion.insert({
    this.id = const Value.absent(),
    required String kind,
    required String runtime,
    required String displayName,
    required String filePath,
    required int sizeBytes,
    required String sha256,
    this.recognizedAs = const Value.absent(),
    this.license = const Value.absent(),
    this.licenseAcknowledged = const Value.absent(),
    required String status,
    this.enabled = const Value.absent(),
    this.outputDims = const Value.absent(),
    this.lastError = const Value.absent(),
    this.loadMs = const Value.absent(),
    this.benchMs = const Value.absent(),
    this.testCorrect = const Value.absent(),
    required int importedAt,
  }) : kind = Value(kind),
       runtime = Value(runtime),
       displayName = Value(displayName),
       filePath = Value(filePath),
       sizeBytes = Value(sizeBytes),
       sha256 = Value(sha256),
       status = Value(status),
       importedAt = Value(importedAt);
  static Insertable<LocalModelRow> custom({
    Expression<int>? id,
    Expression<String>? kind,
    Expression<String>? runtime,
    Expression<String>? displayName,
    Expression<String>? filePath,
    Expression<int>? sizeBytes,
    Expression<String>? sha256,
    Expression<String>? recognizedAs,
    Expression<String>? license,
    Expression<bool>? licenseAcknowledged,
    Expression<String>? status,
    Expression<bool>? enabled,
    Expression<int>? outputDims,
    Expression<String>? lastError,
    Expression<int>? loadMs,
    Expression<int>? benchMs,
    Expression<int>? testCorrect,
    Expression<int>? importedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (runtime != null) 'runtime': runtime,
      if (displayName != null) 'display_name': displayName,
      if (filePath != null) 'file_path': filePath,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (sha256 != null) 'sha256': sha256,
      if (recognizedAs != null) 'recognized_as': recognizedAs,
      if (license != null) 'license': license,
      if (licenseAcknowledged != null)
        'license_acknowledged': licenseAcknowledged,
      if (status != null) 'status': status,
      if (enabled != null) 'enabled': enabled,
      if (outputDims != null) 'output_dims': outputDims,
      if (lastError != null) 'last_error': lastError,
      if (loadMs != null) 'load_ms': loadMs,
      if (benchMs != null) 'bench_ms': benchMs,
      if (testCorrect != null) 'test_correct': testCorrect,
      if (importedAt != null) 'imported_at': importedAt,
    });
  }

  LocalModelsCompanion copyWith({
    Value<int>? id,
    Value<String>? kind,
    Value<String>? runtime,
    Value<String>? displayName,
    Value<String>? filePath,
    Value<int>? sizeBytes,
    Value<String>? sha256,
    Value<String?>? recognizedAs,
    Value<String?>? license,
    Value<bool>? licenseAcknowledged,
    Value<String>? status,
    Value<bool>? enabled,
    Value<int>? outputDims,
    Value<String?>? lastError,
    Value<int?>? loadMs,
    Value<int?>? benchMs,
    Value<int?>? testCorrect,
    Value<int>? importedAt,
  }) {
    return LocalModelsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      runtime: runtime ?? this.runtime,
      displayName: displayName ?? this.displayName,
      filePath: filePath ?? this.filePath,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      sha256: sha256 ?? this.sha256,
      recognizedAs: recognizedAs ?? this.recognizedAs,
      license: license ?? this.license,
      licenseAcknowledged: licenseAcknowledged ?? this.licenseAcknowledged,
      status: status ?? this.status,
      enabled: enabled ?? this.enabled,
      outputDims: outputDims ?? this.outputDims,
      lastError: lastError ?? this.lastError,
      loadMs: loadMs ?? this.loadMs,
      benchMs: benchMs ?? this.benchMs,
      testCorrect: testCorrect ?? this.testCorrect,
      importedAt: importedAt ?? this.importedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (runtime.present) {
      map['runtime'] = Variable<String>(runtime.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (sha256.present) {
      map['sha256'] = Variable<String>(sha256.value);
    }
    if (recognizedAs.present) {
      map['recognized_as'] = Variable<String>(recognizedAs.value);
    }
    if (license.present) {
      map['license'] = Variable<String>(license.value);
    }
    if (licenseAcknowledged.present) {
      map['license_acknowledged'] = Variable<bool>(licenseAcknowledged.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (outputDims.present) {
      map['output_dims'] = Variable<int>(outputDims.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (loadMs.present) {
      map['load_ms'] = Variable<int>(loadMs.value);
    }
    if (benchMs.present) {
      map['bench_ms'] = Variable<int>(benchMs.value);
    }
    if (testCorrect.present) {
      map['test_correct'] = Variable<int>(testCorrect.value);
    }
    if (importedAt.present) {
      map['imported_at'] = Variable<int>(importedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalModelsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('runtime: $runtime, ')
          ..write('displayName: $displayName, ')
          ..write('filePath: $filePath, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('sha256: $sha256, ')
          ..write('recognizedAs: $recognizedAs, ')
          ..write('license: $license, ')
          ..write('licenseAcknowledged: $licenseAcknowledged, ')
          ..write('status: $status, ')
          ..write('enabled: $enabled, ')
          ..write('outputDims: $outputDims, ')
          ..write('lastError: $lastError, ')
          ..write('loadMs: $loadMs, ')
          ..write('benchMs: $benchMs, ')
          ..write('testCorrect: $testCorrect, ')
          ..write('importedAt: $importedAt')
          ..write(')'))
        .toString();
  }
}

class $VideoEmbeddingsTable extends VideoEmbeddings
    with TableInfo<$VideoEmbeddingsTable, VideoEmbeddingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VideoEmbeddingsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _modelIdMeta = const VerificationMeta(
    'modelId',
  );
  @override
  late final GeneratedColumn<int> modelId = GeneratedColumn<int>(
    'model_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES local_models (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _inputHashMeta = const VerificationMeta(
    'inputHash',
  );
  @override
  late final GeneratedColumn<String> inputHash = GeneratedColumn<String>(
    'input_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dimsMeta = const VerificationMeta('dims');
  @override
  late final GeneratedColumn<int> dims = GeneratedColumn<int>(
    'dims',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vectorMeta = const VerificationMeta('vector');
  @override
  late final GeneratedColumn<Uint8List> vector = GeneratedColumn<Uint8List>(
    'vector',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    videoId,
    modelId,
    inputHash,
    dims,
    vector,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'video_embeddings';
  @override
  VerificationContext validateIntegrity(
    Insertable<VideoEmbeddingRow> instance, {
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
    if (data.containsKey('model_id')) {
      context.handle(
        _modelIdMeta,
        modelId.isAcceptableOrUnknown(data['model_id']!, _modelIdMeta),
      );
    } else if (isInserting) {
      context.missing(_modelIdMeta);
    }
    if (data.containsKey('input_hash')) {
      context.handle(
        _inputHashMeta,
        inputHash.isAcceptableOrUnknown(data['input_hash']!, _inputHashMeta),
      );
    } else if (isInserting) {
      context.missing(_inputHashMeta);
    }
    if (data.containsKey('dims')) {
      context.handle(
        _dimsMeta,
        dims.isAcceptableOrUnknown(data['dims']!, _dimsMeta),
      );
    } else if (isInserting) {
      context.missing(_dimsMeta);
    }
    if (data.containsKey('vector')) {
      context.handle(
        _vectorMeta,
        vector.isAcceptableOrUnknown(data['vector']!, _vectorMeta),
      );
    } else if (isInserting) {
      context.missing(_vectorMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {videoId, modelId};
  @override
  VideoEmbeddingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VideoEmbeddingRow(
      videoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}video_id'],
      )!,
      modelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}model_id'],
      )!,
      inputHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}input_hash'],
      )!,
      dims: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dims'],
      )!,
      vector: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}vector'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $VideoEmbeddingsTable createAlias(String alias) {
    return $VideoEmbeddingsTable(attachedDatabase, alias);
  }
}

class VideoEmbeddingRow extends DataClass
    implements Insertable<VideoEmbeddingRow> {
  final int videoId;
  final int modelId;
  final String inputHash;
  final int dims;

  /// float32 little-endian, L2-normalised.
  final Uint8List vector;
  final int createdAt;
  const VideoEmbeddingRow({
    required this.videoId,
    required this.modelId,
    required this.inputHash,
    required this.dims,
    required this.vector,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['video_id'] = Variable<int>(videoId);
    map['model_id'] = Variable<int>(modelId);
    map['input_hash'] = Variable<String>(inputHash);
    map['dims'] = Variable<int>(dims);
    map['vector'] = Variable<Uint8List>(vector);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  VideoEmbeddingsCompanion toCompanion(bool nullToAbsent) {
    return VideoEmbeddingsCompanion(
      videoId: Value(videoId),
      modelId: Value(modelId),
      inputHash: Value(inputHash),
      dims: Value(dims),
      vector: Value(vector),
      createdAt: Value(createdAt),
    );
  }

  factory VideoEmbeddingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VideoEmbeddingRow(
      videoId: serializer.fromJson<int>(json['videoId']),
      modelId: serializer.fromJson<int>(json['modelId']),
      inputHash: serializer.fromJson<String>(json['inputHash']),
      dims: serializer.fromJson<int>(json['dims']),
      vector: serializer.fromJson<Uint8List>(json['vector']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'videoId': serializer.toJson<int>(videoId),
      'modelId': serializer.toJson<int>(modelId),
      'inputHash': serializer.toJson<String>(inputHash),
      'dims': serializer.toJson<int>(dims),
      'vector': serializer.toJson<Uint8List>(vector),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  VideoEmbeddingRow copyWith({
    int? videoId,
    int? modelId,
    String? inputHash,
    int? dims,
    Uint8List? vector,
    int? createdAt,
  }) => VideoEmbeddingRow(
    videoId: videoId ?? this.videoId,
    modelId: modelId ?? this.modelId,
    inputHash: inputHash ?? this.inputHash,
    dims: dims ?? this.dims,
    vector: vector ?? this.vector,
    createdAt: createdAt ?? this.createdAt,
  );
  VideoEmbeddingRow copyWithCompanion(VideoEmbeddingsCompanion data) {
    return VideoEmbeddingRow(
      videoId: data.videoId.present ? data.videoId.value : this.videoId,
      modelId: data.modelId.present ? data.modelId.value : this.modelId,
      inputHash: data.inputHash.present ? data.inputHash.value : this.inputHash,
      dims: data.dims.present ? data.dims.value : this.dims,
      vector: data.vector.present ? data.vector.value : this.vector,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VideoEmbeddingRow(')
          ..write('videoId: $videoId, ')
          ..write('modelId: $modelId, ')
          ..write('inputHash: $inputHash, ')
          ..write('dims: $dims, ')
          ..write('vector: $vector, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    videoId,
    modelId,
    inputHash,
    dims,
    $driftBlobEquality.hash(vector),
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VideoEmbeddingRow &&
          other.videoId == this.videoId &&
          other.modelId == this.modelId &&
          other.inputHash == this.inputHash &&
          other.dims == this.dims &&
          $driftBlobEquality.equals(other.vector, this.vector) &&
          other.createdAt == this.createdAt);
}

class VideoEmbeddingsCompanion extends UpdateCompanion<VideoEmbeddingRow> {
  final Value<int> videoId;
  final Value<int> modelId;
  final Value<String> inputHash;
  final Value<int> dims;
  final Value<Uint8List> vector;
  final Value<int> createdAt;
  final Value<int> rowid;
  const VideoEmbeddingsCompanion({
    this.videoId = const Value.absent(),
    this.modelId = const Value.absent(),
    this.inputHash = const Value.absent(),
    this.dims = const Value.absent(),
    this.vector = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VideoEmbeddingsCompanion.insert({
    required int videoId,
    required int modelId,
    required String inputHash,
    required int dims,
    required Uint8List vector,
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : videoId = Value(videoId),
       modelId = Value(modelId),
       inputHash = Value(inputHash),
       dims = Value(dims),
       vector = Value(vector),
       createdAt = Value(createdAt);
  static Insertable<VideoEmbeddingRow> custom({
    Expression<int>? videoId,
    Expression<int>? modelId,
    Expression<String>? inputHash,
    Expression<int>? dims,
    Expression<Uint8List>? vector,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (videoId != null) 'video_id': videoId,
      if (modelId != null) 'model_id': modelId,
      if (inputHash != null) 'input_hash': inputHash,
      if (dims != null) 'dims': dims,
      if (vector != null) 'vector': vector,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VideoEmbeddingsCompanion copyWith({
    Value<int>? videoId,
    Value<int>? modelId,
    Value<String>? inputHash,
    Value<int>? dims,
    Value<Uint8List>? vector,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return VideoEmbeddingsCompanion(
      videoId: videoId ?? this.videoId,
      modelId: modelId ?? this.modelId,
      inputHash: inputHash ?? this.inputHash,
      dims: dims ?? this.dims,
      vector: vector ?? this.vector,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (videoId.present) {
      map['video_id'] = Variable<int>(videoId.value);
    }
    if (modelId.present) {
      map['model_id'] = Variable<int>(modelId.value);
    }
    if (inputHash.present) {
      map['input_hash'] = Variable<String>(inputHash.value);
    }
    if (dims.present) {
      map['dims'] = Variable<int>(dims.value);
    }
    if (vector.present) {
      map['vector'] = Variable<Uint8List>(vector.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VideoEmbeddingsCompanion(')
          ..write('videoId: $videoId, ')
          ..write('modelId: $modelId, ')
          ..write('inputHash: $inputHash, ')
          ..write('dims: $dims, ')
          ..write('vector: $vector, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ChannelsTable channels = $ChannelsTable(this);
  late final $VideosTable videos = $VideosTable(this);
  late final $TopicsTable topics = $TopicsTable(this);
  late final $UserVideoCorrectionsTable userVideoCorrections =
      $UserVideoCorrectionsTable(this);
  late final $UserChannelRulesTable userChannelRules = $UserChannelRulesTable(
    this,
  );
  late final $ClassificationsTable classifications = $ClassificationsTable(
    this,
  );
  late final EffectiveVideoTopics effectiveVideoTopics = EffectiveVideoTopics(
    this,
  );
  late final $TagsTable tags = $TagsTable(this);
  late final $ClassificationTagsTable classificationTags =
      $ClassificationTagsTable(this);
  late final $UserVideoTagsTable userVideoTags = $UserVideoTagsTable(this);
  late final EffectiveVideoTags effectiveVideoTags = EffectiveVideoTags(this);
  late final $ImportsTable imports = $ImportsTable(this);
  late final $VideoTitlesTable videoTitles = $VideoTitlesTable(this);
  late final $WatchEventsTable watchEvents = $WatchEventsTable(this);
  late final $EventImportSourcesTable eventImportSources =
      $EventImportSourcesTable(this);
  late final $TagAliasesTable tagAliases = $TagAliasesTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $LocalModelsTable localModels = $LocalModelsTable(this);
  late final $VideoEmbeddingsTable videoEmbeddings = $VideoEmbeddingsTable(
    this,
  );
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
  late final Index idxClassVideoCurrent = Index(
    'idx_class_video_current',
    'CREATE INDEX idx_class_video_current ON classifications (video_id, is_current)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    channels,
    videos,
    topics,
    userVideoCorrections,
    userChannelRules,
    classifications,
    effectiveVideoTopics,
    tags,
    classificationTags,
    userVideoTags,
    effectiveVideoTags,
    imports,
    videoTitles,
    watchEvents,
    eventImportSources,
    tagAliases,
    appSettings,
    localModels,
    videoEmbeddings,
    idxEventsTime,
    idxEventsVideoTime,
    idxEventsFilterTime,
    idxClassVideoCurrent,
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
        'topics',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('topics', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'videos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('user_video_corrections', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'topics',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('user_video_corrections', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'topics',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('user_video_corrections', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'channels',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('user_channel_rules', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'topics',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('user_channel_rules', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'videos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('classifications', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'topics',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('classifications', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'topics',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('classifications', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'classifications',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('classification_tags', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tags',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('classification_tags', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'videos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('user_video_tags', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tags',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('user_video_tags', kind: UpdateKind.delete)],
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
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tags',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('tag_aliases', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'videos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('video_embeddings', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'local_models',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('video_embeddings', kind: UpdateKind.delete)],
    ),
  ]);
}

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

  static MultiTypedResultKey<$UserChannelRulesTable, List<UserChannelRuleRow>>
  _userChannelRulesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.userChannelRules,
    aliasName: 'channels__id__user_channel_rules__channel_id',
  );

  $$UserChannelRulesTableProcessedTableManager get userChannelRulesRefs {
    final manager = $$UserChannelRulesTableTableManager(
      $_db,
      $_db.userChannelRules,
    ).filter((f) => f.channelId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _userChannelRulesRefsTable($_db),
    );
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

  Expression<bool> userChannelRulesRefs(
    Expression<bool> Function($$UserChannelRulesTableFilterComposer f) f,
  ) {
    final $$UserChannelRulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userChannelRules,
      getReferencedColumn: (t) => t.channelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserChannelRulesTableFilterComposer(
            $db: $db,
            $table: $db.userChannelRules,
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

  Expression<T> userChannelRulesRefs<T extends Object>(
    Expression<T> Function($$UserChannelRulesTableAnnotationComposer a) f,
  ) {
    final $$UserChannelRulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userChannelRules,
      getReferencedColumn: (t) => t.channelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserChannelRulesTableAnnotationComposer(
            $db: $db,
            $table: $db.userChannelRules,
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
          PrefetchHooks Function({bool videosRefs, bool userChannelRulesRefs})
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
          prefetchHooksCallback:
              ({videosRefs = false, userChannelRulesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (videosRefs) db.videos,
                    if (userChannelRulesRefs) db.userChannelRules,
                  ],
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
                              $$ChannelsTableReferences(
                                db,
                                table,
                                p0,
                              ).videosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'channel_id',
                          typedResults: items,
                        ),
                      if (userChannelRulesRefs)
                        await $_getPrefetchedDataByColumns<
                          ChannelRow,
                          $ChannelsTable,
                          UserChannelRuleRow,
                          $UserChannelRulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChannelsTableReferences
                              ._userChannelRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChannelsTableReferences(
                                db,
                                table,
                                p0,
                              ).userChannelRulesRefs,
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
      PrefetchHooks Function({bool videosRefs, bool userChannelRulesRefs})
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

  static MultiTypedResultKey<
    $UserVideoCorrectionsTable,
    List<UserVideoCorrectionRow>
  >
  _userVideoCorrectionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.userVideoCorrections,
        aliasName: 'videos__id__user_video_corrections__video_id',
      );

  $$UserVideoCorrectionsTableProcessedTableManager
  get userVideoCorrectionsRefs {
    final manager = $$UserVideoCorrectionsTableTableManager(
      $_db,
      $_db.userVideoCorrections,
    ).filter((f) => f.videoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _userVideoCorrectionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ClassificationsTable, List<ClassificationRow>>
  _classificationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.classifications,
    aliasName: 'videos__id__classifications__video_id',
  );

  $$ClassificationsTableProcessedTableManager get classificationsRefs {
    final manager = $$ClassificationsTableTableManager(
      $_db,
      $_db.classifications,
    ).filter((f) => f.videoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _classificationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$UserVideoTagsTable, List<UserVideoTagRow>>
  _userVideoTagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.userVideoTags,
    aliasName: 'videos__id__user_video_tags__video_id',
  );

  $$UserVideoTagsTableProcessedTableManager get userVideoTagsRefs {
    final manager = $$UserVideoTagsTableTableManager(
      $_db,
      $_db.userVideoTags,
    ).filter((f) => f.videoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_userVideoTagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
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

  static MultiTypedResultKey<$VideoEmbeddingsTable, List<VideoEmbeddingRow>>
  _videoEmbeddingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.videoEmbeddings,
    aliasName: 'videos__id__video_embeddings__video_id',
  );

  $$VideoEmbeddingsTableProcessedTableManager get videoEmbeddingsRefs {
    final manager = $$VideoEmbeddingsTableTableManager(
      $_db,
      $_db.videoEmbeddings,
    ).filter((f) => f.videoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _videoEmbeddingsRefsTable($_db),
    );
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

  Expression<bool> userVideoCorrectionsRefs(
    Expression<bool> Function($$UserVideoCorrectionsTableFilterComposer f) f,
  ) {
    final $$UserVideoCorrectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userVideoCorrections,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserVideoCorrectionsTableFilterComposer(
            $db: $db,
            $table: $db.userVideoCorrections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> classificationsRefs(
    Expression<bool> Function($$ClassificationsTableFilterComposer f) f,
  ) {
    final $$ClassificationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.classifications,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassificationsTableFilterComposer(
            $db: $db,
            $table: $db.classifications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> userVideoTagsRefs(
    Expression<bool> Function($$UserVideoTagsTableFilterComposer f) f,
  ) {
    final $$UserVideoTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userVideoTags,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserVideoTagsTableFilterComposer(
            $db: $db,
            $table: $db.userVideoTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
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

  Expression<bool> videoEmbeddingsRefs(
    Expression<bool> Function($$VideoEmbeddingsTableFilterComposer f) f,
  ) {
    final $$VideoEmbeddingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoEmbeddings,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoEmbeddingsTableFilterComposer(
            $db: $db,
            $table: $db.videoEmbeddings,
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

  Expression<T> userVideoCorrectionsRefs<T extends Object>(
    Expression<T> Function($$UserVideoCorrectionsTableAnnotationComposer a) f,
  ) {
    final $$UserVideoCorrectionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.userVideoCorrections,
          getReferencedColumn: (t) => t.videoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$UserVideoCorrectionsTableAnnotationComposer(
                $db: $db,
                $table: $db.userVideoCorrections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> classificationsRefs<T extends Object>(
    Expression<T> Function($$ClassificationsTableAnnotationComposer a) f,
  ) {
    final $$ClassificationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.classifications,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassificationsTableAnnotationComposer(
            $db: $db,
            $table: $db.classifications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> userVideoTagsRefs<T extends Object>(
    Expression<T> Function($$UserVideoTagsTableAnnotationComposer a) f,
  ) {
    final $$UserVideoTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userVideoTags,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserVideoTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.userVideoTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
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

  Expression<T> videoEmbeddingsRefs<T extends Object>(
    Expression<T> Function($$VideoEmbeddingsTableAnnotationComposer a) f,
  ) {
    final $$VideoEmbeddingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoEmbeddings,
      getReferencedColumn: (t) => t.videoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoEmbeddingsTableAnnotationComposer(
            $db: $db,
            $table: $db.videoEmbeddings,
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
            bool userVideoCorrectionsRefs,
            bool classificationsRefs,
            bool userVideoTagsRefs,
            bool videoTitlesRefs,
            bool watchEventsRefs,
            bool videoEmbeddingsRefs,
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
                userVideoCorrectionsRefs = false,
                classificationsRefs = false,
                userVideoTagsRefs = false,
                videoTitlesRefs = false,
                watchEventsRefs = false,
                videoEmbeddingsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (userVideoCorrectionsRefs) db.userVideoCorrections,
                    if (classificationsRefs) db.classifications,
                    if (userVideoTagsRefs) db.userVideoTags,
                    if (videoTitlesRefs) db.videoTitles,
                    if (watchEventsRefs) db.watchEvents,
                    if (videoEmbeddingsRefs) db.videoEmbeddings,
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
                      if (userVideoCorrectionsRefs)
                        await $_getPrefetchedDataByColumns<
                          VideoRow,
                          $VideosTable,
                          UserVideoCorrectionRow,
                          $UserVideoCorrectionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VideosTableReferences
                              ._userVideoCorrectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VideosTableReferences(
                                db,
                                table,
                                p0,
                              ).userVideoCorrectionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'video_id',
                          typedResults: items,
                        ),
                      if (classificationsRefs)
                        await $_getPrefetchedDataByColumns<
                          VideoRow,
                          $VideosTable,
                          ClassificationRow,
                          $ClassificationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VideosTableReferences
                              ._classificationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VideosTableReferences(
                                db,
                                table,
                                p0,
                              ).classificationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'video_id',
                          typedResults: items,
                        ),
                      if (userVideoTagsRefs)
                        await $_getPrefetchedDataByColumns<
                          VideoRow,
                          $VideosTable,
                          UserVideoTagRow,
                          $UserVideoTagsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VideosTableReferences
                              ._userVideoTagsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VideosTableReferences(
                                db,
                                table,
                                p0,
                              ).userVideoTagsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'video_id',
                          typedResults: items,
                        ),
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
                      if (videoEmbeddingsRefs)
                        await $_getPrefetchedDataByColumns<
                          VideoRow,
                          $VideosTable,
                          VideoEmbeddingRow,
                          $VideoEmbeddingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VideosTableReferences
                              ._videoEmbeddingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VideosTableReferences(
                                db,
                                table,
                                p0,
                              ).videoEmbeddingsRefs,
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
        bool userVideoCorrectionsRefs,
        bool classificationsRefs,
        bool userVideoTagsRefs,
        bool videoTitlesRefs,
        bool watchEventsRefs,
        bool videoEmbeddingsRefs,
      })
    >;
typedef $$TopicsTableCreateCompanionBuilder = TopicsCompanion Function({
  Value<int> id,
  required String slug,
  Value<int?> parentId,
  required String level,
  required String displayName,
  required String origin,
  required int taxonomyVersion,
  Value<bool> isSensitive,
});
typedef $$TopicsTableUpdateCompanionBuilder = TopicsCompanion Function({
  Value<int> id,
  Value<String> slug,
  Value<int?> parentId,
  Value<String> level,
  Value<String> displayName,
  Value<String> origin,
  Value<int> taxonomyVersion,
  Value<bool> isSensitive,
});

final class $$TopicsTableReferences
    extends BaseReferences<_$AppDatabase, $TopicsTable, TopicRow> {
  $$TopicsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TopicsTable _parentIdTable(_$AppDatabase db) =>
      db.topics.createAlias('topics__parent_id__topics__id');

  $$TopicsTableProcessedTableManager? get parentId {
    final $_column = $_itemColumn<int>('parent_id');
    if ($_column == null) return null;
    final manager = $$TopicsTableTableManager(
      $_db,
      $_db.topics,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_parentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$UserChannelRulesTable, List<UserChannelRuleRow>>
  _userChannelRulesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.userChannelRules,
    aliasName: 'topics__id__user_channel_rules__topic_id',
  );

  $$UserChannelRulesTableProcessedTableManager get userChannelRulesRefs {
    final manager = $$UserChannelRulesTableTableManager(
      $_db,
      $_db.userChannelRules,
    ).filter((f) => f.topicId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _userChannelRulesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TopicsTableFilterComposer
    extends Composer<_$AppDatabase, $TopicsTable> {
  $$TopicsTableFilterComposer({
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

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get taxonomyVersion => $composableBuilder(
    column: $table.taxonomyVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSensitive => $composableBuilder(
    column: $table.isSensitive,
    builder: (column) => ColumnFilters(column),
  );

  $$TopicsTableFilterComposer get parentId {
    final $$TopicsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parentId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableFilterComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> userChannelRulesRefs(
    Expression<bool> Function($$UserChannelRulesTableFilterComposer f) f,
  ) {
    final $$UserChannelRulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userChannelRules,
      getReferencedColumn: (t) => t.topicId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserChannelRulesTableFilterComposer(
            $db: $db,
            $table: $db.userChannelRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TopicsTableOrderingComposer
    extends Composer<_$AppDatabase, $TopicsTable> {
  $$TopicsTableOrderingComposer({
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

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get taxonomyVersion => $composableBuilder(
    column: $table.taxonomyVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSensitive => $composableBuilder(
    column: $table.isSensitive,
    builder: (column) => ColumnOrderings(column),
  );

  $$TopicsTableOrderingComposer get parentId {
    final $$TopicsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parentId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableOrderingComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TopicsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TopicsTable> {
  $$TopicsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);

  GeneratedColumn<int> get taxonomyVersion => $composableBuilder(
    column: $table.taxonomyVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSensitive => $composableBuilder(
    column: $table.isSensitive,
    builder: (column) => column,
  );

  $$TopicsTableAnnotationComposer get parentId {
    final $$TopicsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parentId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableAnnotationComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> userChannelRulesRefs<T extends Object>(
    Expression<T> Function($$UserChannelRulesTableAnnotationComposer a) f,
  ) {
    final $$UserChannelRulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userChannelRules,
      getReferencedColumn: (t) => t.topicId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserChannelRulesTableAnnotationComposer(
            $db: $db,
            $table: $db.userChannelRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TopicsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TopicsTable,
          TopicRow,
          $$TopicsTableFilterComposer,
          $$TopicsTableOrderingComposer,
          $$TopicsTableAnnotationComposer,
          $$TopicsTableCreateCompanionBuilder,
          $$TopicsTableUpdateCompanionBuilder,
          (TopicRow, $$TopicsTableReferences),
          TopicRow,
          PrefetchHooks Function({bool parentId, bool userChannelRulesRefs})
        > {
  $$TopicsTableTableManager(_$AppDatabase db, $TopicsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TopicsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TopicsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TopicsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<int?> parentId = const Value.absent(),
                Value<String> level = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> origin = const Value.absent(),
                Value<int> taxonomyVersion = const Value.absent(),
                Value<bool> isSensitive = const Value.absent(),
              }) => TopicsCompanion(
                id: id,
                slug: slug,
                parentId: parentId,
                level: level,
                displayName: displayName,
                origin: origin,
                taxonomyVersion: taxonomyVersion,
                isSensitive: isSensitive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String slug,
                Value<int?> parentId = const Value.absent(),
                required String level,
                required String displayName,
                required String origin,
                required int taxonomyVersion,
                Value<bool> isSensitive = const Value.absent(),
              }) => TopicsCompanion.insert(
                id: id,
                slug: slug,
                parentId: parentId,
                level: level,
                displayName: displayName,
                origin: origin,
                taxonomyVersion: taxonomyVersion,
                isSensitive: isSensitive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TopicsTable, TopicRow>(table),
                  $$TopicsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({parentId = false, userChannelRulesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (userChannelRulesRefs) db.userChannelRules,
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
                        if (parentId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.parentId,
                            referencedTable: $$TopicsTableReferences
                                ._parentIdTable(db),
                            referencedColumn: $$TopicsTableReferences
                                ._parentIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (userChannelRulesRefs)
                        await $_getPrefetchedDataByColumns<
                          TopicRow,
                          $TopicsTable,
                          UserChannelRuleRow,
                          $UserChannelRulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$TopicsTableReferences
                              ._userChannelRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TopicsTableReferences(
                                db,
                                table,
                                p0,
                              ).userChannelRulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'topic_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TopicsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TopicsTable,
      TopicRow,
      $$TopicsTableFilterComposer,
      $$TopicsTableOrderingComposer,
      $$TopicsTableAnnotationComposer,
      $$TopicsTableCreateCompanionBuilder,
      $$TopicsTableUpdateCompanionBuilder,
      (TopicRow, $$TopicsTableReferences),
      TopicRow,
      PrefetchHooks Function({bool parentId, bool userChannelRulesRefs})
    >;
typedef $$UserVideoCorrectionsTableCreateCompanionBuilder =
    UserVideoCorrectionsCompanion Function({
      Value<int> videoId,
      Value<int?> topicId,
      Value<int?> subtopicId,
      Value<bool> markUnclassified,
      required int createdAt,
      required int updatedAt,
    });
typedef $$UserVideoCorrectionsTableUpdateCompanionBuilder =
    UserVideoCorrectionsCompanion Function({
      Value<int> videoId,
      Value<int?> topicId,
      Value<int?> subtopicId,
      Value<bool> markUnclassified,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

final class $$UserVideoCorrectionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $UserVideoCorrectionsTable,
          UserVideoCorrectionRow
        > {
  $$UserVideoCorrectionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VideosTable _videoIdTable(_$AppDatabase db) =>
      db.videos.createAlias('user_video_corrections__video_id__videos__id');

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

  static $TopicsTable _topicIdTable(_$AppDatabase db) =>
      db.topics.createAlias('user_video_corrections__topic_id__topics__id');

  $$TopicsTableProcessedTableManager? get topicId {
    final $_column = $_itemColumn<int>('topic_id');
    if ($_column == null) return null;
    final manager = $$TopicsTableTableManager(
      $_db,
      $_db.topics,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_topicIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TopicsTable _subtopicIdTable(_$AppDatabase db) =>
      db.topics.createAlias('user_video_corrections__subtopic_id__topics__id');

  $$TopicsTableProcessedTableManager? get subtopicId {
    final $_column = $_itemColumn<int>('subtopic_id');
    if ($_column == null) return null;
    final manager = $$TopicsTableTableManager(
      $_db,
      $_db.topics,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_subtopicIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$UserVideoCorrectionsTableFilterComposer
    extends Composer<_$AppDatabase, $UserVideoCorrectionsTable> {
  $$UserVideoCorrectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get markUnclassified => $composableBuilder(
    column: $table.markUnclassified,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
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

  $$TopicsTableFilterComposer get topicId {
    final $$TopicsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableFilterComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TopicsTableFilterComposer get subtopicId {
    final $$TopicsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subtopicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableFilterComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserVideoCorrectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserVideoCorrectionsTable> {
  $$UserVideoCorrectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get markUnclassified => $composableBuilder(
    column: $table.markUnclassified,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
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

  $$TopicsTableOrderingComposer get topicId {
    final $$TopicsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableOrderingComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TopicsTableOrderingComposer get subtopicId {
    final $$TopicsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subtopicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableOrderingComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserVideoCorrectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserVideoCorrectionsTable> {
  $$UserVideoCorrectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get markUnclassified => $composableBuilder(
    column: $table.markUnclassified,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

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

  $$TopicsTableAnnotationComposer get topicId {
    final $$TopicsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableAnnotationComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TopicsTableAnnotationComposer get subtopicId {
    final $$TopicsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subtopicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableAnnotationComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserVideoCorrectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserVideoCorrectionsTable,
          UserVideoCorrectionRow,
          $$UserVideoCorrectionsTableFilterComposer,
          $$UserVideoCorrectionsTableOrderingComposer,
          $$UserVideoCorrectionsTableAnnotationComposer,
          $$UserVideoCorrectionsTableCreateCompanionBuilder,
          $$UserVideoCorrectionsTableUpdateCompanionBuilder,
          (UserVideoCorrectionRow, $$UserVideoCorrectionsTableReferences),
          UserVideoCorrectionRow,
          PrefetchHooks Function({bool videoId, bool topicId, bool subtopicId})
        > {
  $$UserVideoCorrectionsTableTableManager(
    _$AppDatabase db,
    $UserVideoCorrectionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserVideoCorrectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserVideoCorrectionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$UserVideoCorrectionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> videoId = const Value.absent(),
                Value<int?> topicId = const Value.absent(),
                Value<int?> subtopicId = const Value.absent(),
                Value<bool> markUnclassified = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => UserVideoCorrectionsCompanion(
                videoId: videoId,
                topicId: topicId,
                subtopicId: subtopicId,
                markUnclassified: markUnclassified,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> videoId = const Value.absent(),
                Value<int?> topicId = const Value.absent(),
                Value<int?> subtopicId = const Value.absent(),
                Value<bool> markUnclassified = const Value.absent(),
                required int createdAt,
                required int updatedAt,
              }) => UserVideoCorrectionsCompanion.insert(
                videoId: videoId,
                topicId: topicId,
                subtopicId: subtopicId,
                markUnclassified: markUnclassified,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $UserVideoCorrectionsTable,
                    UserVideoCorrectionRow
                  >(table),
                  $$UserVideoCorrectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({videoId = false, topicId = false, subtopicId = false}) {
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
                            referencedTable:
                                $$UserVideoCorrectionsTableReferences
                                    ._videoIdTable(db),
                            referencedColumn:
                                $$UserVideoCorrectionsTableReferences
                                    ._videoIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (topicId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.topicId,
                            referencedTable:
                                $$UserVideoCorrectionsTableReferences
                                    ._topicIdTable(db),
                            referencedColumn:
                                $$UserVideoCorrectionsTableReferences
                                    ._topicIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (subtopicId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.subtopicId,
                            referencedTable:
                                $$UserVideoCorrectionsTableReferences
                                    ._subtopicIdTable(db),
                            referencedColumn:
                                $$UserVideoCorrectionsTableReferences
                                    ._subtopicIdTable(db)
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

typedef $$UserVideoCorrectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserVideoCorrectionsTable,
      UserVideoCorrectionRow,
      $$UserVideoCorrectionsTableFilterComposer,
      $$UserVideoCorrectionsTableOrderingComposer,
      $$UserVideoCorrectionsTableAnnotationComposer,
      $$UserVideoCorrectionsTableCreateCompanionBuilder,
      $$UserVideoCorrectionsTableUpdateCompanionBuilder,
      (UserVideoCorrectionRow, $$UserVideoCorrectionsTableReferences),
      UserVideoCorrectionRow,
      PrefetchHooks Function({bool videoId, bool topicId, bool subtopicId})
    >;
typedef $$UserChannelRulesTableCreateCompanionBuilder =
    UserChannelRulesCompanion Function({
      Value<int> channelId,
      required int topicId,
      required int createdAt,
    });
typedef $$UserChannelRulesTableUpdateCompanionBuilder =
    UserChannelRulesCompanion Function({
      Value<int> channelId,
      Value<int> topicId,
      Value<int> createdAt,
    });

final class $$UserChannelRulesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $UserChannelRulesTable,
          UserChannelRuleRow
        > {
  $$UserChannelRulesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ChannelsTable _channelIdTable(_$AppDatabase db) =>
      db.channels.createAlias('user_channel_rules__channel_id__channels__id');

  $$ChannelsTableProcessedTableManager get channelId {
    final $_column = $_itemColumn<int>('channel_id')!;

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

  static $TopicsTable _topicIdTable(_$AppDatabase db) =>
      db.topics.createAlias('user_channel_rules__topic_id__topics__id');

  $$TopicsTableProcessedTableManager get topicId {
    final $_column = $_itemColumn<int>('topic_id')!;

    final manager = $$TopicsTableTableManager(
      $_db,
      $_db.topics,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_topicIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$UserChannelRulesTableFilterComposer
    extends Composer<_$AppDatabase, $UserChannelRulesTable> {
  $$UserChannelRulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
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

  $$TopicsTableFilterComposer get topicId {
    final $$TopicsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableFilterComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserChannelRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserChannelRulesTable> {
  $$UserChannelRulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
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

  $$TopicsTableOrderingComposer get topicId {
    final $$TopicsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableOrderingComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserChannelRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserChannelRulesTable> {
  $$UserChannelRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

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

  $$TopicsTableAnnotationComposer get topicId {
    final $$TopicsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableAnnotationComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserChannelRulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserChannelRulesTable,
          UserChannelRuleRow,
          $$UserChannelRulesTableFilterComposer,
          $$UserChannelRulesTableOrderingComposer,
          $$UserChannelRulesTableAnnotationComposer,
          $$UserChannelRulesTableCreateCompanionBuilder,
          $$UserChannelRulesTableUpdateCompanionBuilder,
          (UserChannelRuleRow, $$UserChannelRulesTableReferences),
          UserChannelRuleRow,
          PrefetchHooks Function({bool channelId, bool topicId})
        > {
  $$UserChannelRulesTableTableManager(
    _$AppDatabase db,
    $UserChannelRulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserChannelRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserChannelRulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserChannelRulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> channelId = const Value.absent(),
                Value<int> topicId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
              }) => UserChannelRulesCompanion(
                channelId: channelId,
                topicId: topicId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> channelId = const Value.absent(),
                required int topicId,
                required int createdAt,
              }) => UserChannelRulesCompanion.insert(
                channelId: channelId,
                topicId: topicId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserChannelRulesTable, UserChannelRuleRow>(
                    table,
                  ),
                  $$UserChannelRulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({channelId = false, topicId = false}) {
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
                    if (channelId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.channelId,
                        referencedTable: $$UserChannelRulesTableReferences
                            ._channelIdTable(db),
                        referencedColumn: $$UserChannelRulesTableReferences
                            ._channelIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (topicId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.topicId,
                        referencedTable: $$UserChannelRulesTableReferences
                            ._topicIdTable(db),
                        referencedColumn: $$UserChannelRulesTableReferences
                            ._topicIdTable(db)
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

typedef $$UserChannelRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserChannelRulesTable,
      UserChannelRuleRow,
      $$UserChannelRulesTableFilterComposer,
      $$UserChannelRulesTableOrderingComposer,
      $$UserChannelRulesTableAnnotationComposer,
      $$UserChannelRulesTableCreateCompanionBuilder,
      $$UserChannelRulesTableUpdateCompanionBuilder,
      (UserChannelRuleRow, $$UserChannelRulesTableReferences),
      UserChannelRuleRow,
      PrefetchHooks Function({bool channelId, bool topicId})
    >;
typedef $$ClassificationsTableCreateCompanionBuilder =
    ClassificationsCompanion Function({
      Value<int> id,
      required int videoId,
      required String method,
      Value<int?> localModelId,
      required int taxonomyVersion,
      required int schemaVersion,
      required int promptVersion,
      required String inputHash,
      Value<int?> topicId,
      Value<int?> subtopicId,
      required String confidence,
      Value<double?> score,
      required bool insufficientEvidence,
      Value<String?> rationale,
      Value<String?> summary,
      required int createdAt,
      required bool isCurrent,
    });
typedef $$ClassificationsTableUpdateCompanionBuilder =
    ClassificationsCompanion Function({
      Value<int> id,
      Value<int> videoId,
      Value<String> method,
      Value<int?> localModelId,
      Value<int> taxonomyVersion,
      Value<int> schemaVersion,
      Value<int> promptVersion,
      Value<String> inputHash,
      Value<int?> topicId,
      Value<int?> subtopicId,
      Value<String> confidence,
      Value<double?> score,
      Value<bool> insufficientEvidence,
      Value<String?> rationale,
      Value<String?> summary,
      Value<int> createdAt,
      Value<bool> isCurrent,
    });

final class $$ClassificationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ClassificationsTable,
          ClassificationRow
        > {
  $$ClassificationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VideosTable _videoIdTable(_$AppDatabase db) =>
      db.videos.createAlias('classifications__video_id__videos__id');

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

  static $TopicsTable _topicIdTable(_$AppDatabase db) =>
      db.topics.createAlias('classifications__topic_id__topics__id');

  $$TopicsTableProcessedTableManager? get topicId {
    final $_column = $_itemColumn<int>('topic_id');
    if ($_column == null) return null;
    final manager = $$TopicsTableTableManager(
      $_db,
      $_db.topics,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_topicIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TopicsTable _subtopicIdTable(_$AppDatabase db) =>
      db.topics.createAlias('classifications__subtopic_id__topics__id');

  $$TopicsTableProcessedTableManager? get subtopicId {
    final $_column = $_itemColumn<int>('subtopic_id');
    if ($_column == null) return null;
    final manager = $$TopicsTableTableManager(
      $_db,
      $_db.topics,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_subtopicIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ClassificationTagsTable,
    List<ClassificationTagRow>
  >
  _classificationTagsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.classificationTags,
        aliasName:
            'classifications__id__classification_tags__classification_id',
      );

  $$ClassificationTagsTableProcessedTableManager get classificationTagsRefs {
    final manager = $$ClassificationTagsTableTableManager(
      $_db,
      $_db.classificationTags,
    ).filter((f) => f.classificationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _classificationTagsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ClassificationsTableFilterComposer
    extends Composer<_$AppDatabase, $ClassificationsTable> {
  $$ClassificationsTableFilterComposer({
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

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get localModelId => $composableBuilder(
    column: $table.localModelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get taxonomyVersion => $composableBuilder(
    column: $table.taxonomyVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get promptVersion => $composableBuilder(
    column: $table.promptVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inputHash => $composableBuilder(
    column: $table.inputHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get insufficientEvidence => $composableBuilder(
    column: $table.insufficientEvidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rationale => $composableBuilder(
    column: $table.rationale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCurrent => $composableBuilder(
    column: $table.isCurrent,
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

  $$TopicsTableFilterComposer get topicId {
    final $$TopicsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableFilterComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TopicsTableFilterComposer get subtopicId {
    final $$TopicsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subtopicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableFilterComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> classificationTagsRefs(
    Expression<bool> Function($$ClassificationTagsTableFilterComposer f) f,
  ) {
    final $$ClassificationTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.classificationTags,
      getReferencedColumn: (t) => t.classificationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassificationTagsTableFilterComposer(
            $db: $db,
            $table: $db.classificationTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClassificationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClassificationsTable> {
  $$ClassificationsTableOrderingComposer({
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

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get localModelId => $composableBuilder(
    column: $table.localModelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get taxonomyVersion => $composableBuilder(
    column: $table.taxonomyVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get promptVersion => $composableBuilder(
    column: $table.promptVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inputHash => $composableBuilder(
    column: $table.inputHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get insufficientEvidence => $composableBuilder(
    column: $table.insufficientEvidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rationale => $composableBuilder(
    column: $table.rationale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCurrent => $composableBuilder(
    column: $table.isCurrent,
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

  $$TopicsTableOrderingComposer get topicId {
    final $$TopicsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableOrderingComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TopicsTableOrderingComposer get subtopicId {
    final $$TopicsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subtopicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableOrderingComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClassificationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClassificationsTable> {
  $$ClassificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<int> get localModelId => $composableBuilder(
    column: $table.localModelId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get taxonomyVersion => $composableBuilder(
    column: $table.taxonomyVersion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get promptVersion => $composableBuilder(
    column: $table.promptVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get inputHash =>
      $composableBuilder(column: $table.inputHash, builder: (column) => column);

  GeneratedColumn<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<double> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<bool> get insufficientEvidence => $composableBuilder(
    column: $table.insufficientEvidence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rationale =>
      $composableBuilder(column: $table.rationale, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get isCurrent =>
      $composableBuilder(column: $table.isCurrent, builder: (column) => column);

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

  $$TopicsTableAnnotationComposer get topicId {
    final $$TopicsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableAnnotationComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TopicsTableAnnotationComposer get subtopicId {
    final $$TopicsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subtopicId,
      referencedTable: $db.topics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TopicsTableAnnotationComposer(
            $db: $db,
            $table: $db.topics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> classificationTagsRefs<T extends Object>(
    Expression<T> Function($$ClassificationTagsTableAnnotationComposer a) f,
  ) {
    final $$ClassificationTagsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.classificationTags,
          getReferencedColumn: (t) => t.classificationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ClassificationTagsTableAnnotationComposer(
                $db: $db,
                $table: $db.classificationTags,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ClassificationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClassificationsTable,
          ClassificationRow,
          $$ClassificationsTableFilterComposer,
          $$ClassificationsTableOrderingComposer,
          $$ClassificationsTableAnnotationComposer,
          $$ClassificationsTableCreateCompanionBuilder,
          $$ClassificationsTableUpdateCompanionBuilder,
          (ClassificationRow, $$ClassificationsTableReferences),
          ClassificationRow,
          PrefetchHooks Function({
            bool videoId,
            bool topicId,
            bool subtopicId,
            bool classificationTagsRefs,
          })
        > {
  $$ClassificationsTableTableManager(
    _$AppDatabase db,
    $ClassificationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClassificationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClassificationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClassificationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> videoId = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<int?> localModelId = const Value.absent(),
                Value<int> taxonomyVersion = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<int> promptVersion = const Value.absent(),
                Value<String> inputHash = const Value.absent(),
                Value<int?> topicId = const Value.absent(),
                Value<int?> subtopicId = const Value.absent(),
                Value<String> confidence = const Value.absent(),
                Value<double?> score = const Value.absent(),
                Value<bool> insufficientEvidence = const Value.absent(),
                Value<String?> rationale = const Value.absent(),
                Value<String?> summary = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<bool> isCurrent = const Value.absent(),
              }) => ClassificationsCompanion(
                id: id,
                videoId: videoId,
                method: method,
                localModelId: localModelId,
                taxonomyVersion: taxonomyVersion,
                schemaVersion: schemaVersion,
                promptVersion: promptVersion,
                inputHash: inputHash,
                topicId: topicId,
                subtopicId: subtopicId,
                confidence: confidence,
                score: score,
                insufficientEvidence: insufficientEvidence,
                rationale: rationale,
                summary: summary,
                createdAt: createdAt,
                isCurrent: isCurrent,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int videoId,
                required String method,
                Value<int?> localModelId = const Value.absent(),
                required int taxonomyVersion,
                required int schemaVersion,
                required int promptVersion,
                required String inputHash,
                Value<int?> topicId = const Value.absent(),
                Value<int?> subtopicId = const Value.absent(),
                required String confidence,
                Value<double?> score = const Value.absent(),
                required bool insufficientEvidence,
                Value<String?> rationale = const Value.absent(),
                Value<String?> summary = const Value.absent(),
                required int createdAt,
                required bool isCurrent,
              }) => ClassificationsCompanion.insert(
                id: id,
                videoId: videoId,
                method: method,
                localModelId: localModelId,
                taxonomyVersion: taxonomyVersion,
                schemaVersion: schemaVersion,
                promptVersion: promptVersion,
                inputHash: inputHash,
                topicId: topicId,
                subtopicId: subtopicId,
                confidence: confidence,
                score: score,
                insufficientEvidence: insufficientEvidence,
                rationale: rationale,
                summary: summary,
                createdAt: createdAt,
                isCurrent: isCurrent,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ClassificationsTable, ClassificationRow>(table),
                  $$ClassificationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                videoId = false,
                topicId = false,
                subtopicId = false,
                classificationTagsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (classificationTagsRefs) db.classificationTags,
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
                            referencedTable: $$ClassificationsTableReferences
                                ._videoIdTable(db),
                            referencedColumn: $$ClassificationsTableReferences
                                ._videoIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (topicId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.topicId,
                            referencedTable: $$ClassificationsTableReferences
                                ._topicIdTable(db),
                            referencedColumn: $$ClassificationsTableReferences
                                ._topicIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (subtopicId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.subtopicId,
                            referencedTable: $$ClassificationsTableReferences
                                ._subtopicIdTable(db),
                            referencedColumn: $$ClassificationsTableReferences
                                ._subtopicIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (classificationTagsRefs)
                        await $_getPrefetchedDataByColumns<
                          ClassificationRow,
                          $ClassificationsTable,
                          ClassificationTagRow,
                          $ClassificationTagsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ClassificationsTableReferences
                              ._classificationTagsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClassificationsTableReferences(
                                db,
                                table,
                                p0,
                              ).classificationTagsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'classification_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ClassificationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClassificationsTable,
      ClassificationRow,
      $$ClassificationsTableFilterComposer,
      $$ClassificationsTableOrderingComposer,
      $$ClassificationsTableAnnotationComposer,
      $$ClassificationsTableCreateCompanionBuilder,
      $$ClassificationsTableUpdateCompanionBuilder,
      (ClassificationRow, $$ClassificationsTableReferences),
      ClassificationRow,
      PrefetchHooks Function({
        bool videoId,
        bool topicId,
        bool subtopicId,
        bool classificationTagsRefs,
      })
    >;
typedef $$TagsTableCreateCompanionBuilder = TagsCompanion Function({
  Value<int> id,
  required String normalized,
  required String display,
  required String origin,
});
typedef $$TagsTableUpdateCompanionBuilder = TagsCompanion Function({
  Value<int> id,
  Value<String> normalized,
  Value<String> display,
  Value<String> origin,
});

final class $$TagsTableReferences
    extends BaseReferences<_$AppDatabase, $TagsTable, TagRow> {
  $$TagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $ClassificationTagsTable,
    List<ClassificationTagRow>
  >
  _classificationTagsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.classificationTags,
        aliasName: 'tags__id__classification_tags__tag_id',
      );

  $$ClassificationTagsTableProcessedTableManager get classificationTagsRefs {
    final manager = $$ClassificationTagsTableTableManager(
      $_db,
      $_db.classificationTags,
    ).filter((f) => f.tagId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _classificationTagsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$UserVideoTagsTable, List<UserVideoTagRow>>
  _userVideoTagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.userVideoTags,
    aliasName: 'tags__id__user_video_tags__tag_id',
  );

  $$UserVideoTagsTableProcessedTableManager get userVideoTagsRefs {
    final manager = $$UserVideoTagsTableTableManager(
      $_db,
      $_db.userVideoTags,
    ).filter((f) => f.tagId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_userVideoTagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TagAliasesTable, List<TagAliasRow>>
  _tagAliasesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.tagAliases,
    aliasName: 'tags__id__tag_aliases__tag_id',
  );

  $$TagAliasesTableProcessedTableManager get tagAliasesRefs {
    final manager = $$TagAliasesTableTableManager(
      $_db,
      $_db.tagAliases,
    ).filter((f) => f.tagId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_tagAliasesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TagsTableFilterComposer extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableFilterComposer({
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

  ColumnFilters<String> get normalized => $composableBuilder(
    column: $table.normalized,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get display => $composableBuilder(
    column: $table.display,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> classificationTagsRefs(
    Expression<bool> Function($$ClassificationTagsTableFilterComposer f) f,
  ) {
    final $$ClassificationTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.classificationTags,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassificationTagsTableFilterComposer(
            $db: $db,
            $table: $db.classificationTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> userVideoTagsRefs(
    Expression<bool> Function($$UserVideoTagsTableFilterComposer f) f,
  ) {
    final $$UserVideoTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userVideoTags,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserVideoTagsTableFilterComposer(
            $db: $db,
            $table: $db.userVideoTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tagAliasesRefs(
    Expression<bool> Function($$TagAliasesTableFilterComposer f) f,
  ) {
    final $$TagAliasesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tagAliases,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagAliasesTableFilterComposer(
            $db: $db,
            $table: $db.tagAliases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TagsTableOrderingComposer extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableOrderingComposer({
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

  ColumnOrderings<String> get normalized => $composableBuilder(
    column: $table.normalized,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get display => $composableBuilder(
    column: $table.display,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get normalized => $composableBuilder(
    column: $table.normalized,
    builder: (column) => column,
  );

  GeneratedColumn<String> get display =>
      $composableBuilder(column: $table.display, builder: (column) => column);

  GeneratedColumn<String> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);

  Expression<T> classificationTagsRefs<T extends Object>(
    Expression<T> Function($$ClassificationTagsTableAnnotationComposer a) f,
  ) {
    final $$ClassificationTagsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.classificationTags,
          getReferencedColumn: (t) => t.tagId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ClassificationTagsTableAnnotationComposer(
                $db: $db,
                $table: $db.classificationTags,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> userVideoTagsRefs<T extends Object>(
    Expression<T> Function($$UserVideoTagsTableAnnotationComposer a) f,
  ) {
    final $$UserVideoTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userVideoTags,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserVideoTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.userVideoTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> tagAliasesRefs<T extends Object>(
    Expression<T> Function($$TagAliasesTableAnnotationComposer a) f,
  ) {
    final $$TagAliasesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tagAliases,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagAliasesTableAnnotationComposer(
            $db: $db,
            $table: $db.tagAliases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TagsTable,
          TagRow,
          $$TagsTableFilterComposer,
          $$TagsTableOrderingComposer,
          $$TagsTableAnnotationComposer,
          $$TagsTableCreateCompanionBuilder,
          $$TagsTableUpdateCompanionBuilder,
          (TagRow, $$TagsTableReferences),
          TagRow,
          PrefetchHooks Function({
            bool classificationTagsRefs,
            bool userVideoTagsRefs,
            bool tagAliasesRefs,
          })
        > {
  $$TagsTableTableManager(_$AppDatabase db, $TagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> normalized = const Value.absent(),
                Value<String> display = const Value.absent(),
                Value<String> origin = const Value.absent(),
              }) => TagsCompanion(
                id: id,
                normalized: normalized,
                display: display,
                origin: origin,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String normalized,
                required String display,
                required String origin,
              }) => TagsCompanion.insert(
                id: id,
                normalized: normalized,
                display: display,
                origin: origin,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TagsTable, TagRow>(table),
                  $$TagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                classificationTagsRefs = false,
                userVideoTagsRefs = false,
                tagAliasesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (classificationTagsRefs) db.classificationTags,
                    if (userVideoTagsRefs) db.userVideoTags,
                    if (tagAliasesRefs) db.tagAliases,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (classificationTagsRefs)
                        await $_getPrefetchedDataByColumns<
                          TagRow,
                          $TagsTable,
                          ClassificationTagRow,
                          $ClassificationTagsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TagsTableReferences
                              ._classificationTagsRefsTable(db),
                          managerFromTypedResult: (p0) => $$TagsTableReferences(
                            db,
                            table,
                            p0,
                          ).classificationTagsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tag_id',
                          typedResults: items,
                        ),
                      if (userVideoTagsRefs)
                        await $_getPrefetchedDataByColumns<
                          TagRow,
                          $TagsTable,
                          UserVideoTagRow,
                          $UserVideoTagsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TagsTableReferences
                              ._userVideoTagsRefsTable(db),
                          managerFromTypedResult: (p0) => $$TagsTableReferences(
                            db,
                            table,
                            p0,
                          ).userVideoTagsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tag_id',
                          typedResults: items,
                        ),
                      if (tagAliasesRefs)
                        await $_getPrefetchedDataByColumns<
                          TagRow,
                          $TagsTable,
                          TagAliasRow,
                          $TagAliasesTable
                        >(
                          currentTable: table,
                          referencedTable: $$TagsTableReferences
                              ._tagAliasesRefsTable(db),
                          managerFromTypedResult: (p0) => $$TagsTableReferences(
                            db,
                            table,
                            p0,
                          ).tagAliasesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tag_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TagsTable,
      TagRow,
      $$TagsTableFilterComposer,
      $$TagsTableOrderingComposer,
      $$TagsTableAnnotationComposer,
      $$TagsTableCreateCompanionBuilder,
      $$TagsTableUpdateCompanionBuilder,
      (TagRow, $$TagsTableReferences),
      TagRow,
      PrefetchHooks Function({
        bool classificationTagsRefs,
        bool userVideoTagsRefs,
        bool tagAliasesRefs,
      })
    >;
typedef $$ClassificationTagsTableCreateCompanionBuilder =
    ClassificationTagsCompanion Function({
      required int classificationId,
      required int tagId,
      Value<double?> score,
      Value<int> rowid,
    });
typedef $$ClassificationTagsTableUpdateCompanionBuilder =
    ClassificationTagsCompanion Function({
      Value<int> classificationId,
      Value<int> tagId,
      Value<double?> score,
      Value<int> rowid,
    });

final class $$ClassificationTagsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ClassificationTagsTable,
          ClassificationTagRow
        > {
  $$ClassificationTagsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ClassificationsTable _classificationIdTable(_$AppDatabase db) =>
      db.classifications.createAlias(
        'classification_tags__classification_id__classifications__id',
      );

  $$ClassificationsTableProcessedTableManager get classificationId {
    final $_column = $_itemColumn<int>('classification_id')!;

    final manager = $$ClassificationsTableTableManager(
      $_db,
      $_db.classifications,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_classificationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TagsTable _tagIdTable(_$AppDatabase db) =>
      db.tags.createAlias('classification_tags__tag_id__tags__id');

  $$TagsTableProcessedTableManager get tagId {
    final $_column = $_itemColumn<int>('tag_id')!;

    final manager = $$TagsTableTableManager(
      $_db,
      $_db.tags,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ClassificationTagsTableFilterComposer
    extends Composer<_$AppDatabase, $ClassificationTagsTable> {
  $$ClassificationTagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<double> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  $$ClassificationsTableFilterComposer get classificationId {
    final $$ClassificationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classificationId,
      referencedTable: $db.classifications,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassificationsTableFilterComposer(
            $db: $db,
            $table: $db.classifications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagsTableFilterComposer get tagId {
    final $$TagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableFilterComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClassificationTagsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClassificationTagsTable> {
  $$ClassificationTagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<double> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClassificationsTableOrderingComposer get classificationId {
    final $$ClassificationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classificationId,
      referencedTable: $db.classifications,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassificationsTableOrderingComposer(
            $db: $db,
            $table: $db.classifications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagsTableOrderingComposer get tagId {
    final $$TagsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableOrderingComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClassificationTagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClassificationTagsTable> {
  $$ClassificationTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<double> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  $$ClassificationsTableAnnotationComposer get classificationId {
    final $$ClassificationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.classificationId,
      referencedTable: $db.classifications,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClassificationsTableAnnotationComposer(
            $db: $db,
            $table: $db.classifications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagsTableAnnotationComposer get tagId {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableAnnotationComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ClassificationTagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClassificationTagsTable,
          ClassificationTagRow,
          $$ClassificationTagsTableFilterComposer,
          $$ClassificationTagsTableOrderingComposer,
          $$ClassificationTagsTableAnnotationComposer,
          $$ClassificationTagsTableCreateCompanionBuilder,
          $$ClassificationTagsTableUpdateCompanionBuilder,
          (ClassificationTagRow, $$ClassificationTagsTableReferences),
          ClassificationTagRow,
          PrefetchHooks Function({bool classificationId, bool tagId})
        > {
  $$ClassificationTagsTableTableManager(
    _$AppDatabase db,
    $ClassificationTagsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClassificationTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClassificationTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClassificationTagsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> classificationId = const Value.absent(),
                Value<int> tagId = const Value.absent(),
                Value<double?> score = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClassificationTagsCompanion(
                classificationId: classificationId,
                tagId: tagId,
                score: score,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int classificationId,
                required int tagId,
                Value<double?> score = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClassificationTagsCompanion.insert(
                classificationId: classificationId,
                tagId: tagId,
                score: score,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ClassificationTagsTable, ClassificationTagRow>(
                    table,
                  ),
                  $$ClassificationTagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({classificationId = false, tagId = false}) {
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
                    if (classificationId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.classificationId,
                        referencedTable: $$ClassificationTagsTableReferences
                            ._classificationIdTable(db),
                        referencedColumn: $$ClassificationTagsTableReferences
                            ._classificationIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (tagId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.tagId,
                        referencedTable: $$ClassificationTagsTableReferences
                            ._tagIdTable(db),
                        referencedColumn: $$ClassificationTagsTableReferences
                            ._tagIdTable(db)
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

typedef $$ClassificationTagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClassificationTagsTable,
      ClassificationTagRow,
      $$ClassificationTagsTableFilterComposer,
      $$ClassificationTagsTableOrderingComposer,
      $$ClassificationTagsTableAnnotationComposer,
      $$ClassificationTagsTableCreateCompanionBuilder,
      $$ClassificationTagsTableUpdateCompanionBuilder,
      (ClassificationTagRow, $$ClassificationTagsTableReferences),
      ClassificationTagRow,
      PrefetchHooks Function({bool classificationId, bool tagId})
    >;
typedef $$UserVideoTagsTableCreateCompanionBuilder =
    UserVideoTagsCompanion Function({
      required int videoId,
      required int tagId,
      required String action,
      Value<int> rowid,
    });
typedef $$UserVideoTagsTableUpdateCompanionBuilder =
    UserVideoTagsCompanion Function({
      Value<int> videoId,
      Value<int> tagId,
      Value<String> action,
      Value<int> rowid,
    });

final class $$UserVideoTagsTableReferences
    extends
        BaseReferences<_$AppDatabase, $UserVideoTagsTable, UserVideoTagRow> {
  $$UserVideoTagsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VideosTable _videoIdTable(_$AppDatabase db) =>
      db.videos.createAlias('user_video_tags__video_id__videos__id');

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

  static $TagsTable _tagIdTable(_$AppDatabase db) =>
      db.tags.createAlias('user_video_tags__tag_id__tags__id');

  $$TagsTableProcessedTableManager get tagId {
    final $_column = $_itemColumn<int>('tag_id')!;

    final manager = $$TagsTableTableManager(
      $_db,
      $_db.tags,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$UserVideoTagsTableFilterComposer
    extends Composer<_$AppDatabase, $UserVideoTagsTable> {
  $$UserVideoTagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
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

  $$TagsTableFilterComposer get tagId {
    final $$TagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableFilterComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserVideoTagsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserVideoTagsTable> {
  $$UserVideoTagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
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

  $$TagsTableOrderingComposer get tagId {
    final $$TagsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableOrderingComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserVideoTagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserVideoTagsTable> {
  $$UserVideoTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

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

  $$TagsTableAnnotationComposer get tagId {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableAnnotationComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserVideoTagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserVideoTagsTable,
          UserVideoTagRow,
          $$UserVideoTagsTableFilterComposer,
          $$UserVideoTagsTableOrderingComposer,
          $$UserVideoTagsTableAnnotationComposer,
          $$UserVideoTagsTableCreateCompanionBuilder,
          $$UserVideoTagsTableUpdateCompanionBuilder,
          (UserVideoTagRow, $$UserVideoTagsTableReferences),
          UserVideoTagRow,
          PrefetchHooks Function({bool videoId, bool tagId})
        > {
  $$UserVideoTagsTableTableManager(_$AppDatabase db, $UserVideoTagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserVideoTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserVideoTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserVideoTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> videoId = const Value.absent(),
                Value<int> tagId = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserVideoTagsCompanion(
                videoId: videoId,
                tagId: tagId,
                action: action,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int videoId,
                required int tagId,
                required String action,
                Value<int> rowid = const Value.absent(),
              }) => UserVideoTagsCompanion.insert(
                videoId: videoId,
                tagId: tagId,
                action: action,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserVideoTagsTable, UserVideoTagRow>(table),
                  $$UserVideoTagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({videoId = false, tagId = false}) {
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
                        referencedTable: $$UserVideoTagsTableReferences
                            ._videoIdTable(db),
                        referencedColumn: $$UserVideoTagsTableReferences
                            ._videoIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (tagId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.tagId,
                        referencedTable: $$UserVideoTagsTableReferences
                            ._tagIdTable(db),
                        referencedColumn: $$UserVideoTagsTableReferences
                            ._tagIdTable(db)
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

typedef $$UserVideoTagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserVideoTagsTable,
      UserVideoTagRow,
      $$UserVideoTagsTableFilterComposer,
      $$UserVideoTagsTableOrderingComposer,
      $$UserVideoTagsTableAnnotationComposer,
      $$UserVideoTagsTableCreateCompanionBuilder,
      $$UserVideoTagsTableUpdateCompanionBuilder,
      (UserVideoTagRow, $$UserVideoTagsTableReferences),
      UserVideoTagRow,
      PrefetchHooks Function({bool videoId, bool tagId})
    >;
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
typedef $$TagAliasesTableCreateCompanionBuilder = TagAliasesCompanion Function({
  required String aliasNormalized,
  required int tagId,
  Value<int> rowid,
});
typedef $$TagAliasesTableUpdateCompanionBuilder = TagAliasesCompanion Function({
  Value<String> aliasNormalized,
  Value<int> tagId,
  Value<int> rowid,
});

final class $$TagAliasesTableReferences
    extends BaseReferences<_$AppDatabase, $TagAliasesTable, TagAliasRow> {
  $$TagAliasesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TagsTable _tagIdTable(_$AppDatabase db) =>
      db.tags.createAlias('tag_aliases__tag_id__tags__id');

  $$TagsTableProcessedTableManager get tagId {
    final $_column = $_itemColumn<int>('tag_id')!;

    final manager = $$TagsTableTableManager(
      $_db,
      $_db.tags,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TagAliasesTableFilterComposer
    extends Composer<_$AppDatabase, $TagAliasesTable> {
  $$TagAliasesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get aliasNormalized => $composableBuilder(
    column: $table.aliasNormalized,
    builder: (column) => ColumnFilters(column),
  );

  $$TagsTableFilterComposer get tagId {
    final $$TagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableFilterComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TagAliasesTableOrderingComposer
    extends Composer<_$AppDatabase, $TagAliasesTable> {
  $$TagAliasesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get aliasNormalized => $composableBuilder(
    column: $table.aliasNormalized,
    builder: (column) => ColumnOrderings(column),
  );

  $$TagsTableOrderingComposer get tagId {
    final $$TagsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableOrderingComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TagAliasesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TagAliasesTable> {
  $$TagAliasesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get aliasNormalized => $composableBuilder(
    column: $table.aliasNormalized,
    builder: (column) => column,
  );

  $$TagsTableAnnotationComposer get tagId {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableAnnotationComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TagAliasesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TagAliasesTable,
          TagAliasRow,
          $$TagAliasesTableFilterComposer,
          $$TagAliasesTableOrderingComposer,
          $$TagAliasesTableAnnotationComposer,
          $$TagAliasesTableCreateCompanionBuilder,
          $$TagAliasesTableUpdateCompanionBuilder,
          (TagAliasRow, $$TagAliasesTableReferences),
          TagAliasRow,
          PrefetchHooks Function({bool tagId})
        > {
  $$TagAliasesTableTableManager(_$AppDatabase db, $TagAliasesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagAliasesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagAliasesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagAliasesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> aliasNormalized = const Value.absent(),
                Value<int> tagId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TagAliasesCompanion(
                aliasNormalized: aliasNormalized,
                tagId: tagId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String aliasNormalized,
                required int tagId,
                Value<int> rowid = const Value.absent(),
              }) => TagAliasesCompanion.insert(
                aliasNormalized: aliasNormalized,
                tagId: tagId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TagAliasesTable, TagAliasRow>(table),
                  $$TagAliasesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tagId = false}) {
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
                    if (tagId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.tagId,
                        referencedTable: $$TagAliasesTableReferences
                            ._tagIdTable(db),
                        referencedColumn: $$TagAliasesTableReferences
                            ._tagIdTable(db)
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

typedef $$TagAliasesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TagAliasesTable,
      TagAliasRow,
      $$TagAliasesTableFilterComposer,
      $$TagAliasesTableOrderingComposer,
      $$TagAliasesTableAnnotationComposer,
      $$TagAliasesTableCreateCompanionBuilder,
      $$TagAliasesTableUpdateCompanionBuilder,
      (TagAliasRow, $$TagAliasesTableReferences),
      TagAliasRow,
      PrefetchHooks Function({bool tagId})
    >;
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
          AppSettingRow,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSettingRow,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
          ),
          AppSettingRow,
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
                  e.readTable<$AppSettingsTable, AppSettingRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppSettingsTable,
                    AppSettingRow
                  >(db, table, e),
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
      AppSettingRow,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSettingRow,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
      ),
      AppSettingRow,
      PrefetchHooks Function()
    >;
typedef $$LocalModelsTableCreateCompanionBuilder =
    LocalModelsCompanion Function({
      Value<int> id,
      required String kind,
      required String runtime,
      required String displayName,
      required String filePath,
      required int sizeBytes,
      required String sha256,
      Value<String?> recognizedAs,
      Value<String?> license,
      Value<bool> licenseAcknowledged,
      required String status,
      Value<bool> enabled,
      Value<int> outputDims,
      Value<String?> lastError,
      Value<int?> loadMs,
      Value<int?> benchMs,
      Value<int?> testCorrect,
      required int importedAt,
    });
typedef $$LocalModelsTableUpdateCompanionBuilder =
    LocalModelsCompanion Function({
      Value<int> id,
      Value<String> kind,
      Value<String> runtime,
      Value<String> displayName,
      Value<String> filePath,
      Value<int> sizeBytes,
      Value<String> sha256,
      Value<String?> recognizedAs,
      Value<String?> license,
      Value<bool> licenseAcknowledged,
      Value<String> status,
      Value<bool> enabled,
      Value<int> outputDims,
      Value<String?> lastError,
      Value<int?> loadMs,
      Value<int?> benchMs,
      Value<int?> testCorrect,
      Value<int> importedAt,
    });

final class $$LocalModelsTableReferences
    extends BaseReferences<_$AppDatabase, $LocalModelsTable, LocalModelRow> {
  $$LocalModelsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VideoEmbeddingsTable, List<VideoEmbeddingRow>>
  _videoEmbeddingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.videoEmbeddings,
    aliasName: 'local_models__id__video_embeddings__model_id',
  );

  $$VideoEmbeddingsTableProcessedTableManager get videoEmbeddingsRefs {
    final manager = $$VideoEmbeddingsTableTableManager(
      $_db,
      $_db.videoEmbeddings,
    ).filter((f) => f.modelId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _videoEmbeddingsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LocalModelsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalModelsTable> {
  $$LocalModelsTableFilterComposer({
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

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get runtime => $composableBuilder(
    column: $table.runtime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recognizedAs => $composableBuilder(
    column: $table.recognizedAs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get license => $composableBuilder(
    column: $table.license,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get licenseAcknowledged => $composableBuilder(
    column: $table.licenseAcknowledged,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get outputDims => $composableBuilder(
    column: $table.outputDims,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get loadMs => $composableBuilder(
    column: $table.loadMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get benchMs => $composableBuilder(
    column: $table.benchMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get testCorrect => $composableBuilder(
    column: $table.testCorrect,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> videoEmbeddingsRefs(
    Expression<bool> Function($$VideoEmbeddingsTableFilterComposer f) f,
  ) {
    final $$VideoEmbeddingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoEmbeddings,
      getReferencedColumn: (t) => t.modelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoEmbeddingsTableFilterComposer(
            $db: $db,
            $table: $db.videoEmbeddings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LocalModelsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalModelsTable> {
  $$LocalModelsTableOrderingComposer({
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

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get runtime => $composableBuilder(
    column: $table.runtime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recognizedAs => $composableBuilder(
    column: $table.recognizedAs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get license => $composableBuilder(
    column: $table.license,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get licenseAcknowledged => $composableBuilder(
    column: $table.licenseAcknowledged,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get outputDims => $composableBuilder(
    column: $table.outputDims,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get loadMs => $composableBuilder(
    column: $table.loadMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get benchMs => $composableBuilder(
    column: $table.benchMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get testCorrect => $composableBuilder(
    column: $table.testCorrect,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalModelsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalModelsTable> {
  $$LocalModelsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get runtime =>
      $composableBuilder(column: $table.runtime, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<String> get sha256 =>
      $composableBuilder(column: $table.sha256, builder: (column) => column);

  GeneratedColumn<String> get recognizedAs => $composableBuilder(
    column: $table.recognizedAs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get license =>
      $composableBuilder(column: $table.license, builder: (column) => column);

  GeneratedColumn<bool> get licenseAcknowledged => $composableBuilder(
    column: $table.licenseAcknowledged,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<int> get outputDims => $composableBuilder(
    column: $table.outputDims,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<int> get loadMs =>
      $composableBuilder(column: $table.loadMs, builder: (column) => column);

  GeneratedColumn<int> get benchMs =>
      $composableBuilder(column: $table.benchMs, builder: (column) => column);

  GeneratedColumn<int> get testCorrect => $composableBuilder(
    column: $table.testCorrect,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => column,
  );

  Expression<T> videoEmbeddingsRefs<T extends Object>(
    Expression<T> Function($$VideoEmbeddingsTableAnnotationComposer a) f,
  ) {
    final $$VideoEmbeddingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.videoEmbeddings,
      getReferencedColumn: (t) => t.modelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VideoEmbeddingsTableAnnotationComposer(
            $db: $db,
            $table: $db.videoEmbeddings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LocalModelsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalModelsTable,
          LocalModelRow,
          $$LocalModelsTableFilterComposer,
          $$LocalModelsTableOrderingComposer,
          $$LocalModelsTableAnnotationComposer,
          $$LocalModelsTableCreateCompanionBuilder,
          $$LocalModelsTableUpdateCompanionBuilder,
          (LocalModelRow, $$LocalModelsTableReferences),
          LocalModelRow,
          PrefetchHooks Function({bool videoEmbeddingsRefs})
        > {
  $$LocalModelsTableTableManager(_$AppDatabase db, $LocalModelsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalModelsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalModelsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalModelsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> runtime = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> filePath = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<String> sha256 = const Value.absent(),
                Value<String?> recognizedAs = const Value.absent(),
                Value<String?> license = const Value.absent(),
                Value<bool> licenseAcknowledged = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> outputDims = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int?> loadMs = const Value.absent(),
                Value<int?> benchMs = const Value.absent(),
                Value<int?> testCorrect = const Value.absent(),
                Value<int> importedAt = const Value.absent(),
              }) => LocalModelsCompanion(
                id: id,
                kind: kind,
                runtime: runtime,
                displayName: displayName,
                filePath: filePath,
                sizeBytes: sizeBytes,
                sha256: sha256,
                recognizedAs: recognizedAs,
                license: license,
                licenseAcknowledged: licenseAcknowledged,
                status: status,
                enabled: enabled,
                outputDims: outputDims,
                lastError: lastError,
                loadMs: loadMs,
                benchMs: benchMs,
                testCorrect: testCorrect,
                importedAt: importedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String kind,
                required String runtime,
                required String displayName,
                required String filePath,
                required int sizeBytes,
                required String sha256,
                Value<String?> recognizedAs = const Value.absent(),
                Value<String?> license = const Value.absent(),
                Value<bool> licenseAcknowledged = const Value.absent(),
                required String status,
                Value<bool> enabled = const Value.absent(),
                Value<int> outputDims = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int?> loadMs = const Value.absent(),
                Value<int?> benchMs = const Value.absent(),
                Value<int?> testCorrect = const Value.absent(),
                required int importedAt,
              }) => LocalModelsCompanion.insert(
                id: id,
                kind: kind,
                runtime: runtime,
                displayName: displayName,
                filePath: filePath,
                sizeBytes: sizeBytes,
                sha256: sha256,
                recognizedAs: recognizedAs,
                license: license,
                licenseAcknowledged: licenseAcknowledged,
                status: status,
                enabled: enabled,
                outputDims: outputDims,
                lastError: lastError,
                loadMs: loadMs,
                benchMs: benchMs,
                testCorrect: testCorrect,
                importedAt: importedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalModelsTable, LocalModelRow>(table),
                  $$LocalModelsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({videoEmbeddingsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (videoEmbeddingsRefs) db.videoEmbeddings,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (videoEmbeddingsRefs)
                    await $_getPrefetchedDataByColumns<
                      LocalModelRow,
                      $LocalModelsTable,
                      VideoEmbeddingRow,
                      $VideoEmbeddingsTable
                    >(
                      currentTable: table,
                      referencedTable: $$LocalModelsTableReferences
                          ._videoEmbeddingsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$LocalModelsTableReferences(
                            db,
                            table,
                            p0,
                          ).videoEmbeddingsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'model_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$LocalModelsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalModelsTable,
      LocalModelRow,
      $$LocalModelsTableFilterComposer,
      $$LocalModelsTableOrderingComposer,
      $$LocalModelsTableAnnotationComposer,
      $$LocalModelsTableCreateCompanionBuilder,
      $$LocalModelsTableUpdateCompanionBuilder,
      (LocalModelRow, $$LocalModelsTableReferences),
      LocalModelRow,
      PrefetchHooks Function({bool videoEmbeddingsRefs})
    >;
typedef $$VideoEmbeddingsTableCreateCompanionBuilder =
    VideoEmbeddingsCompanion Function({
      required int videoId,
      required int modelId,
      required String inputHash,
      required int dims,
      required Uint8List vector,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$VideoEmbeddingsTableUpdateCompanionBuilder =
    VideoEmbeddingsCompanion Function({
      Value<int> videoId,
      Value<int> modelId,
      Value<String> inputHash,
      Value<int> dims,
      Value<Uint8List> vector,
      Value<int> createdAt,
      Value<int> rowid,
    });

final class $$VideoEmbeddingsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $VideoEmbeddingsTable,
          VideoEmbeddingRow
        > {
  $$VideoEmbeddingsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VideosTable _videoIdTable(_$AppDatabase db) =>
      db.videos.createAlias('video_embeddings__video_id__videos__id');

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

  static $LocalModelsTable _modelIdTable(_$AppDatabase db) => db.localModels
      .createAlias('video_embeddings__model_id__local_models__id');

  $$LocalModelsTableProcessedTableManager get modelId {
    final $_column = $_itemColumn<int>('model_id')!;

    final manager = $$LocalModelsTableTableManager(
      $_db,
      $_db.localModels,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_modelIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VideoEmbeddingsTableFilterComposer
    extends Composer<_$AppDatabase, $VideoEmbeddingsTable> {
  $$VideoEmbeddingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get inputHash => $composableBuilder(
    column: $table.inputHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dims => $composableBuilder(
    column: $table.dims,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get vector => $composableBuilder(
    column: $table.vector,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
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

  $$LocalModelsTableFilterComposer get modelId {
    final $$LocalModelsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.modelId,
      referencedTable: $db.localModels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalModelsTableFilterComposer(
            $db: $db,
            $table: $db.localModels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoEmbeddingsTableOrderingComposer
    extends Composer<_$AppDatabase, $VideoEmbeddingsTable> {
  $$VideoEmbeddingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get inputHash => $composableBuilder(
    column: $table.inputHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dims => $composableBuilder(
    column: $table.dims,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get vector => $composableBuilder(
    column: $table.vector,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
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

  $$LocalModelsTableOrderingComposer get modelId {
    final $$LocalModelsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.modelId,
      referencedTable: $db.localModels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalModelsTableOrderingComposer(
            $db: $db,
            $table: $db.localModels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoEmbeddingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VideoEmbeddingsTable> {
  $$VideoEmbeddingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get inputHash =>
      $composableBuilder(column: $table.inputHash, builder: (column) => column);

  GeneratedColumn<int> get dims =>
      $composableBuilder(column: $table.dims, builder: (column) => column);

  GeneratedColumn<Uint8List> get vector =>
      $composableBuilder(column: $table.vector, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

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

  $$LocalModelsTableAnnotationComposer get modelId {
    final $$LocalModelsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.modelId,
      referencedTable: $db.localModels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalModelsTableAnnotationComposer(
            $db: $db,
            $table: $db.localModels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VideoEmbeddingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VideoEmbeddingsTable,
          VideoEmbeddingRow,
          $$VideoEmbeddingsTableFilterComposer,
          $$VideoEmbeddingsTableOrderingComposer,
          $$VideoEmbeddingsTableAnnotationComposer,
          $$VideoEmbeddingsTableCreateCompanionBuilder,
          $$VideoEmbeddingsTableUpdateCompanionBuilder,
          (VideoEmbeddingRow, $$VideoEmbeddingsTableReferences),
          VideoEmbeddingRow,
          PrefetchHooks Function({bool videoId, bool modelId})
        > {
  $$VideoEmbeddingsTableTableManager(
    _$AppDatabase db,
    $VideoEmbeddingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VideoEmbeddingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VideoEmbeddingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VideoEmbeddingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> videoId = const Value.absent(),
                Value<int> modelId = const Value.absent(),
                Value<String> inputHash = const Value.absent(),
                Value<int> dims = const Value.absent(),
                Value<Uint8List> vector = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VideoEmbeddingsCompanion(
                videoId: videoId,
                modelId: modelId,
                inputHash: inputHash,
                dims: dims,
                vector: vector,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int videoId,
                required int modelId,
                required String inputHash,
                required int dims,
                required Uint8List vector,
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => VideoEmbeddingsCompanion.insert(
                videoId: videoId,
                modelId: modelId,
                inputHash: inputHash,
                dims: dims,
                vector: vector,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VideoEmbeddingsTable, VideoEmbeddingRow>(table),
                  $$VideoEmbeddingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({videoId = false, modelId = false}) {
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
                        referencedTable: $$VideoEmbeddingsTableReferences
                            ._videoIdTable(db),
                        referencedColumn: $$VideoEmbeddingsTableReferences
                            ._videoIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (modelId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.modelId,
                        referencedTable: $$VideoEmbeddingsTableReferences
                            ._modelIdTable(db),
                        referencedColumn: $$VideoEmbeddingsTableReferences
                            ._modelIdTable(db)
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

typedef $$VideoEmbeddingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VideoEmbeddingsTable,
      VideoEmbeddingRow,
      $$VideoEmbeddingsTableFilterComposer,
      $$VideoEmbeddingsTableOrderingComposer,
      $$VideoEmbeddingsTableAnnotationComposer,
      $$VideoEmbeddingsTableCreateCompanionBuilder,
      $$VideoEmbeddingsTableUpdateCompanionBuilder,
      (VideoEmbeddingRow, $$VideoEmbeddingsTableReferences),
      VideoEmbeddingRow,
      PrefetchHooks Function({bool videoId, bool modelId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ChannelsTableTableManager get channels =>
      $$ChannelsTableTableManager(_db, _db.channels);
  $$VideosTableTableManager get videos =>
      $$VideosTableTableManager(_db, _db.videos);
  $$TopicsTableTableManager get topics =>
      $$TopicsTableTableManager(_db, _db.topics);
  $$UserVideoCorrectionsTableTableManager get userVideoCorrections =>
      $$UserVideoCorrectionsTableTableManager(_db, _db.userVideoCorrections);
  $$UserChannelRulesTableTableManager get userChannelRules =>
      $$UserChannelRulesTableTableManager(_db, _db.userChannelRules);
  $$ClassificationsTableTableManager get classifications =>
      $$ClassificationsTableTableManager(_db, _db.classifications);
  $$TagsTableTableManager get tags => $$TagsTableTableManager(_db, _db.tags);
  $$ClassificationTagsTableTableManager get classificationTags =>
      $$ClassificationTagsTableTableManager(_db, _db.classificationTags);
  $$UserVideoTagsTableTableManager get userVideoTags =>
      $$UserVideoTagsTableTableManager(_db, _db.userVideoTags);
  $$ImportsTableTableManager get imports =>
      $$ImportsTableTableManager(_db, _db.imports);
  $$VideoTitlesTableTableManager get videoTitles =>
      $$VideoTitlesTableTableManager(_db, _db.videoTitles);
  $$WatchEventsTableTableManager get watchEvents =>
      $$WatchEventsTableTableManager(_db, _db.watchEvents);
  $$EventImportSourcesTableTableManager get eventImportSources =>
      $$EventImportSourcesTableTableManager(_db, _db.eventImportSources);
  $$TagAliasesTableTableManager get tagAliases =>
      $$TagAliasesTableTableManager(_db, _db.tagAliases);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$LocalModelsTableTableManager get localModels =>
      $$LocalModelsTableTableManager(_db, _db.localModels);
  $$VideoEmbeddingsTableTableManager get videoEmbeddings =>
      $$VideoEmbeddingsTableTableManager(_db, _db.videoEmbeddings);
}
