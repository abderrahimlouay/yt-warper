import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yt_warper/core/database/app_database.dart';
import 'package:yt_warper/core/database/database_providers.dart';
import 'package:yt_warper/features/import/application/import_controller.dart';
import 'package:yt_warper/features/import/data/takeout_files.dart';

import '../../support/synthetic_takeout.dart';

class FakeFiles implements TakeoutFilesApi {
  PickedTakeout? next;
  PlatformException? error;
  int clears = 0;

  @override
  Future<PickedTakeout?> pickTakeout() async {
    if (error != null) throw error!;
    return next;
  }

  @override
  Future<void> clearImportCache() async => clears++;

  @override
  Future<bool> exportFile(String path, String name, String mime) async => true;

  @override
  Future<bool> openYouTubeVideo(String videoId) async => true;

  @override
  Future<bool> shareImage(String path) async => true;
}

void main() {
  late Directory tmp;
  late FakeFiles files;
  late ProviderContainer container;
  late AppDatabase db;

  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('ytw_ctrl_test');
    files = FakeFiles();
    db = AppDatabase(NativeDatabase.memory());
    container = ProviderContainer(
      overrides: [
        takeoutFilesApiProvider.overrideWithValue(files),
        appDatabaseProvider.overrideWithValue(db),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await db.close();
    await tmp.delete(recursive: true);
  });

  ImportController ctrl() => container.read(importControllerProvider.notifier);
  ImportState state() => container.read(importControllerProvider);

  Future<PickedTakeout> picked(String name, String content) async {
    final f = File('${tmp.path}/$name');
    await f.writeAsString(content);
    return PickedTakeout(
      displayName: name,
      sizeBytes: content.length,
      kind: 'file',
      paths: [f.path],
      htmlHistoryEntries: 0,
    );
  }

  test('pick, preview, import, then re-import adds nothing', () async {
    files.next = await picked(
      'watch-history.json',
      jsonEncode(SyntheticTakeout().history(3000)),
    );
    await ctrl().pick();
    final preview = state() as ImportPreviewReady;
    expect(preview.preview.events, 3000);
    expect(preview.latestExistingMs, isNull);

    await ctrl().confirm();
    final done = state() as ImportFinished;
    expect(done.added, 3000);
    expect(done.cancelled, isFalse);
    expect(files.clears, greaterThan(0));

    ctrl().reset();
    await ctrl().pick();
    final again = state() as ImportPreviewReady;
    expect(again.latestExistingMs, isNotNull);
    expect(again.preview.newerThanLatest, 0);
    await ctrl().confirm();
    final second = state() as ImportFinished;
    expect(second.added, 0);
    expect(second.existing, 3000);

    final imports = await db.watchImports().first;
    expect(imports.map((i) => i.status), everyElement('completed'));
  });

  test('cancel keeps finished batches and re-import completes', () async {
    files.next = await picked(
      'watch-history.json',
      jsonEncode(SyntheticTakeout().history(5000)),
    );
    await ctrl().pick();
    final run = ctrl().confirm();
    await ctrl().cancel();
    await run;
    final stopped = state() as ImportFinished;
    expect(stopped.cancelled, isTrue);
    final imports = await db.watchImports().first;
    expect(imports.single.status, 'cancelled');

    ctrl().reset();
    await ctrl().pick();
    await ctrl().confirm();
    final done = state() as ImportFinished;
    expect(done.added + stopped.added, 5000);
  });

  test('HTML export is rejected with guidance', () async {
    files.next = await picked(
      'watch-history.html',
      '<!DOCTYPE html><html><body></body></html>',
    );
    await ctrl().pick();
    expect((state() as ImportFailed).failure, ImportFailure.htmlExport);
  });

  test('search history alone is not watch history', () async {
    final gen = SyntheticTakeout();
    files.next = await picked(
      'search-history.json',
      jsonEncode([for (var i = 0; i < 20; i++) gen.search(ms: i)]),
    );
    await ctrl().pick();
    expect((state() as ImportFailed).failure, ImportFailure.noWatchHistory);
  });

  test('a damaged file is reported as invalid', () async {
    files.next = await picked('watch-history.json', '[{"time": "2026');
    await ctrl().pick();
    expect((state() as ImportFailed).failure, ImportFailure.invalidFile);
  });

  test('cancelled picker returns to idle', () async {
    files.next = null;
    await ctrl().pick();
    expect(state(), isA<ImportIdle>());
  });

  test('platform errors map to failures', () async {
    files.error = PlatformException(code: 'too_large');
    await ctrl().pick();
    expect((state() as ImportFailed).failure, ImportFailure.tooLarge);
    files.error = PlatformException(code: 'zip_unsafe');
    await ctrl().pick();
    expect((state() as ImportFailed).failure, ImportFailure.unsafeArchive);
  });

  test('zip with only HTML history is reported as HTML export', () async {
    files.next = const PickedTakeout(
      displayName: 'takeout.zip',
      sizeBytes: 10,
      kind: 'zip',
      paths: [],
      htmlHistoryEntries: 2,
    );
    await ctrl().pick();
    expect((state() as ImportFailed).failure, ImportFailure.htmlExport);
  });
}
