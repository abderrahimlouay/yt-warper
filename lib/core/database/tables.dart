import 'package:drift/drift.dart';

/// Drift table definitions (docs/DATA_MODEL.md).
/// Schema v1: import tables. Schema v2: classification tables.

@DataClassName('ImportRow')
class Imports extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get startedAt => integer()();
  IntColumn get finishedAt => integer().nullable()();
  TextColumn get sourceDisplayName => text()();
  TextColumn get sourceKind => text()();
  TextColumn get parserVersion => text()();
  TextColumn get titlePrefix => text().nullable()();

  /// running / completed / failed / cancelled
  TextColumn get status => text()();
  IntColumn get recordsTotal => integer().withDefault(const Constant(0))();
  IntColumn get eventsNew => integer().withDefault(const Constant(0))();
  IntColumn get eventsExisting => integer().withDefault(const Constant(0))();
  IntColumn get skipped => integer().withDefault(const Constant(0))();
}

@DataClassName('ChannelRow')
class Channels extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get channelKey => text().unique()();
  TextColumn get youtubeChannelId => text().nullable()();
  TextColumn get name => text().nullable()();
  IntColumn get firstSeenAt => integer()();
  IntColumn get lastSeenAt => integer()();
}

@DataClassName('VideoRow')
class Videos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get videoKey => text().unique()();
  TextColumn get youtubeVideoId => text().nullable().unique()();
  TextColumn get identityConfidence =>
      text().withDefault(const Constant('strong'))();
  IntColumn get channelId => integer().nullable().references(
    Channels,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get currentTitle => text().nullable()();
  TextColumn get product => text()();

  /// Time of the most recent event; decides which title is "current".
  IntColumn get lastSeenAt => integer()();
}

