import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yt_warper/app/app.dart';
import 'package:yt_warper/app/theme.dart';
import 'package:yt_warper/core/database/app_database.dart';
import 'package:yt_warper/core/database/database_providers.dart';
import 'package:yt_warper/features/settings/data/privacy_status_source.dart';
import 'package:yt_warper/features/settings/domain/privacy_status.dart';

class _FakePrivacySource implements PrivacyStatusSource {
  const _FakePrivacySource(this.status);

  final PrivacyStatus status;

  @override
  Future<PrivacyStatus> load() async => status;
}

const _releaseStatus = PrivacyStatus(
  requestedPermissions: [],
  allowBackup: false,
  debuggable: false,
);

const _emptyStats = LibraryStats(
  youtubeEvents: 0,
  musicEvents: 0,
  adEvents: 0,
  unavailableVideoEvents: 0,
  distinctVideos: 0,
  distinctChannels: 0,
  earliestMs: null,
  latestMs: null,
);

const _someStats = LibraryStats(
  youtubeEvents: 1234,
  musicEvents: 56,
  adEvents: 7,
  unavailableVideoEvents: 8,
  distinctVideos: 900,
  distinctChannels: 120,
  earliestMs: 1767225600000,
  latestMs: 1798675200000,
);

/// UI tests use fixed streams; database behaviour is covered by
/// test/features/import/import_pipeline_test.dart.
Widget _app({
  PrivacyStatus status = _releaseStatus,
  LibraryStats stats = _emptyStats,
}) => ProviderScope(
  overrides: [
    privacyStatusSourceProvider.overrideWithValue(_FakePrivacySource(status)),
    libraryStatsProvider.overrideWith((ref) => Stream.value(stats)),
    importsProvider.overrideWith((ref) => Stream.value(const <ImportRow>[])),
    appDatabaseProvider.overrideWith((ref) {
      final db = AppDatabase(NativeDatabase.memory());
      ref.onDispose(db.close);
      return db;
    }),
  ],
  child: const YtWarperApp(),
);

void main() {
  testWidgets('shows the four destinations and starts on Overview', (
    tester,
  ) async {
    await tester.pumpWidget(_app());
    await tester.pump();
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(4));
    for (final label in ['Overview', 'History', 'Interests', 'Wrapped']) {
      expect(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text(label),
        ),
        findsOneWidget,
      );
    }
    expect(find.text('No viewing history yet'), findsOneWidget);
  });

  testWidgets('switches destinations', (tester) async {
    await tester.pumpWidget(_app());
    await tester.tap(find.byIcon(Icons.history_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Your watch events will appear here'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.auto_awesome_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Your recap'), findsOneWidget);
  });

  testWidgets('settings shows no internet permission and backup disabled', (
    tester,
  ) async {
    await tester.pumpWidget(_app());
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('No internet permission'), findsOneWidget);
    expect(find.text('Backup disabled'), findsOneWidget);
  });

  testWidgets('settings flags a non-debug build that has network access', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        status: const PrivacyStatus(
          requestedPermissions: ['android.permission.INTERNET'],
          allowBackup: true,
          debuggable: false,
        ),
      ),
    );
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Network permission present'), findsOneWidget);
    expect(find.text('Backup enabled'), findsOneWidget);
  });

  testWidgets('overview shows library counts with honest labels', (
    tester,
  ) async {
    await tester.pumpWidget(_app(stats: _someStats));
    await tester.pumpAndSettle();
    expect(find.text('1,234'), findsOneWidget);
    expect(find.text('Watch events (YouTube)'), findsOneWidget);
    expect(find.text('Different videos'), findsOneWidget);
    expect(find.textContaining('does not tell how long'), findsOneWidget);
    expect(find.text('Import a newer export'), findsOneWidget);
  });

  testWidgets('empty overview offers the import', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Import watch history'));
    await tester.pumpAndSettle();
    expect(find.text('Choose file'), findsOneWidget);
    expect(find.textContaining('takeout.google.com'), findsWidgets);
  });

  testWidgets('no screen mentions watch time', (tester) async {
    await tester.pumpWidget(_app(stats: _someStats));
    for (final icon in [
      Icons.history_outlined,
      Icons.category_outlined,
      Icons.auto_awesome_outlined,
    ]) {
      await tester.tap(find.byIcon(icon));
      await tester.pumpAndSettle();
    }
    final texts = tester
        .widgetList<Text>(find.byType(Text, skipOffstage: false))
        .map((t) => (t.data ?? '').toLowerCase());
    for (final forbidden in ['hours watched', 'time watched', 'watch time']) {
      expect(texts.where((t) => t.contains(forbidden)), isEmpty);
    }
  });

  test('theme builds Material 3 schemes for both brightnesses', () {
    expect(
      buildAppTheme(Brightness.dark).colorScheme.brightness,
      Brightness.dark,
    );
    expect(buildAppTheme(Brightness.light).useMaterial3, isTrue);
  });
}
