import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../features/import/domain/watch_record.dart';

part 'app_database.g.dart';

/// Schema v1 (docs/DATA_MODEL.md). Classification tables arrive in v2
/// (Phase 2) through a tested migration.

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

/// Counts shown on the Overview library card. Ads are always reported
/// separately and never counted as watch events.
class LibraryStats {
  const LibraryStats({
    required this.youtubeEvents,
    required this.musicEvents,
    required this.adEvents,
    required this.unavailableVideoEvents,
    required this.distinctVideos,
    required this.distinctChannels,
    required this.earliestMs,
    required this.latestMs,
  });

  /// YouTube (not Music) watch events, ads excluded.
  final int youtubeEvents;
  final int musicEvents;
  final int adEvents;
  final int unavailableVideoEvents;
  final int distinctVideos;
  final int distinctChannels;
  final int? earliestMs;
  final int? latestMs;

  bool get isEmpty => youtubeEvents + musicEvents + adEvents == 0;
}

/// One row of the History list.
class HistoryItem {
  const HistoryItem({
    required this.eventId,
    required this.watchedAtUtcMs,
    required this.product,
    required this.isAd,
    this.videoId,
    this.youtubeVideoId,
    this.title,
    this.channelName,
  });

  final int eventId;
  final int watchedAtUtcMs;
  final Product product;
  final bool isAd;
  final int? videoId;
  final String? youtubeVideoId;
  final String? title;
  final String? channelName;
}

/// Filter for the History list.
class HistoryFilter {
  const HistoryFilter({
    this.search = '',
    this.includeYoutube = true,
    this.includeMusic = true,
    this.includeAds = false,
  });

  final String search;
  final bool includeYoutube;
  final bool includeMusic;
  final bool includeAds;

  HistoryFilter copyWith({
    String? search,
    bool? includeYoutube,
    bool? includeMusic,
    bool? includeAds,
  }) => HistoryFilter(
    search: search ?? this.search,
    includeYoutube: includeYoutube ?? this.includeYoutube,
    includeMusic: includeMusic ?? this.includeMusic,
    includeAds: includeAds ?? this.includeAds,
  );

  @override
  bool operator ==(Object other) =>
      other is HistoryFilter &&
      other.search == search &&
      other.includeYoutube == includeYoutube &&
      other.includeMusic == includeMusic &&
      other.includeAds == includeAds;

  @override
  int get hashCode =>
      Object.hash(search, includeYoutube, includeMusic, includeAds);
}

/// Detail of one video for the video sheet.
class VideoDetail {
  const VideoDetail({
    required this.video,
    required this.channelName,
    required this.titles,
    required this.eventTimesUtcMs,
  });

  final VideoRow video;
  final String? channelName;
  final List<String> titles;
  final List<int> eventTimesUtcMs;
}

const String parserVersion = 'takeout-json/1';

