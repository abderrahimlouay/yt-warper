import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yt_warper/app/app.dart';
import 'package:yt_warper/app/theme.dart';
import 'package:yt_warper/core/database/app_database.dart';
import 'package:yt_warper/core/database/database_providers.dart';
import 'package:yt_warper/features/ai/application/ai_service.dart';
import 'package:yt_warper/features/analytics/application/analytics_providers.dart';
import 'package:yt_warper/features/analytics/data/analytics_queries.dart';
import 'package:yt_warper/features/analytics/domain/analytics_engine.dart';
import 'package:yt_warper/features/analytics/domain/local_clock.dart';
import 'package:yt_warper/features/analytics/domain/period.dart';
import 'package:yt_warper/features/classification/application/classification_service.dart';
import 'package:yt_warper/features/settings/data/privacy_status_source.dart';
import 'package:yt_warper/features/settings/domain/privacy_status.dart';

class _FakePrivacySource implements PrivacyStatusSource {
  const _FakePrivacySource(this.status);

  final PrivacyStatus status;

  @override
  Future<PrivacyStatus> load() async => status;
}

/// Topic detection is covered by classification tests; UI tests skip it.
class _IdleRunner extends ClassificationRunner {
  @override
  Future<void> run({bool force = false}) async {}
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

final _lastEvent = DateTime(2026, 6, 30, 20);

final _someStats = LibraryStats(
  youtubeEvents: 1234,
  musicEvents: 56,
  adEvents: 7,
  unavailableVideoEvents: 8,
  distinctVideos: 900,
  distinctChannels: 120,
  earliestMs: DateTime(2026, 1, 2).millisecondsSinceEpoch,
  latestMs: _lastEvent.millisecondsSinceEpoch,
);

/// 1,234 synthetic events in 2026 (topic 1 = AI, in category 10).
final AnalyticsFacts _facts = AnalyticsFacts.fromRows([
  for (var i = 0; i < 1234; i++)
    (
      utcMs: _lastEvent.millisecondsSinceEpoch - i * 3 * 3600 * 1000,
      video: i % 900,
      channel: i % 120,
      topic: i.isEven ? 1 : null,
      category: i.isEven ? 10 : null,
    ),
]);

const _topics = {
  1: TopicInfo(
    id: 1,
    slug: 'technology/artificial-intelligence',
    name: 'Artificial Intelligence',
    level: 'topic',
    categoryId: 10,
    categoryName: 'Technology',
    isSensitive: false,
  ),
  10: TopicInfo(
    id: 10,
    slug: 'technology',
    name: 'Technology',
    level: 'category',
    categoryId: 10,
    categoryName: 'Technology',
    isSensitive: false,
  ),
};

/// UI tests use fixed data; database behaviour is covered elsewhere.
Widget _app({
  PrivacyStatus status = _releaseStatus,
  LibraryStats? stats,
}) => ProviderScope(
  overrides: [
    privacyStatusSourceProvider.overrideWithValue(_FakePrivacySource(status)),
    libraryStatsProvider.overrideWith(
      (ref) => Stream.value(stats ?? _emptyStats),
    ),
    importsProvider.overrideWith((ref) => Stream.value(const <ImportRow>[])),
    settingsProvider.overrideWith((ref) => Stream.value(const StatsSettings())),
    classificationRunnerProvider.overrideWith(_IdleRunner.new),
    appDatabaseProvider.overrideWith((ref) {
      final db = AppDatabase(NativeDatabase.memory());
      ref.onDispose(db.close);
      return db;
    }),
    analyticsRevisionProvider.overrideWith((ref) => Stream.value(1)),
    topicInfoProvider.overrideWith((ref) async => _topics),
    channelNamesProvider.overrideWith(
      (ref) async => {for (var i = 0; i < 120; i++) i: 'Channel $i'},
    ),
    analyticsFactsProvider.overrideWith((ref) async => _facts),
    analyticsResultProvider.overrideWith(
      (ref, period) async =>
          const AnalyticsEngine(DeviceClock()).compute(_facts, period),
    ),
    topTagsProvider.overrideWith((ref, period) async => const <TagCount>[]),
    modelsProvider.overrideWith((ref) => Stream.value(const <LocalModelRow>[])),
  ],
  child: const YtWarperApp(),
);

void main() {
  testWidgets('shows the four destinations and starts on Overview', (
    tester,
  ) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();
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
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.history_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Your watch events will appear here'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.auto_awesome_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Your recap'), findsOneWidget);
  });

  Future<void> openSettingsPrivacy(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Stored only on this device'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
  }

  testWidgets('settings shows no internet permission and backup disabled', (
    tester,
  ) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();
    await openSettingsPrivacy(tester);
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
    await tester.pumpAndSettle();
    await openSettingsPrivacy(tester);
    expect(find.text('Network permission present'), findsOneWidget);
    expect(find.text('Backup enabled'), findsOneWidget);
  });

  testWidgets('settings offers statistics preferences', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Include YouTube Music'), findsOneWidget);
    expect(find.text('Show personal topics in Wrapped'), findsOneWidget);
  });

  testWidgets('overview shows the dashboard for the latest year', (
    tester,
  ) async {
    await tester.pumpWidget(_app(stats: _someStats));
    await tester.pumpAndSettle();
    expect(find.text('2026'), findsOneWidget);
    expect(find.text('1,234'), findsOneWidget);
    expect(find.text('Watch events'), findsOneWidget);
    expect(find.text('Different videos'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Top topics'), 300);
    expect(find.text('50% classified'), findsOneWidget);
  });

  testWidgets('metric tiles explain themselves', (tester) async {
    await tester.pumpWidget(_app(stats: _someStats));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Watch events'));
    await tester.pumpAndSettle();
    expect(find.textContaining('does not say how long'), findsOneWidget);
  });

  testWidgets('empty overview offers the import', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Import watch history'));
    await tester.pumpAndSettle();
    expect(find.text('Choose file'), findsOneWidget);
    expect(find.textContaining('takeout.google.com'), findsWidgets);
  });

  testWidgets('wrapped lists years and plays a story', (tester) async {
    await tester.pumpWidget(_app(stats: _someStats));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.auto_awesome_outlined));
    await tester.pumpAndSettle();
    expect(find.text('All time'), findsOneWidget);
    await tester.tap(find.text('2026'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('watch events'), findsOneWidget);
    expect(find.byTooltip('Share this card'), findsOneWidget);
    await tester.tapAt(const Offset(700, 400));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Your most-watched channels'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
  });

  testWidgets('no screen mentions watch time', (tester) async {
    await tester.pumpWidget(_app(stats: _someStats));
    await tester.pumpAndSettle();
    final texts = <String>[];
    void collect() => texts.addAll(
      tester
          .widgetList<Text>(find.byType(Text, skipOffstage: false))
          .map((t) => (t.data ?? '').toLowerCase()),
    );
    collect();
    for (final icon in [
      Icons.history_outlined,
      Icons.category_outlined,
      Icons.auto_awesome_outlined,
    ]) {
      await tester.tap(find.byIcon(icon));
      await tester.pumpAndSettle();
      collect();
    }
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
    expect(const YearPeriod(2026).previous, const YearPeriod(2025));
  });
}
