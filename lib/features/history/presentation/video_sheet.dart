import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/formatting.dart';
import '../../ai/application/ai_service.dart';
import '../../classification/presentation/classification_editor.dart';
import '../../import/data/takeout_files.dart';

final videoDetailProvider = FutureProvider.autoDispose
    .family<VideoDetail?, int>(
      (ref, videoId) => ref.watch(appDatabaseProvider).videoDetail(videoId),
    );

Future<void> showVideoSheet(BuildContext context, {required int videoId}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _VideoSheet(videoId: videoId),
    );

class _VideoSheet extends ConsumerWidget {
  const _VideoSheet({required this.videoId});

  final int videoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(videoDetailProvider(videoId));
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.95,
      builder: (context, scroll) => detail.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => const Center(child: Text('Could not load the video')),
        data: (d) => d == null
            ? const Center(
                child: Text('This video is no longer in your library'),
              )
            : _Content(detail: d, scroll: scroll),
      ),
    );
  }
}

class _Content extends ConsumerWidget {
  const _Content({required this.detail, required this.scroll});

  final VideoDetail detail;
  final ScrollController scroll;

  Future<void> _open(BuildContext context, WidgetRef ref) async {
    final id = detail.video.youtubeVideoId;
    if (id == null) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Open in YouTube?'),
        content: const Text(
          'The video opens in the YouTube app or your browser. That app '
          'connects to YouTube; yt-warper itself stays offline.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Open'),
          ),
        ],
      ),
    );
    if (ok ?? false) {
      await ref.read(takeoutFilesApiProvider).openYouTubeVideo(id);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final times = detail.eventTimesUtcMs;
    final olderTitles = detail.titles
        .where((t) => t != detail.video.currentTitle)
        .toList();
    return ListView(
      controller: scroll,
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      children: [
        Text(
          detail.video.currentTitle ?? 'Untitled video',
          style: theme.textTheme.titleLarge,
        ),
        if (detail.channelName != null) ...[
          const SizedBox(height: 4),
          Text(
            detail.channelName!,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Text(
                times.length == 1
                    ? 'Recorded once in your history'
                    : 'Recorded ${formatCount(context, times.length)} times '
                          'in your history',
                style: theme.textTheme.titleSmall,
              ),
            ),
            if (detail.video.youtubeVideoId != null)
              TextButton.icon(
                onPressed: () => _open(context, ref),
                icon: const Icon(Icons.open_in_new),
                label: const Text('Open in YouTube'),
              ),
          ],
        ),
        for (final t in times)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Text(formatDateTime(context, t)),
          ),
        ClassificationSection(videoId: detail.video.id),
        _SimilarVideos(videoId: detail.video.id),
        if (olderTitles.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text('Earlier titles', style: theme.textTheme.titleSmall),
          for (final t in olderTitles)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Text(t),
            ),
        ],
      ],
    );
  }
}

/// Nearest videos by on-device embeddings (only when a model is enabled).
class _SimilarVideos extends ConsumerWidget {
  const _SimilarVideos({required this.videoId});

  final int videoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final similar = ref.watch(similarVideosProvider(videoId)).value;
    if (similar == null || similar.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 32),
        Text('Similar in your history', style: theme.textTheme.titleSmall),
        for (final s in similar)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              s.title ?? 'Untitled video',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: s.channel == null ? null : Text(s.channel!),
            onTap: () {
              Navigator.of(context).pop();
              showVideoSheet(context, videoId: s.videoId);
            },
          ),
        Text(
          'Found by the on-device model from titles and channel names.',
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}