@DriftDatabase(
  tables: [
    Imports,
    Channels,
    Videos,
    VideoTitles,
    WatchEvents,
    EventImportSources,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'yt_warper'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  // ---------------------------------------------------------------- imports

  Future<int> createImport({
    required String sourceDisplayName,
    required String sourceKind,
    required String? titlePrefix,
    required int recordsTotal,
    required int skipped,
    required int nowMs,
  }) => into(imports).insert(
    ImportsCompanion.insert(
      startedAt: nowMs,
      sourceDisplayName: sourceDisplayName,
      sourceKind: sourceKind,
      parserVersion: parserVersion,
      titlePrefix: Value(titlePrefix),
      status: 'running',
      recordsTotal: Value(recordsTotal),
      skipped: Value(skipped),
    ),
  );

  Future<void> finishImport(
    int id, {
    required String status,
    required int eventsNew,
    required int eventsExisting,
    required int nowMs,
  }) => (update(imports)..where((t) => t.id.equals(id))).write(
    ImportsCompanion(
      status: Value(status),
      eventsNew: Value(eventsNew),
      eventsExisting: Value(eventsExisting),
      finishedAt: Value(nowMs),
    ),
  );

  /// Imports left `running` by a crash or process kill are marked failed.
  /// Their committed batches stay; re-importing completes them idempotently.
  Future<void> markInterruptedImports() =>
      (update(imports)..where((t) => t.status.equals('running'))).write(
        const ImportsCompanion(status: Value('failed')),
      );

  Stream<List<ImportRow>> watchImports() => (select(
    imports,
  )..orderBy([(t) => OrderingTerm.desc(t.startedAt)])).watch();

  Future<int?> latestEventMs() async {
    final max = watchEvents.watchedAtUtc.max();
    final row = await (selectOnly(watchEvents)..addColumns([max])).getSingle();
    return row.read(max);
  }

  /// Writes one batch idempotently (ADR-007) and returns how many events were
  /// new and how many already existed.
  Future<({int added, int existing})> importBatch(
    int importId,
    List<WatchRecord> batch,
  ) async {
    final result = await _importBatch(importId, batch);
    // Raw SQL statements do not notify Drift's stream queries; without this
    // the Overview and History would not refresh after an import.
    markTablesUpdated([
      channels,
      videos,
      videoTitles,
      watchEvents,
      eventImportSources,
    ]);
    return result;
  }

  Future<({int added, int existing})> _importBatch(
    int importId,
    List<WatchRecord> batch,
  ) {
    return transaction(() async {
      // Collapse duplicates inside the batch first.
      final byKey = <String, WatchRecord>{};
      for (final r in batch) {
        byKey.putIfAbsent(r.eventKey, () => r);
      }
      final records = byKey.values.toList();

      // Channels: insert new, refresh name when this record is newer.
      final channelRecords = <String, WatchRecord>{};
      for (final r in records) {
        final key = r.channelKey;
        if (key == null) continue;
        final prev = channelRecords[key];
        if (prev == null || r.watchedAtUtcMs > prev.watchedAtUtcMs) {
          channelRecords[key] = r;
        }
      }
      if (channelRecords.isNotEmpty) {
        await batchStatements((b) {
          for (final MapEntry(key: key, value: r) in channelRecords.entries) {
            b.customStatement(
              'INSERT INTO channels '
              '(channel_key, youtube_channel_id, name, first_seen_at, last_seen_at) '
              'VALUES (?, ?, ?, ?, ?) '
              'ON CONFLICT(channel_key) DO UPDATE SET '
              'name = CASE WHEN excluded.last_seen_at >= channels.last_seen_at '
              'AND excluded.name IS NOT NULL THEN excluded.name ELSE channels.name END, '
              'first_seen_at = MIN(channels.first_seen_at, excluded.first_seen_at), '
              'last_seen_at = MAX(channels.last_seen_at, excluded.last_seen_at)',
              [
                key,
                r.youtubeChannelId,
                r.channelName,
                r.watchedAtUtcMs,
                r.watchedAtUtcMs,
              ],
            );
          }
        });
      }
      final channelIds = await _idsByKey(
        'channels',
        'channel_key',
        channelRecords.keys,
      );

      // Videos: keep the title of the most recent event as current.
      final videoRecords = <String, WatchRecord>{};
      for (final r in records) {
        final key = r.videoKey;
        if (key == null) continue;
        final prev = videoRecords[key];
        if (prev == null || r.watchedAtUtcMs > prev.watchedAtUtcMs) {
          videoRecords[key] = r;
        }
      }
      if (videoRecords.isNotEmpty) {
        await batchStatements((b) {
          for (final MapEntry(key: key, value: r) in videoRecords.entries) {
            b.customStatement(
              'INSERT INTO videos '
              '(video_key, youtube_video_id, identity_confidence, channel_id, '
              'current_title, product, last_seen_at) '
              "VALUES (?, ?, 'strong', ?, ?, ?, ?) "
              'ON CONFLICT(video_key) DO UPDATE SET '
              'current_title = CASE WHEN excluded.last_seen_at >= videos.last_seen_at '
              'AND excluded.current_title IS NOT NULL '
              'THEN excluded.current_title ELSE videos.current_title END, '
              'channel_id = COALESCE(CASE WHEN excluded.last_seen_at >= videos.last_seen_at '
              'THEN excluded.channel_id END, videos.channel_id), '
              'last_seen_at = MAX(videos.last_seen_at, excluded.last_seen_at)',
              [
                key,
                r.videoId,
                r.channelKey == null ? null : channelIds[r.channelKey],
                r.title,
                r.product.dbValue,
                r.watchedAtUtcMs,
              ],
            );
          }
        });
      }
      final videoIds = await _idsByKey(
        'videos',
        'video_key',
        videoRecords.keys,
      );

      final existingKeys = (await _idsByKey(
        'watch_events',
        'event_key',
        records.map((r) => r.eventKey),
      )).keys.toSet();

      await batchStatements((b) {
        for (final r in records) {
          final videoId = r.videoKey == null ? null : videoIds[r.videoKey];
          if (videoId != null && r.title != null) {
            b.customStatement(
              'INSERT INTO video_titles (video_id, title, first_seen_at) '
              'VALUES (?, ?, ?) '
              'ON CONFLICT(video_id, title) DO UPDATE SET '
              'first_seen_at = MIN(video_titles.first_seen_at, excluded.first_seen_at)',
              [videoId, r.title, r.watchedAtUtcMs],
            );
          }
          if (!existingKeys.contains(r.eventKey)) {
            b.customStatement(
              'INSERT OR IGNORE INTO watch_events '
              '(event_key, video_id, watched_at_utc, raw_time, product, is_ad, '
              'first_import_id) VALUES (?, ?, ?, ?, ?, ?, ?)',
              [
                r.eventKey,
                videoId,
                r.watchedAtUtcMs,
                r.rawTime,
                r.product.dbValue,
                r.isAd ? 1 : 0,
                importId,
              ],
            );
          }
        }
      });

      final eventIds = await _idsByKey(
        'watch_events',
        'event_key',
        records.map((r) => r.eventKey),
      );
      await batchStatements((b) {
        for (final id in eventIds.values) {
          b.customStatement(
            'INSERT OR IGNORE INTO event_import_sources (event_id, import_id) '
            'VALUES (?, ?)',
            [id, importId],
          );
        }
      });

      final existing = existingKeys.length;
      return (added: records.length - existing, existing: existing);
    });
  }

  Future<void> batchStatements(void Function(Batch b) fill) => batch(fill);

  Future<Map<String, int>> _idsByKey(
    String table,
    String keyColumn,
    Iterable<String> keys,
  ) async {
    final list = keys.toSet().toList();
    final out = <String, int>{};
    const chunk = 900;
    for (var i = 0; i < list.length; i += chunk) {
      final part = list.sublist(
        i,
        i + chunk > list.length ? list.length : i + chunk,
      );
      final placeholders = List.filled(part.length, '?').join(',');
      final rows = await customSelect(
        'SELECT id, $keyColumn AS k FROM $table WHERE $keyColumn IN ($placeholders)',
        variables: [for (final k in part) Variable.withString(k)],
      ).get();
      for (final row in rows) {
        out[row.read<String>('k')] = row.read<int>('id');
      }
    }
    return out;
  }

  /// Deletes one import: its provenance rows, events seen only in it, and any
  /// videos/channels left without events (DATA_MODEL §7). Returns the number
  /// of events removed.
  Future<int> deleteImport(int importId) => transaction(() async {
    await customUpdate(
      'DELETE FROM event_import_sources WHERE import_id = ?',
      variables: [Variable.withInt(importId)],
      updates: {eventImportSources},
      updateKind: UpdateKind.delete,
    );
    final removed = await customUpdate(
      'DELETE FROM watch_events WHERE id NOT IN '
      '(SELECT event_id FROM event_import_sources)',
      updates: {watchEvents},
      updateKind: UpdateKind.delete,
    );
    await _deleteOrphans();
    await (delete(imports)..where((t) => t.id.equals(importId))).go();
    return removed;
  });

  Future<void> _deleteOrphans() async {
    await customUpdate(
      'DELETE FROM videos WHERE id NOT IN '
      '(SELECT video_id FROM watch_events WHERE video_id IS NOT NULL)',
      updates: {videos, videoTitles},
      updateKind: UpdateKind.delete,
    );
    await customUpdate(
      'DELETE FROM channels WHERE id NOT IN '
      '(SELECT channel_id FROM videos WHERE channel_id IS NOT NULL)',
      updates: {channels},
      updateKind: UpdateKind.delete,
    );
  }

  /// Removes every row and compacts the file (FR-9).
  Future<void> deleteAllData() async {
    await transaction(() async {
      await delete(eventImportSources).go();
      await delete(watchEvents).go();
      await delete(videoTitles).go();
      await delete(videos).go();
      await delete(channels).go();
      await delete(imports).go();
    });
    await customStatement('VACUUM');
  }

  // --------------------------------------------------------------- queries

  Stream<LibraryStats> watchLibraryStats() {
    return customSelect(
      'SELECT '
      "SUM(CASE WHEN product = 'youtube' AND is_ad = 0 THEN 1 ELSE 0 END) AS yt, "
      "SUM(CASE WHEN product = 'youtube_music' AND is_ad = 0 THEN 1 ELSE 0 END) AS music, "
      'SUM(CASE WHEN is_ad = 1 THEN 1 ELSE 0 END) AS ads, '
      'SUM(CASE WHEN video_id IS NULL AND is_ad = 0 THEN 1 ELSE 0 END) AS unavailable, '
      'COUNT(DISTINCT CASE WHEN is_ad = 0 THEN video_id END) AS videos, '
      'MIN(CASE WHEN is_ad = 0 THEN watched_at_utc END) AS earliest, '
      'MAX(CASE WHEN is_ad = 0 THEN watched_at_utc END) AS latest, '
      '(SELECT COUNT(DISTINCT v.channel_id) FROM videos v '
      ' JOIN watch_events e ON e.video_id = v.id AND e.is_ad = 0 '
      ' WHERE v.channel_id IS NOT NULL) AS channels '
      'FROM watch_events',
      readsFrom: {watchEvents, videos},
    ).watchSingle().map(
      (row) => LibraryStats(
        youtubeEvents: row.read<int?>('yt') ?? 0,
        musicEvents: row.read<int?>('music') ?? 0,
        adEvents: row.read<int?>('ads') ?? 0,
        unavailableVideoEvents: row.read<int?>('unavailable') ?? 0,
        distinctVideos: row.read<int?>('videos') ?? 0,
        distinctChannels: row.read<int?>('channels') ?? 0,
        earliestMs: row.read<int?>('earliest'),
        latestMs: row.read<int?>('latest'),
      ),
    );
  }

  /// A page of history, newest first, using keyset pagination on
  /// (watched_at_utc, id).
  Future<List<HistoryItem>> historyPage(
    HistoryFilter filter, {
    ({int ms, int id})? after,
    int limit = 100,
  }) async {
    final where = <String>[];
    final vars = <Variable<Object>>[];
    final products = [
      if (filter.includeYoutube) 'youtube',
      if (filter.includeMusic) 'youtube_music',
    ];
    if (products.isEmpty) return const [];
    where.add('e.product IN (${List.filled(products.length, '?').join(',')})');
    vars.addAll(products.map(Variable.withString));
    if (!filter.includeAds) where.add('e.is_ad = 0');
    final q = filter.search.trim();
    if (q.isNotEmpty) {
      final pattern =
          '%${q.replaceAll(r'\', r'\\').replaceAll('%', r'\%').replaceAll('_', r'\_')}%';
      where.add(
        r"(v.current_title LIKE ? ESCAPE '\' OR c.name LIKE ? ESCAPE '\')",
      );
      vars
        ..add(Variable.withString(pattern))
        ..add(Variable.withString(pattern));
    }
    if (after != null) {
      where.add(
        '(e.watched_at_utc < ? OR (e.watched_at_utc = ? AND e.id < ?))',
      );
      vars
        ..add(Variable.withInt(after.ms))
        ..add(Variable.withInt(after.ms))
        ..add(Variable.withInt(after.id));
    }
    vars.add(Variable.withInt(limit));
    final rows = await customSelect(
      'SELECT e.id AS eid, e.watched_at_utc AS t, e.product AS p, '
      'e.is_ad AS ad, v.id AS vid, v.youtube_video_id AS yid, '
      'v.current_title AS title, c.name AS channel '
      'FROM watch_events e '
      'LEFT JOIN videos v ON v.id = e.video_id '
      'LEFT JOIN channels c ON c.id = v.channel_id '
      'WHERE ${where.join(' AND ')} '
      'ORDER BY e.watched_at_utc DESC, e.id DESC LIMIT ?',
      variables: vars,
      readsFrom: {watchEvents, videos, channels},
    ).get();
    return [
      for (final r in rows)
        HistoryItem(
          eventId: r.read<int>('eid'),
          watchedAtUtcMs: r.read<int>('t'),
          product: Product.fromDb(r.read<String>('p')),
          isAd: r.read<int>('ad') == 1,
          videoId: r.read<int?>('vid'),
          youtubeVideoId: r.read<String?>('yid'),
          title: r.read<String?>('title'),
          channelName: r.read<String?>('channel'),
        ),
    ];
  }

  Future<VideoDetail?> videoDetail(int videoId) async {
    final video = await (select(
      videos,
    )..where((t) => t.id.equals(videoId))).getSingleOrNull();
    if (video == null) return null;
    final channel = video.channelId == null
        ? null
        : await (select(
            channels,
          )..where((t) => t.id.equals(video.channelId!))).getSingleOrNull();
    final titles =
        await (select(videoTitles)
              ..where((t) => t.videoId.equals(videoId))
              ..orderBy([(t) => OrderingTerm.desc(t.firstSeenAt)]))
            .map((r) => r.title)
            .get();
    final times =
        await (select(watchEvents)
              ..where((t) => t.videoId.equals(videoId))
              ..orderBy([(t) => OrderingTerm.desc(t.watchedAtUtc)]))
            .map((r) => r.watchedAtUtc)
            .get();
    return VideoDetail(
      video: video,
      channelName: channel?.name,
      titles: titles,
      eventTimesUtcMs: times,
    );
  }

  /// Streams every event as export rows, oldest first, in pages.
  Stream<List<HistoryItem>> exportRows({int pageSize = 5000}) async* {
    var lastId = 0;
    while (true) {
      final rows = await customSelect(
        'SELECT e.id AS eid, e.watched_at_utc AS t, e.product AS p, '
        'e.is_ad AS ad, v.id AS vid, v.youtube_video_id AS yid, '
        'v.current_title AS title, c.name AS channel '
        'FROM watch_events e '
        'LEFT JOIN videos v ON v.id = e.video_id '
        'LEFT JOIN channels c ON c.id = v.channel_id '
        'WHERE e.id > ? ORDER BY e.id LIMIT ?',
        variables: [Variable.withInt(lastId), Variable.withInt(pageSize)],
      ).get();
      if (rows.isEmpty) return;
      lastId = rows.last.read<int>('eid');
      yield [
        for (final r in rows)
          HistoryItem(
            eventId: r.read<int>('eid'),
            watchedAtUtcMs: r.read<int>('t'),
            product: Product.fromDb(r.read<String>('p')),
            isAd: r.read<int>('ad') == 1,
            videoId: r.read<int?>('vid'),
            youtubeVideoId: r.read<String?>('yid'),
            title: r.read<String?>('title'),
            channelName: r.read<String?>('channel'),
          ),
      ];
    }
  }
}
