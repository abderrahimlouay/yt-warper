import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/formatting.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/empty_state.dart';
import '../../analytics/application/analytics_providers.dart';
import '../../analytics/domain/analytics_engine.dart';
import '../../analytics/domain/period.dart';
import '../../analytics/presentation/metric_info.dart';
import '../../analytics/presentation/period_selector.dart';
import '../../classification/application/classification_service.dart';
import '../../import/presentation/import_screen.dart';

void openImport(BuildContext context) =>
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const ImportScreen()));

class OverviewScreen extends ConsumerWidget {
  const OverviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(libraryStatsProvider);
    return stats.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => const EmptyState(
        icon: Icons.error_outline,
        title: 'Your library could not be opened',
        message:
            'Restart the app. If this keeps happening, use Settings → '
            'Delete all data.',
      ),
      data: (s) => s.isEmpty ? const _Empty() : const _Dashboard(),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Flexible(
          child: EmptyState(
            icon: Icons.upload_file_outlined,
            title: 'No viewing history yet',
            message:
                'Import your Google Takeout watch history to see your '
                'statistics. Everything stays on this device.',
          ),
        ),
        FilledButton.icon(
          onPressed: () => openImport(context),
          icon: const Icon(Icons.upload_file),
          label: const Text('Import watch history'),
        ),
        const SizedBox(height: 32),
      ],
    );
  }
}

class _Dashboard extends ConsumerWidget {
  const _Dashboard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final period = ref.watch(selectedPeriodProvider);
    final result = ref.watch(analyticsResultProvider(period));
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        const PeriodSelector(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: switch (result) {
            AsyncData(:final value) => _Content(result: value),
            AsyncError() => const Padding(
              padding: EdgeInsets.all(32),
              child: Text('Statistics could not be computed.'),
            ),
            _ => const Padding(
              padding: EdgeInsets.all(48),
              child: Center(child: CircularProgressIndicator()),
            ),
          },
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: OutlinedButton.icon(
            onPressed: () => openImport(context),
            icon: const Icon(Icons.upload_file),
            label: const Text('Import a newer export'),
          ),
        ),
      ],
    );
  }
}

String _delta(int current, int? previous) {
  if (previous == null) return '';
  if (previous == 0) return current == 0 ? '' : 'new';
  final pct = ((current - previous) / previous * 100).round();
  return pct == 0 ? '±0%' : (pct > 0 ? '+$pct%' : '$pct%');
}

bool _inProgress(Period p) {
  if (p is AllTimePeriod) return false;
  final (y, m, d) = p.end;
  return DateTime.now().isBefore(DateTime(y, m, d));
}

class _Content extends ConsumerWidget {
  const _Content({required this.result});

  final AnalyticsResult result;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = result.current;
    final prev = result.previous;
    final theme = Theme.of(context);
    String n(int v) => formatCount(context, v);

    if (s.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 32),
        child: EmptyState(
          icon: Icons.event_busy,
          title: 'No watch events in this period',
          message: 'Choose another month or year.',
        ),
      );
    }

    Widget tile(
      String label,
      int value,
      int? previous,
      ({String title, String body}) info, {
      String? extra,
    }) {
      final delta = _delta(value, previous);
      return Expanded(
        child: Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () =>
                showMetricInfo(context, title: info.title, body: info.body),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(n(value), style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (delta.isNotEmpty || extra != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      [
                        ?extra,
                        if (delta.isNotEmpty) '$delta vs before',
                      ].join(' · '),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_inProgress(result.period))
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 4),
            child: Text(
              'This period is still in progress; numbers are so far.',
              style: theme.textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ),
        Row(
          children: [
            tile(
              'Watch events',
              s.events,
              prev?.events,
              MetricInfo.watchEvents,
            ),
            tile(
              'Different videos',
              s.distinctVideos,
              prev?.distinctVideos,
              MetricInfo.videos,
            ),
          ],
        ),
        Row(
          children: [
            tile(
              'Channels',
              s.distinctChannels,
              prev?.distinctChannels,
              MetricInfo.channels,
            ),
            tile(
              'Active days',
              s.activeDays,
              prev?.activeDays,
              MetricInfo.activeDays,
              extra:
                  'longest streak ${countNoun(context, s.longestStreak, 'day')}',
            ),
          ],
        ),
        _ActivityCard(stats: s),
        _RhythmCard(stats: s),
        _TopChannelsCard(stats: s),
        _TopicsCard(stats: s),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Text(
            'A watch event is one entry in your YouTube history. It does not '
            'tell how long you watched. Ads are not counted.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({required this.stats});

  final PeriodStats stats;

  @override
  Widget build(BuildContext context) {
    final loc = MaterialLocalizations.of(context);
    final series = stats.series;
    final labels = <int, String>{};
    for (var i = 0; i < series.length; i++) {
      final d = series[i].start;
      if (stats.dailySeries) {
        if (const {1, 8, 15, 22, 29}.contains(d.day)) labels[i] = '${d.day}';
      } else if (series.length <= 12) {
        labels[i] = loc.formatMonthYear(d).substring(0, 1);
      } else if (d.month == 1) {
        labels[i] = '${d.year}';
      }
    }
    var busiest = 0;
    for (var i = 1; i < series.length; i++) {
      if (series[i].count > series[busiest].count) busiest = i;
    }
    final busiestLabel = series.isEmpty
        ? ''
        : stats.dailySeries
        ? loc.formatShortDate(series[busiest].start)
        : loc.formatMonthYear(series[busiest].start);
    return SectionCard(
      title: 'Activity',
      onInfo: () => showMetricInfo(
        context,
        title: MetricInfo.activity.title,
        body: MetricInfo.activity.body,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BarChart(
              values: [for (final b in series) b.count],
              labels: labels,
              highlightIndex: series.isEmpty ? null : busiest,
              semanticsLabel:
                  'Watch events per ${stats.dailySeries ? 'day' : 'month'}. '
                  'Busiest: $busiestLabel with ${series.isEmpty ? 0 : series[busiest].count}.',
            ),
            const SizedBox(height: 8),
            if (series.isNotEmpty)
              Text(
                'Busiest ${stats.dailySeries ? 'day' : 'month'}: $busiestLabel '
                '(${formatCount(context, series[busiest].count)} watch events)',
                style: Theme.of(context).textTheme.bodySmall,
              ),
          ],
        ),
      ),
    );
  }
}

