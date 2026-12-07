import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/formatting.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/empty_state.dart';
import '../../analytics/application/analytics_providers.dart';
import '../../analytics/data/analytics_queries.dart';
import '../../analytics/domain/analytics_engine.dart';
import '../../analytics/presentation/metric_info.dart';
import '../../analytics/presentation/period_selector.dart';
import '../../classification/presentation/tags_screen.dart';
import 'topic_detail_screen.dart';

class InterestsScreen extends ConsumerStatefulWidget {
  const InterestsScreen({super.key});

  @override
  ConsumerState<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends ConsumerState<InterestsScreen> {
  String _view = 'topics';

  @override
  Widget build(BuildContext context) {
    final stats = ref.watch(libraryStatsProvider).value;
    if (stats == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (stats.isEmpty) {
      return const EmptyState(
        icon: Icons.category_outlined,
        title: 'Topics and channels',
        message:
            'See which topics and channels you watch most and how your '
            'interests change over time. Topics are assigned on this device.',
      );
    }
    final period = ref.watch(selectedPeriodProvider);
    final result = ref.watch(analyticsResultProvider(period));
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        const PeriodSelector(),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: SegmentedButton<String>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: 'topics', label: Text('Topics')),
              ButtonSegment(value: 'channels', label: Text('Channels')),
              ButtonSegment(value: 'tags', label: Text('Tags')),
            ],
            selected: {_view},
            onSelectionChanged: (v) => setState(() => _view = v.first),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: switch (result) {
            AsyncData(:final value) => switch (_view) {
              'channels' => _ChannelsView(stats: value.current),
              'tags' => const _TagsView(),
              _ => _TopicsView(result: value),
            },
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
      ],
    );
  }
}

class _TopicsView extends ConsumerWidget {
  const _TopicsView({required this.result});

  final AnalyticsResult result;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final infos = ref.watch(topicInfoProvider).value ?? const {};
    final s = result.current;
    final d = result.dynamics;
    final theme = Theme.of(context);

    void open(int id) => Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => TopicDetailScreen(topicId: id)),
    );

    Widget chips(String label, List<int> ids) => ids.isEmpty
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: theme.textTheme.labelLarge),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final id in ids.take(8))
                      ActionChip(
                        label: Text(infos[id]?.label ?? 'Topic'),
                        onPressed: () => open(id),
                      ),
                  ],
                ),
              ],
            ),
          );

    final hasDynamics = [
      d.newTopics,
      d.emerging,
      d.declining,
      d.returning,
      d.recurring,
    ].any((l) => l.isNotEmpty);

    // Group topic rows under their category.
    final byCategory = <int, List<Ranked>>{};
    for (final t in s.topics) {
      final cat = infos[t.id]?.categoryId ?? t.id;
      (byCategory[cat] ??= []).add(t);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionCard(
          title: 'How your interests changed',
          onInfo: () => showMetricInfo(
            context,
            title: MetricInfo.dynamics.title,
            body: MetricInfo.dynamics.body,
          ),
          child: hasDynamics
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    chips('New', d.newTopics),
                    chips('Growing', d.emerging),
                    chips('Fading', d.declining),
                    chips('Returning', d.returning),
                    chips('Regular', d.recurring),
                  ],
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Not enough classified watch events to describe changes '
                    'for this period.',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
        ),
        SectionCard(
          title: 'Categories',
          trailing: Chip(
            label: Text('${(s.coverage * 100).round()}% classified'),
            visualDensity: VisualDensity.compact,
          ),
          onInfo: () => showMetricInfo(
            context,
            title: MetricInfo.topics.title,
            body: MetricInfo.topics.body,
          ),
          child: Column(
            children: [
              if (s.categories.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No classified watch events in this period.'),
                ),
              for (final c in s.categories)
                ExpansionTile(
                  title: Text(infos[c.id]?.name ?? 'Category'),
                  subtitle: Text(
                    '${(c.events / s.classifiedEvents * 100).round()}% · '
                    '${formatCount(context, c.events)} watch events',
                  ),
                  trailing: infos[c.id]?.isSensitive ?? false
                      ? const Tooltip(
                          message: 'Hidden from Wrapped highlights by default',
                          child: Icon(Icons.visibility_off_outlined, size: 18),
                        )
                      : null,
                  children: [
                    for (final t in byCategory[c.id] ?? const <Ranked>[])
                      RankedBar(
                        label: infos[t.id]?.label ?? 'Topic',
                        value: formatCount(context, t.events),
                        fraction: t.events / c.events,
                        detail: countNoun(context, t.videos, 'different video'),
                        onTap: () => open(t.id),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ChannelsView extends ConsumerWidget {
  const _ChannelsView({required this.stats});

  final PeriodStats stats;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final names = ref.watch(channelNamesProvider).value ?? const {};
    final top = stats.topChannels;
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
              fraction: top.isEmpty ? 0 : c.events / top.first.events,
              detail: countNoun(context, c.videos, 'different video'),
            ),
        ],
      ),
    );
  }
}

class _TagsView extends ConsumerWidget {
  const _TagsView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final period = ref.watch(selectedPeriodProvider);
    final tags = ref.watch(topTagsProvider(period)).value ?? const <TagCount>[];
    return SectionCard(
      title: 'Top tags',
      trailing: TextButton(
        onPressed: () => Navigator.of(context)
            .push(MaterialPageRoute<void>(builder: (_) => const TagsScreen())),
        child: const Text('Manage'),
      ),
      onInfo: () => showMetricInfo(
        context,
        title: MetricInfo.tags.title,
        body: MetricInfo.tags.body,
      ),
      child: Column(
        children: [
          if (tags.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('No tags in this period.'),
            ),
          for (final t in tags)
            RankedBar(
              label: t.display,
              value: formatCount(context, t.events),
              fraction: t.events / tags.first.events,
            ),
        ],
      ),
    );
  }
}
