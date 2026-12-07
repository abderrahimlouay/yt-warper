import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/formatting.dart';
import '../../../core/widgets/empty_state.dart';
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
      data: (s) => s.isEmpty ? const _Empty() : _Library(stats: s),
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

class _Library extends StatelessWidget {
  const _Library({required this.stats});

  final LibraryStats stats;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    String n(int v) => formatCount(context, v);
    Widget tile(String label, String value) => Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: theme.textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (stats.earliestMs != null && stats.latestMs != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              '${formatDate(context, stats.earliestMs!)} – '
              '${formatDate(context, stats.latestMs!)}',
              style: theme.textTheme.titleSmall,
            ),
          ),
        Row(
          children: [
            tile('Watch events (YouTube)', n(stats.youtubeEvents)),
            tile('Different videos', n(stats.distinctVideos)),
          ],
        ),
        Row(
          children: [
            tile('Channels', n(stats.distinctChannels)),
            tile('YouTube Music events', n(stats.musicEvents)),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'A watch event is one entry in your YouTube history. It does not '
          'tell how long you watched. Ads (${n(stats.adEvents)}) are not '
          'counted. ${n(stats.unavailableVideoEvents)} events are for videos '
          'that were removed or are unavailable.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.insights_outlined),
            title: const Text('Charts and trends'),
            subtitle: const Text('Coming in the next update.'),
            enabled: false,
            onTap: () {},
          ),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => openImport(context),
          icon: const Icon(Icons.upload_file),
          label: const Text('Import a newer export'),
        ),
      ],
    );
  }
}
