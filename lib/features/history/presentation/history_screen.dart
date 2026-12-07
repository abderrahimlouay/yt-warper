import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/formatting.dart';
import '../../../core/widgets/empty_state.dart';
import '../../import/domain/watch_record.dart';
import 'video_sheet.dart';

class HistoryFilterNotifier extends Notifier<HistoryFilter> {
  @override
  HistoryFilter build() => const HistoryFilter();

  void update(HistoryFilter filter) => state = filter;
}

final historyFilterProvider =
    NotifierProvider<HistoryFilterNotifier, HistoryFilter>(
      HistoryFilterNotifier.new,
    );

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(libraryStatsProvider).value;
    // Wait for the library to load before querying history.
    if (stats == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (stats.isEmpty) {
      return const EmptyState(
        icon: Icons.history,
        title: 'Your watch events will appear here',
        message:
            'After an import you can search and browse every recorded watch '
            'event, newest first.',
      );
    }
    return const Column(
      children: [
        _FilterBar(),
        Expanded(child: _HistoryList()),
      ],
    );
  }
}

class _FilterBar extends ConsumerStatefulWidget {
  const _FilterBar();

  @override
  ConsumerState<_FilterBar> createState() => _FilterBarState();
}

class _FilterBarState extends ConsumerState<_FilterBar> {
  final _controller = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onSearch(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      final notifier = ref.read(historyFilterProvider.notifier);
      notifier.update(ref.read(historyFilterProvider).copyWith(search: value));
    });
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(historyFilterProvider);
    final notifier = ref.read(historyFilterProvider.notifier);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SearchBar(
            controller: _controller,
            hintText: 'Search titles and channels',
            leading: const Icon(Icons.search),
            onChanged: _onSearch,
            trailing: [
              if (_controller.text.isNotEmpty)
                IconButton(
                  tooltip: 'Clear search',
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    _controller.clear();
                    _onSearch('');
                    setState(() {});
                  },
                ),
            ],
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              spacing: 8,
              children: [
                FilterChip(
                  label: const Text('YouTube'),
                  selected: filter.includeYoutube,
                  onSelected: (v) =>
                      notifier.update(filter.copyWith(includeYoutube: v)),
                ),
                FilterChip(
                  label: const Text('YouTube Music'),
                  selected: filter.includeMusic,
                  onSelected: (v) =>
                      notifier.update(filter.copyWith(includeMusic: v)),
                ),
                FilterChip(
                  label: const Text('Ads'),
                  selected: filter.includeAds,
                  onSelected: (v) =>
                      notifier.update(filter.copyWith(includeAds: v)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryList extends ConsumerStatefulWidget {
  const _HistoryList();

  @override
  ConsumerState<_HistoryList> createState() => _HistoryListState();
}

class _HistoryListState extends ConsumerState<_HistoryList> {
  static const _pageSize = 100;
  final List<HistoryItem> _items = [];
  bool _loading = false;
  bool _exhausted = false;
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _generation++;
    _items.clear();
    _exhausted = false;
    _loading = false;
    _loadMore();
  }

  Future<void> _loadMore() async {
    if (_loading || _exhausted) return;
    _loading = true;
    final generation = _generation;
    final last = _items.isEmpty ? null : _items.last;
    final page = await ref
        .read(appDatabaseProvider)
        .historyPage(
          ref.read(historyFilterProvider),
          after: last == null
              ? null
              : (ms: last.watchedAtUtcMs, id: last.eventId),
          limit: _pageSize,
        );
    if (!mounted || generation != _generation) return;
    setState(() {
      _items.addAll(page);
      _exhausted = page.length < _pageSize;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(historyFilterProvider, (_, _) => setState(_reload));
    // Reload when the library changes (import, deletion).
    ref.listen(libraryStatsProvider, (prev, next) {
      if (prev?.value != null) setState(_reload);
    });
    if (_items.isEmpty) {
      return _exhausted
          ? const EmptyState(
              icon: Icons.search_off,
              title: 'No matching watch events',
              message: 'Try another search or change the filters.',
            )
          : const Center(child: CircularProgressIndicator());
    }
    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n.metrics.extentAfter < 800) _loadMore();
        return false;
      },
      child: ListView.builder(
        itemCount: _items.length + (_exhausted ? 0 : 1),
        itemBuilder: (context, i) {
          if (i == _items.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          final item = _items[i];
          final showHeader = i == 0 || !_sameLocalDay(_items[i - 1], item);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (showHeader) _DayHeader(utcMs: item.watchedAtUtcMs),
              _HistoryTile(item: item),
            ],
          );
        },
      ),
    );
  }

  static bool _sameLocalDay(HistoryItem a, HistoryItem b) {
    final x = DateTime.fromMillisecondsSinceEpoch(a.watchedAtUtcMs);
    final y = DateTime.fromMillisecondsSinceEpoch(b.watchedAtUtcMs);
    return x.year == y.year && x.month == y.month && x.day == y.day;
  }
}

class _DayHeader extends StatelessWidget {
  const _DayHeader({required this.utcMs});

  final int utcMs;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        formatDate(context, utcMs),
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({required this.item});

  final HistoryItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unavailable = item.videoId == null;
    final subtitle = [
      ?item.channelName,
      formatTime(context, item.watchedAtUtcMs),
      if (item.product == Product.youtubeMusic) 'YouTube Music',
      if (item.isAd) 'Ad',
    ].join(' · ');
    return ListTile(
      leading: Icon(
        unavailable
            ? Icons.videocam_off_outlined
            : item.product == Product.youtubeMusic
            ? Icons.music_note_outlined
            : Icons.play_circle_outline,
      ),
      title: Text(
        unavailable ? 'Unavailable video' : (item.title ?? 'Untitled video'),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: unavailable
            ? TextStyle(color: theme.colorScheme.onSurfaceVariant)
            : null,
      ),
      subtitle: Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
      onTap: unavailable
          ? null
          : () => showVideoSheet(context, videoId: item.videoId!),
    );
  }
}
