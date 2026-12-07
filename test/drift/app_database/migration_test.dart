// Migration tests (docs/DATA_MODEL.md §6, TESTING_STRATEGY §5).
// Schema snapshots live in drift_schemas/; regenerate the helpers with
// `dart run drift_dev make-migrations` after every schema change.
import 'package:drift/drift.dart' hide isNull;
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yt_warper/core/database/app_database.dart';

import 'generated/schema.dart';
import 'generated/schema_v1.dart' as v1;
import 'generated/schema_v2.dart' as v2;
import 'generated/schema_v3.dart' as v3;
import 'generated/schema_v4.dart' as v4;

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verifier;

  setUpAll(() {
    verifier = SchemaVerifier(GeneratedHelper());
  });

  group('every schema upgrade produces the expected schema', () {
    const versions = GeneratedHelper.versions;
    for (final (i, fromVersion) in versions.indexed) {
      for (final toVersion in versions.skip(i + 1)) {
        test('from $fromVersion to $toVersion', () async {
          final schema = await verifier.schemaAt(fromVersion);
          final db = AppDatabase(schema.newConnection());
          await verifier.migrateAndValidate(db, toVersion);
          await db.close();
        });
      }
    }
  });

  test('v1 → v2 keeps all imported history intact', () async {
    const import = v1.ImportsData(
      id: 1,
      startedAt: 10,
      finishedAt: 20,
      sourceDisplayName: 'takeout.zip',
      sourceKind: 'zip',
      parserVersion: 'takeout-json/1',
      titlePrefix: 'Watched',
      status: 'completed',
      recordsTotal: 2,
      eventsNew: 2,
      eventsExisting: 0,
      skipped: 0,
    );
    const channel = v1.ChannelsData(
      id: 1,
      channelKey: 'h:synthetic',
      youtubeChannelId: null,
      name: 'Synthetic',
      firstSeenAt: 100,
      lastSeenAt: 200,
    );
    const video = v1.VideosData(
      id: 1,
      videoKey: 'yt:AbC_d-12345',
      youtubeVideoId: 'AbC_d-12345',
      identityConfidence: 'strong',
      channelId: 1,
      currentTitle: 'Synthetic title',
      product: 'youtube',
      lastSeenAt: 200,
    );
    const title = v1.VideoTitlesData(
      videoId: 1,
      title: 'Synthetic title',
      firstSeenAt: 100,
    );
    const events = [
      v1.WatchEventsData(
        id: 1,
        eventKey: 'k1',
        videoId: 1,
        watchedAtUtc: 100,
        rawTime: 'r1',
        product: 'youtube',
        isAd: 0,
        firstImportId: 1,
      ),
      v1.WatchEventsData(
        id: 2,
        eventKey: 'k2',
        videoId: null,
        watchedAtUtc: 200,
        rawTime: 'r2',
        product: 'youtube',
        isAd: 0,
        firstImportId: 1,
      ),
    ];
    const sources = [
      v1.EventImportSourcesData(eventId: 1, importId: 1),
      v1.EventImportSourcesData(eventId: 2, importId: 1),
    ];

    await verifier.testWithDataIntegrity(
      oldVersion: 1,
      newVersion: 2,
      createOld: v1.DatabaseAtV1.new,
      createNew: v2.DatabaseAtV2.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) {
        batch
          ..insert(oldDb.imports, import)
          ..insert(oldDb.channels, channel)
          ..insert(oldDb.videos, video)
          ..insert(oldDb.videoTitles, title)
          ..insertAll(oldDb.watchEvents, events)
          ..insertAll(oldDb.eventImportSources, sources);
      },
      validateItems: (newDb) async {
        expect(
          (await newDb.select(newDb.imports).get()).single.toJson(),
          import.toJson(),
        );
        expect(
          (await newDb.select(newDb.channels).get()).single.toJson(),
          channel.toJson(),
        );
        expect(
          (await newDb.select(newDb.videos).get()).single.toJson(),
          video.toJson(),
        );
        expect(
          (await newDb.select(newDb.videoTitles).get()).single.toJson(),
          title.toJson(),
        );
        expect(
          (await newDb.select(newDb.watchEvents).get()).map((e) => e.toJson()),
          events.map((e) => e.toJson()),
        );
        expect((await newDb.select(newDb.eventImportSources).get()).length, 2);
        // The views work on migrated data.
        final topics = await newDb
            .customSelect('SELECT * FROM effective_video_topics')
            .get();
        expect(topics.single.read<int>('video_id'), 1);
        expect(topics.single.read<int?>('topic_id'), isNull);
      },
    );
  });

  test('v3 → v4 keeps imported models and adds empty test columns', () async {
    const model = v3.LocalModelsData(
      id: 1,
      kind: 'embedding',
      runtime: 'litert-lm',
      displayName: 'Synthetic model',
      filePath: '/data/models/model-1.litertlm',
      sizeBytes: 1000,
      sha256: 'ab',
      recognizedAs: null,
      license: null,
      licenseAcknowledged: 0,
      status: 'compatible',
      enabled: 1,
      outputDims: 256,
      lastError: null,
      loadMs: 1300,
      importedAt: 5,
    );
    await verifier.testWithDataIntegrity(
      oldVersion: 3,
      newVersion: 4,
      createOld: v3.DatabaseAtV3.new,
      createNew: v4.DatabaseAtV4.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) => batch.insert(oldDb.localModels, model),
      validateItems: (newDb) async {
        final row = (await newDb.select(newDb.localModels).get()).single;
        expect(row.displayName, 'Synthetic model');
        expect(row.enabled, 1);
        expect(row.loadMs, 1300);
        expect(row.benchMs, isNull);
        expect(row.testCorrect, isNull);
      },
    );
  });
}
