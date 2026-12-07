import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/formatting.dart';
import '../../../core/widgets/charts.dart';
import '../../analytics/application/analytics_providers.dart';
import '../../analytics/domain/analytics_engine.dart';
import '../../analytics/domain/local_clock.dart';

/// All-time monthly watch events and top channels for one topic node
/// (a category includes its topics).
typedef TopicHistory = ({
  List<({DateTime month, int count})> months,
  List<Ranked> channels,
  int events,
  int videos,
});

TopicHistory topicHistory(
  AnalyticsFacts f,
  int topicId, {
  required bool isCategory,
  LocalClock clock = const DeviceClock(),
}) {
  final months = <int, int>{};
  final channelEvents = <int, int>{};
  final channelVideos = <int, Set<int>>{};
  final videos = <int>{};
  var events = 0;
  for (var i = 0; i < f.length; i++) {
    final match = isCategory ? f.category[i] == topicId : f.topic[i] == topicId;
    if (!match) continue;
    events++;
    final local = clock.toLocal(f.utcMs[i]);
    final key = local.year * 12 + local.month - 1;
    months.update(key, (n) => n + 1, ifAbsent: () => 1);
    final c = f.channel[i];
    final v = f.video[i];
    if (v >= 0) videos.add(v);
    if (c >= 0) {
      channelEvents.update(c, (n) => n + 1, ifAbsent: () => 1);
      if (v >= 0) (channelVideos[c] ??= {}).add(v);
    }
  }
  final series = <({DateTime month, int count})>[];
  if (months.isNotEmpty) {
    final keys = months.keys.toList()..sort();
    for (var k = keys.first; k <= keys.last; k++) {
      series.add((month: DateTime(k ~/ 12, k % 12 + 1), count: months[k] ?? 0));
    }
  }
  final channels = [
    for (final MapEntry(:key, :value) in channelEvents.entries)
      (id: key, events: value, videos: channelVideos[key]?.length ?? 0),
  ]..sort((a, b) => b.events.compareTo(a.events));
  return (
    months: series,
    channels: channels.take(10).toList(),
    events: events,
    videos: videos.length,
  );
}

class TopicDetailScreen extends ConsumerWidget {
  const TopicDetailScreen({required this.topicId, super.key});

  final int topicId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final info = ref.watch(topicInfoProvider).value?[topicId];
    final facts = ref.watch(analyticsFactsProvider).value;
    final names = ref.watch(channelNamesProvider).value ?? const {};
    final theme = Theme.of(context);
    if (info == null || facts == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final h = topicHistory(facts, topicId, isCategory: info.isCategory);
    final loc = MaterialLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(info.label)),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            child: Text(
              '${info.isCategory ? 'Category' : info.categoryName} · '
              '${formatCount(context, h.events)} watch events · '
              '${formatCount(context, h.videos)} different videos (all time)',
              style: theme.textTheme.bodyMedium,
            ),
          ),
          if (info.isSensitive)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                'This topic can be personal, so it is hidden from Wrapped '
                'highlights unless you allow it in Settings.',
                style: theme.textTheme.bodySmall,
              ),
            ),
          SectionCard(
            title: 'Watch events per month',
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: BarChart(
                values: [for (final m in h.months) m.count],
                labels: {
                  for (var i = 0; i < h.months.length; i++)
                    if (h.months[i].month.month == 1 || i == 0)
                      i: loc.formatMonthYear(h.months[i].month).split(' ').last,
                },
                semanticsLabel:
                    'Monthly watch events for ${info.label}: '
                    '${h.events} in total over ${h.months.length} months.',
              ),
            ),
          ),
          SectionCard(
            title: 'Channels',
            child: Column(
              children: [
                for (final c in h.channels)
                  RankedBar(
                    label: names[c.id] ?? 'Unknown channel',
                    value: formatCount(context, c.events),
                    fraction: c.events / h.channels.first.events,
                    detail: countNoun(context, c.videos, 'different video'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
