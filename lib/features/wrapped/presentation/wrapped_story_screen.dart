import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/formatting.dart';
import '../../../core/platform_accessibility.dart';
import '../../../core/widgets/charts.dart';
import '../../analytics/application/analytics_providers.dart';
import '../../analytics/domain/period.dart';
import '../../analytics/presentation/period_selector.dart';
import '../../import/data/takeout_files.dart';
import '../domain/wrapped_builder.dart';
import 'ai_summary_sheet.dart';

/// Curated palettes (UI_UX_SPEC §2): dark enough for white text (WCAG AA).
const List<(Color, Color)> wrappedPalettes = [
  (Color(0xFF2B0A5E), Color(0xFF6A1B9A)),
  (Color(0xFF7A1010), Color(0xFFB3401A)),
  (Color(0xFF06315C), Color(0xFF0A6E8A)),
  (Color(0xFF143D2B), Color(0xFF2E7D52)),
  (Color(0xFF3B1F4F), Color(0xFF8E3B6E)),
  (Color(0xFF1F2A44), Color(0xFF3E5C8A)),
  (Color(0xFF4A2B0F), Color(0xFF9A5B13)),
  (Color(0xFF242424), Color(0xFF4A4A4A)),
];

final wrappedCardsProvider = FutureProvider.autoDispose
    .family<List<WrappedCard>?, Period>((ref, period) async {
      final result = await ref.watch(analyticsResultProvider(period).future);
      final topics = await ref.watch(topicInfoProvider.future);
      final channels = await ref.watch(channelNamesProvider.future);
      final settings = ref.watch(settingsProvider).value;
      return WrappedBuilder.build(
        result: result,
        topics: topics,
        channelNames: channels,
        showSensitive: settings?.showSensitiveInWrapped ?? false,
      );
    });

class WrappedStoryScreen extends ConsumerStatefulWidget {
  const WrappedStoryScreen({required this.period, super.key});

  final Period period;

  @override
  ConsumerState<WrappedStoryScreen> createState() => _WrappedStoryScreenState();
}

class _WrappedStoryScreenState extends ConsumerState<WrappedStoryScreen> {
  /// User override of the automatic layout choice.
  bool? _asList;

  @override
  Widget build(BuildContext context) {
    final period = widget.period;
    final cards = ref.watch(wrappedCardsProvider(period));
    final screenReader = ref.watch(screenReaderProvider).value ?? false;
    final asList = _asList ?? screenReader;
    final label = periodLabel(context, period);
    return switch (cards) {
      AsyncData(value: final list?) =>
        asList
            ? _AccessibleList(
                cards: list,
                periodLabel: label,
                onPlay: () => setState(() => _asList = false),
              )
            : _Story(
                cards: list,
                periodLabel: label,
                onList: () => setState(() => _asList = true),
              ),
      AsyncData() => Scaffold(
        appBar: AppBar(title: Text(label)),
        body: const Padding(
          padding: EdgeInsets.all(32),
          child: Text(
            'There are fewer than ${WrappedBuilder.minEvents} watch events in '
            'this period, which is not enough for a recap. Try a longer '
            'period.',
          ),
        ),
      ),
      AsyncError() => Scaffold(
        appBar: AppBar(title: Text(label)),
        body: const Center(child: Text('The recap could not be created.')),
      ),
      _ => const Scaffold(body: Center(child: CircularProgressIndicator())),
    };
  }
}

/// List alternative to the story for screen reader users (UI_UX_SPEC §8).
class _AccessibleList extends ConsumerWidget {
  const _AccessibleList({
    required this.cards,
    required this.periodLabel,
    required this.onPlay,
  });

  final List<WrappedCard> cards;
  final String periodLabel;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(
      title: Text('Wrapped: $periodLabel'),
      actions: [
        if (ref.watch(llmEnabledProvider))
          IconButton(
            tooltip: 'AI summary',
            icon: const Icon(Icons.auto_awesome_outlined),
            onPressed: () => showAiSummary(context, cards, periodLabel),
          ),
        TextButton.icon(
          onPressed: onPlay,
          icon: const Icon(Icons.play_arrow),
          label: const Text('Play as story'),
        ),
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.all(12),
      children: [
        for (var i = 0; i < cards.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: AspectRatio(
              aspectRatio: 9 / 14,
              child: WrappedCardView(
                card: cards[i],
                palette: wrappedPalettes[i % wrappedPalettes.length],
                periodLabel: periodLabel,
                animate: false,
              ),
            ),
          ),
      ],
    ),
  );
}

class _Story extends ConsumerStatefulWidget {
  const _Story({
    required this.cards,
    required this.periodLabel,
    required this.onList,
  });

  final List<WrappedCard> cards;
  final String periodLabel;
  final VoidCallback onList;

  @override
  ConsumerState<_Story> createState() => _StoryState();
}