class _RhythmCard extends StatefulWidget {
  const _RhythmCard({required this.stats});

  final PeriodStats stats;

  @override
  State<_RhythmCard> createState() => _RhythmCardState();
}

class _RhythmCardState extends State<_RhythmCard> {
  bool _hours = true;

  static const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    final s = widget.stats;
    final values = _hours ? s.byHour : s.byWeekday;
    final labels = _hours
        ? {0: '0h', 6: '6h', 12: '12h', 18: '18h', 23: '23h'}
        : {for (var i = 0; i < 7; i++) i: _days[i]};
    final peak = _hours ? s.busiestHour : (s.busiestWeekday ?? 1) - 1;
    final peakLabel = _hours
        ? (s.busiestHour == null
              ? '–'
              : '${s.busiestHour}:00–${s.busiestHour}:59')
        : (s.busiestWeekday == null ? '–' : _days[s.busiestWeekday! - 1]);
    return SectionCard(
      title: 'Your rhythm',
      onInfo: () => showMetricInfo(
        context,
        title: MetricInfo.rhythm.title,
        body: MetricInfo.rhythm.body,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SegmentedButton<bool>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: true, label: Text('Hour')),
                ButtonSegment(value: false, label: Text('Weekday')),
              ],
              selected: {_hours},
              onSelectionChanged: (v) => setState(() => _hours = v.first),
            ),
            const SizedBox(height: 12),
            BarChart(
              values: values,
              labels: labels,
              highlightIndex: peak,
              height: 110,
              semanticsLabel:
                  'Watch events by ${_hours ? 'hour of day' : 'weekday'}. '
                  'Most active: $peakLabel.',
            ),
            const SizedBox(height: 8),
            Text(
              'Most active: $peakLabel',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _TopChannelsCard extends ConsumerWidget {
  const _TopChannelsCard({required this.stats});

  final PeriodStats stats;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final names = ref.watch(channelNamesProvider).value ?? const {};
    final top = stats.topChannels.take(5).toList();
    final max = top.isEmpty ? 1 : top.first.events;
    return SectionCard(
      title: 'Top channels',
      onInfo: () => showMetricInfo(
        context,
        title: MetricInfo.topChannels.title,
        body: MetricInfo.topChannels.body,
      ),
      child: Column(
        children: [
          for (final c in top)
            RankedBar(
              label: names[c.id] ?? 'Unknown channel',
              value: formatCount(context, c.events),
              fraction: c.events / max,
              detail: countNoun(context, c.videos, 'different video'),
            ),
        ],
      ),
    );
  }
}

class _TopicsCard extends ConsumerWidget {
  const _TopicsCard({required this.stats});

  final PeriodStats stats;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final infos = ref.watch(topicInfoProvider).value ?? const {};
    final running = ref.watch(classificationRunnerProvider).running;
    final theme = Theme.of(context);
    final coverage = (stats.coverage * 100).round();
    final top = stats.topics.take(5).toList();
    return SectionCard(
      title: 'Top topics',
      trailing: Chip(
        label: Text('$coverage% classified'),
        visualDensity: VisualDensity.compact,
      ),
      onInfo: () => showMetricInfo(
        context,
        title: MetricInfo.topics.title,
        body: MetricInfo.topics.body,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (running)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: LinearProgressIndicator(),
            ),
          if (top.isEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                running
                    ? 'Detecting topics…'
                    : 'No topics yet. Topics come from video titles and '
                          'channel names; you can also set them on any video.',
                style: theme.textTheme.bodyMedium,
              ),
            ),
          if (coverage < 30 && top.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Few videos have a topic, so these shares are uncertain.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ),
          for (final t in top)
            RankedBar(
              label: infos[t.id]?.label ?? 'Topic',
              value: '${(t.events / stats.classifiedEvents * 100).round()}%',
              fraction: t.events / top.first.events,
              detail:
                  '${formatCount(context, t.events)} of '
                  '${formatCount(context, stats.classifiedEvents)} classified '
                  'watch events',
            ),
        ],
      ),
    );
  }
}