@DataClassName('VideoTitleRow')
class VideoTitles extends Table {
  IntColumn get videoId =>
      integer().references(Videos, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text()();
  IntColumn get firstSeenAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {videoId, title};
}

@DataClassName('WatchEventRow')
@TableIndex(name: 'idx_events_time', columns: {#watchedAtUtc})
@TableIndex(name: 'idx_events_video_time', columns: {#videoId, #watchedAtUtc})
@TableIndex(
  name: 'idx_events_filter_time',
  columns: {#product, #isAd, #watchedAtUtc},
)
class WatchEvents extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get eventKey => text().unique()();

  /// Null for removed/unavailable videos.
  IntColumn get videoId => integer().nullable().references(
    Videos,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get watchedAtUtc => integer()();
  TextColumn get rawTime => text()();
  TextColumn get product => text()();
  BoolColumn get isAd => boolean()();
  IntColumn get firstImportId => integer().nullable().references(
    Imports,
    #id,
    onDelete: KeyAction.setNull,
  )();
}

@DataClassName('EventImportSourceRow')
class EventImportSources extends Table {
  IntColumn get eventId =>
      integer().references(WatchEvents, #id, onDelete: KeyAction.cascade)();
  IntColumn get importId =>
      integer().references(Imports, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column<Object>> get primaryKey => {eventId, importId};
}

// ------------------------------------------------------------------ v2
// Classification (docs/DATA_MODEL.md §3, docs/AI_AND_TOPIC_CLASSIFICATION.md).

/// Taxonomy node: category → topic → subtopic.
@DataClassName('TopicRow')
class Topics extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get slug => text().unique()();
  IntColumn get parentId => integer().nullable().references(
    Topics,
    #id,
    onDelete: KeyAction.setNull,
  )();

  /// category / topic / subtopic
  TextColumn get level => text()();
  TextColumn get displayName => text()();

  /// seed / user / suggested
  TextColumn get origin => text()();
  IntColumn get taxonomyVersion => integer()();
  BoolColumn get isSensitive => boolean().withDefault(const Constant(false))();
}

@DataClassName('TagRow')
class Tags extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get normalized => text().unique()();
  TextColumn get display => text()();

  /// rules / model / user
  TextColumn get origin => text()();
}

/// Old or alternative names that resolve to a tag (merges, renames).
@DataClassName('TagAliasRow')
class TagAliases extends Table {
  TextColumn get aliasNormalized => text()();
  IntColumn get tagId =>
      integer().references(Tags, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column<Object>> get primaryKey => {aliasNormalized};
}

/// Machine output. One current row per (video, method); older rows are kept
/// for provenance. Never modified by user corrections.
@DataClassName('ClassificationRow')
@TableIndex(name: 'idx_class_video_current', columns: {#videoId, #isCurrent})
class Classifications extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get videoId =>
      integer().references(Videos, #id, onDelete: KeyAction.cascade)();

  /// rules / embedding / llm
  TextColumn get method => text()();
  IntColumn get localModelId => integer().nullable()();
  IntColumn get taxonomyVersion => integer()();
  IntColumn get schemaVersion => integer()();
  IntColumn get promptVersion => integer()();
  TextColumn get inputHash => text()();
  IntColumn get topicId => integer().nullable().references(
    Topics,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get subtopicId => integer().nullable().references(
    Topics,
    #id,
    onDelete: KeyAction.setNull,
  )();

  /// high / medium / low
  TextColumn get confidence => text()();
  RealColumn get score => real().nullable()();
  BoolColumn get insufficientEvidence => boolean()();
  TextColumn get rationale => text().nullable()();
  TextColumn get summary => text().nullable()();
  IntColumn get createdAt => integer()();
  BoolColumn get isCurrent => boolean()();
}

@DataClassName('ClassificationTagRow')
class ClassificationTags extends Table {
  IntColumn get classificationId =>
      integer().references(Classifications, #id, onDelete: KeyAction.cascade)();
  IntColumn get tagId =>
      integer().references(Tags, #id, onDelete: KeyAction.cascade)();
  RealColumn get score => real().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {classificationId, tagId};
}

/// User topic correction for one video. Survives re-import and reprocessing.
@DataClassName('UserVideoCorrectionRow')
class UserVideoCorrections extends Table {
  IntColumn get videoId =>
      integer().references(Videos, #id, onDelete: KeyAction.cascade)();
  IntColumn get topicId => integer().nullable().references(
    Topics,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get subtopicId => integer().nullable().references(
    Topics,
    #id,
    onDelete: KeyAction.setNull,
  )();

  /// True when the user said "this video has no topic".
  BoolColumn get markUnclassified =>
      boolean().withDefault(const Constant(false))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {videoId};
}

/// User tag corrections: `add` or `remove` a tag on a video.
@DataClassName('UserVideoTagRow')
class UserVideoTags extends Table {
  IntColumn get videoId =>
      integer().references(Videos, #id, onDelete: KeyAction.cascade)();
  IntColumn get tagId =>
      integer().references(Tags, #id, onDelete: KeyAction.cascade)();

  /// add / remove
  TextColumn get action => text()();

  @override
  Set<Column<Object>> get primaryKey => {videoId, tagId};
}

/// "Everything from this channel is about X."
@DataClassName('UserChannelRuleRow')
class UserChannelRules extends Table {
  IntColumn get channelId =>
      integer().references(Channels, #id, onDelete: KeyAction.cascade)();
  IntColumn get topicId =>
      integer().references(Topics, #id, onDelete: KeyAction.cascade)();
  IntColumn get createdAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {channelId};
}

/// Small key/value store for preferences (theme, filters).
@DataClassName('AppSettingRow')
class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

// ------------------------------------------------------------------ v3
// On-device models and embeddings (docs/LOCAL_AI_EVALUATION.md §7).

/// A user-imported model file. No credentials or remote references of any
/// kind (ADR-010).
@DataClassName('LocalModelRow')
class LocalModels extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// embedding / llm, read from the file's metadata at import
  TextColumn get kind => text()();

  /// litert-lm
  TextColumn get runtime => text()();
  TextColumn get displayName => text()();

  /// App-private path under files/models/.
  TextColumn get filePath => text()();
  IntColumn get sizeBytes => integer()();
  TextColumn get sha256 => text()();

  /// Key of a known model whose published checksum matched, or null.
  TextColumn get recognizedAs => text().nullable()();
  TextColumn get license => text().nullable()();
  BoolColumn get licenseAcknowledged =>
      boolean().withDefault(const Constant(false))();

  /// imported / testing / compatible / incompatible
  TextColumn get status => text()();
  BoolColumn get enabled => boolean().withDefault(const Constant(false))();
  IntColumn get outputDims => integer().withDefault(const Constant(256))();
  TextColumn get lastError => text().nullable()();
  IntColumn get loadMs => integer().nullable()();

  /// LLMs only (schema v4): latency of the synthetic test batch and how many
  /// of its titles were answered as expected.
  IntColumn get benchMs => integer().nullable()();
  IntColumn get testCorrect => integer().nullable()();
  IntColumn get importedAt => integer()();
}

/// One embedding per video and model, cached by input hash.
@DataClassName('VideoEmbeddingRow')
class VideoEmbeddings extends Table {
  IntColumn get videoId =>
      integer().references(Videos, #id, onDelete: KeyAction.cascade)();
  IntColumn get modelId =>
      integer().references(LocalModels, #id, onDelete: KeyAction.cascade)();
  TextColumn get inputHash => text()();
  IntColumn get dims => integer()();

  /// float32 little-endian, L2-normalised.
  BlobColumn get vector => blob()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {videoId, modelId};
}