class _StoryState extends ConsumerState<_Story>
    with SingleTickerProviderStateMixin {
  static const _cardDuration = Duration(seconds: 6);
  late final AnimationController _progress = AnimationController(
    vsync: this,
    duration: _cardDuration,
  )..addStatusListener(_onStatus);
  int _index = 0;
  final _captureKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _progress.forward();
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  void _onStatus(AnimationStatus s) {
    if (s == AnimationStatus.completed) _go(1);
  }

  void _go(int delta) {
    final next = _index + delta;
    if (next < 0) {
      _progress.forward(from: 0);
      return;
    }
    if (next >= widget.cards.length) {
      _progress.stop();
      _progress.value = 1;
      return;
    }
    setState(() => _index = next);
    _progress.forward(from: 0);
  }

  Future<void> _share() async {
    _progress.stop();
    final boundary =
        _captureKey.currentContext?.findRenderObject()
            as RenderRepaintBoundary?;
    if (boundary == null) return;
    final image = await boundary.toImage(pixelRatio: 3);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    if (data == null || !mounted) return;
    final bytes = data.buffer.asUint8List();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Share this card?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(child: Image.memory(bytes)),
            const SizedBox(height: 12),
            const Text(
              'Exactly this image is passed to the app you choose. Nothing '
              'else from your history is shared.',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Share'),
          ),
        ],
      ),
    );
    if (ok ?? false) {
      final dir = Directory('${(await getTemporaryDirectory()).path}/share');
      await dir.create(recursive: true);
      final file = File('${dir.path}/yt-warper-wrapped.png');
      await file.writeAsBytes(bytes);
      await ref.read(takeoutFilesApiProvider).shareImage(file.path);
    }
    if (mounted) _progress.forward();
  }

  Future<void> _summary() async {
    _progress.stop();
    await showAiSummary(context, widget.cards, widget.periodLabel);
    if (mounted) _progress.forward();
  }

  Future<void> _about() async {
    _progress.stop();
    final card = widget.cards[_index];
    await showMetricInfo(context, title: card.aboutTitle, body: card.aboutBody);
    if (mounted) _progress.forward();
  }

  @override
  Widget build(BuildContext context) {
    final card = widget.cards[_index];
    final palette = wrappedPalettes[_index % wrappedPalettes.length];
    return Scaffold(
      backgroundColor: palette.$1,
      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: (d) {
            final width = context.size?.width ?? 1;
            _go(d.localPosition.dx < width / 3 ? -1 : 1);
          },
          onLongPressStart: (_) => _progress.stop(),
          onLongPressEnd: (_) => _progress.forward(),
          onVerticalDragEnd: (d) {
            if ((d.primaryVelocity ?? 0) > 300) Navigator.of(context).pop();
          },
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                child: AnimatedBuilder(
                  animation: _progress,
                  builder: (context, _) => Row(
                    children: [
                      for (var i = 0; i < widget.cards.length; i++)
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: LinearProgressIndicator(
                              value: i < _index
                                  ? 1
                                  : i == _index
                                  ? _progress.value
                                  : 0,
                              minHeight: 3,
                              color: Colors.white,
                              backgroundColor: Colors.white24,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  const SizedBox(width: 8),
                  Text(
                    widget.periodLabel,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Show as a list',
                    color: Colors.white,
                    icon: const Icon(Icons.view_agenda_outlined),
                    onPressed: widget.onList,
                  ),
                  if (ref.watch(llmEnabledProvider))
                    IconButton(
                      tooltip: 'AI summary',
                      color: Colors.white,
                      icon: const Icon(Icons.auto_awesome_outlined),
                      onPressed: _summary,
                    ),
                  IconButton(
                    tooltip: 'About this card',
                    color: Colors.white,
                    icon: const Icon(Icons.info_outline),
                    onPressed: _about,
                  ),
                  IconButton(
                    tooltip: 'Share this card',
                    color: Colors.white,
                    icon: const Icon(Icons.ios_share),
                    onPressed: _share,
                  ),
                  IconButton(
                    tooltip: 'Close',
                    color: Colors.white,
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
                  child: SizedBox.expand(
                    child: RepaintBoundary(
                      key: _captureKey,
                      child: WrappedCardView(
                        key: ValueKey(_index),
                        card: card,
                        palette: palette,
                        periodLabel: widget.periodLabel,
                        animate: !MediaQuery.disableAnimationsOf(context),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One recap card. Pure presentation of a [WrappedCard].
class WrappedCardView extends StatelessWidget {
  const WrappedCardView({
    required this.card,
    required this.palette,
    required this.periodLabel,
    required this.animate,
    super.key,
  });

  final WrappedCard card;
  final (Color, Color) palette;
  final String periodLabel;
  final bool animate;

  static const _days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = MaterialLocalizations.of(context);
    const white = Colors.white;
    final big = theme.textTheme.displayMedium!.copyWith(
      color: white,
      fontWeight: FontWeight.w700,
    );
    final title = theme.textTheme.headlineSmall!.copyWith(color: white);
    final body = theme.textTheme.titleMedium!.copyWith(color: Colors.white70);
    final item = theme.textTheme.titleLarge!.copyWith(color: white);
    String n(int v) => formatCount(context, v);

    Widget count(int value, TextStyle style) => animate
        ? TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: value.toDouble()),
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOutCubic,
            builder: (context, v, _) => Text(n(v.round()), style: style),
          )
        : Text(n(value), style: style);

    List<Widget> numbered(List<String> lines) => [
      for (var i = 0; i < lines.length; i++)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Text(
            '${i + 1}. ${lines[i]}',
            style: item,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
    ];

    final List<Widget> content = switch (card) {
      NumbersCard(
        :final events,
        :final videos,
        :final channels,
        :final activeDays,
        :final longestStreak,
      ) =>
        [
          Text('$periodLabel in numbers', style: title),
          const SizedBox(height: 24),
          count(events, big),
          Text('watch events', style: body),
          const SizedBox(height: 20),
          Text(
            '${n(videos)} different videos from ${n(channels)} channels',
            style: item,
          ),
          const SizedBox(height: 12),
          Text(
            '${n(activeDays)} active days · longest streak '
            '${n(longestStreak)} ${longestStreak == 1 ? 'day' : 'days'}',
            style: body,
          ),
        ],
      TopChannelsCard(:final channels) => [
        Text('Your most-watched channels', style: title),
        const SizedBox(height: 24),
        ...numbered([for (final c in channels) '${c.name} — ${n(c.events)}']),
        const SizedBox(height: 12),
        Text('by watch events', style: body),
      ],
      TopInterestsCard(:final topics, :final coveragePercent) => [
        Text('Your leading interests', style: title),
        const SizedBox(height: 24),
        ...numbered([for (final t in topics) '${t.name} · ${t.percent}%']),
        const SizedBox(height: 12),
        Text(
          'of the $coveragePercent% of watch events with a topic',
          style: body,
        ),
      ],
      DistinctiveTopicCard(:final name, :final lift) => [
        Text('Your most distinctive topic', style: title),
        const SizedBox(height: 24),
        Text(name, style: big.copyWith(fontSize: 40)),
        const SizedBox(height: 16),
        Text(
          '${lift.toStringAsFixed(1)}× its usual share in your history',
          style: body,
        ),
      ],
      NewTopicsCard(:final names) => [
        Text('Topics you discovered', style: title),
        const SizedBox(height: 24),
        for (final t in names)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text('✦ $t', style: item),
          ),
      ],
      InterestsChangedCard(:final growing, :final fading, :final returning) => [
        Text('How your interests changed', style: title),
        const SizedBox(height: 20),
        if (growing.isNotEmpty) ...[
          Text('Growing', style: body),
          Text(growing.join(', '), style: item),
          const SizedBox(height: 16),
        ],
        if (fading.isNotEmpty) ...[
          Text('Fading', style: body),
          Text(fading.join(', '), style: item),
          const SizedBox(height: 16),
        ],
        if (returning.isNotEmpty) ...[
          Text('Back again', style: body),
          Text(returning.join(', '), style: item),
        ],
      ],
      RhythmCard(
        :final busiestBucket,
        :final busiestBucketIsDay,
        :final busiestBucketCount,
        :final busiestWeekday,
        :final busiestHour,
      ) =>
        [
          Text('Your rhythm', style: title),
          const SizedBox(height: 24),
          if (busiestBucket != null) ...[
            Text(
              busiestBucketIsDay ? 'Busiest day' : 'Busiest month',
              style: body,
            ),
            Text(
              busiestBucketIsDay
                  ? loc.formatMediumDate(busiestBucket)
                  : loc.formatMonthYear(busiestBucket),
              style: item,
            ),
            Text('${n(busiestBucketCount)} watch events', style: body),
            const SizedBox(height: 16),
          ],
          if (busiestWeekday != null) ...[
            Text('Favourite day', style: body),
            Text(_days[busiestWeekday - 1], style: item),
            const SizedBox(height: 16),
          ],
          if (busiestHour != null) ...[
            Text('Favourite hour', style: body),
            Text('$busiestHour:00 – $busiestHour:59', style: item),
          ],
        ],
      ClosingCard(
        :final events,
        :final topChannel,
        :final topTopic,
        :final newTopics,
      ) =>
        [
          Text('That was $periodLabel', style: title),
          const SizedBox(height: 24),
          Text('${n(events)} watch events', style: item),
          if (topChannel != null) ...[
            const SizedBox(height: 8),
            Text('Most-watched channel: $topChannel', style: item),
          ],
          if (topTopic != null) ...[
            const SizedBox(height: 8),
            Text('Leading interest: $topTopic', style: item),
          ],
          if (newTopics > 0) ...[
            const SizedBox(height: 8),
            Text(
              '$newTopics new ${newTopics == 1 ? 'topic' : 'topics'}',
              style: item,
            ),
          ],
          const SizedBox(height: 24),
          Text('Made on this phone with yt-warper', style: body),
        ],
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [palette.$1, palette.$2],
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: content,
        ),
      ),
    );
  }
}
