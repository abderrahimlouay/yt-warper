import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';
import '../../analytics/application/analytics_providers.dart';
import '../../analytics/data/analytics_queries.dart';
import '../data/classification_store.dart';
import '../data/corrections_store.dart';

final videoClassificationProvider = FutureProvider.autoDispose
    .family<VideoClassification, int>((ref, videoId) {
      ref.watch(analyticsRevisionProvider);
      return ref.watch(appDatabaseProvider).videoClassification(videoId);
    });

String sourceLabel(VideoClassification c) => switch (c.source) {
  TopicSource.user => 'Set by you',
  TopicSource.channelRule => 'Your rule for this channel',
  TopicSource.rules =>
    c.machineRationale == channelPatternRationale
        ? 'Guessed from this channel\'s other videos'
        : 'Detected from the title and channel',
  TopicSource.embedding => 'Suggested by the on-device model',
  TopicSource.llm => 'Suggested by the on-device language model',
  TopicSource.none => 'Not enough information in the title',
};

/// Topic and tags section of the video sheet (USER_FLOWS §5).
class ClassificationSection extends ConsumerWidget {
  const ClassificationSection({required this.videoId, super.key});

  final int videoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = ref.watch(videoClassificationProvider(videoId)).value;
    final infos = ref.watch(topicInfoProvider).value ?? const {};
    final theme = Theme.of(context);
    if (c == null) return const SizedBox(height: 48);
    final db = ref.read(appDatabaseProvider);
    final topic = c.topicId == null ? null : infos[c.topicId];

    Future<void> editTopic() async {
      final choice = await showTopicPicker(
        context,
        currentTopicId: c.topicId,
        channelName: c.channelName,
        channelRuleActive: c.channelRuleTopicId != null,
      );
      if (choice == null) return;
      switch (choice) {
        case TopicChoiceAutomatic():
          await db.setVideoTopic(videoId);
        case TopicChoiceNone():
          await db.setVideoTopic(videoId, unclassified: true);
        case TopicChoiceTopic(:final topicId, :final wholeChannel):
          if (wholeChannel && c.channelId != null) {
            await db.setChannelRule(c.channelId!, topicId);
            await db.setVideoTopic(videoId);
          } else {
            await db.setVideoTopic(videoId, topicId: topicId);
          }
        case TopicChoiceRemoveChannelRule():
          if (c.channelId != null) await db.setChannelRule(c.channelId!, null);
      }
    }

    Future<void> addTag() async {
      final name = await showDialog<String>(
        context: context,
        builder: (_) =>
            const _TextDialog(title: 'Add a tag', label: 'Tag', action: 'Add'),
      );
      if (name != null && name.trim().isNotEmpty) {
        await db.addUserTag(videoId, name);
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 32),
        Text('Topic', style: theme.textTheme.titleSmall),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(topic?.label ?? 'No topic'),
          subtitle: Text(
            [
              if (topic != null) topic.categoryName,
              sourceLabel(c),
              if (c.source == TopicSource.rules && c.confidence != null)
                '${c.confidence} confidence',
            ].join(' · '),
          ),
          trailing: TextButton(onPressed: editTopic, child: const Text('Edit')),
        ),
        Text('Tags', style: theme.textTheme.titleSmall),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final t in c.tags)
              InputChip(
                label: Text(t.display),
                avatar: t.userAdded ? const Icon(Icons.person, size: 16) : null,
                onDeleted: () => db.removeTagFromVideo(videoId, t.tagId),
                deleteButtonTooltipMessage: 'Remove tag',
              ),
            ActionChip(
              avatar: const Icon(Icons.add, size: 18),
              label: const Text('Add tag'),
              onPressed: addTag,
            ),
          ],
        ),
        if (c.removedTags.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            'Removed by you',
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final t in c.removedTags)
                ActionChip(
                  avatar: const Icon(Icons.undo, size: 16),
                  label: Text(t.display),
                  onPressed: () => db.restoreTag(videoId, t.tagId),
                  tooltip: 'Restore',
                ),
            ],
          ),
        ],
      ],
    );
  }
}

sealed class TopicChoice {
  const TopicChoice();
}

class TopicChoiceAutomatic extends TopicChoice {
  const TopicChoiceAutomatic();
}

class TopicChoiceNone extends TopicChoice {
  const TopicChoiceNone();
}

class TopicChoiceRemoveChannelRule extends TopicChoice {
  const TopicChoiceRemoveChannelRule();
}

class TopicChoiceTopic extends TopicChoice {
  const TopicChoiceTopic(this.topicId, {required this.wholeChannel});
  final int topicId;
  final bool wholeChannel;
}

Future<TopicChoice?> showTopicPicker(
  BuildContext context, {
  required int? currentTopicId,
  required String? channelName,
  required bool channelRuleActive,
}) => Navigator.of(context).push<TopicChoice>(
  MaterialPageRoute(
    fullscreenDialog: true,
    builder: (_) => _TopicPicker(
      currentTopicId: currentTopicId,
      channelName: channelName,
      channelRuleActive: channelRuleActive,
    ),
  ),
);

class _TopicPicker extends ConsumerStatefulWidget {
  const _TopicPicker({
    required this.currentTopicId,
    required this.channelName,
    required this.channelRuleActive,
  });

  final int? currentTopicId;
  final String? channelName;
  final bool channelRuleActive;

  @override
  ConsumerState<_TopicPicker> createState() => _TopicPickerState();
}

class _TopicPickerState extends ConsumerState<_TopicPicker> {
  String _query = '';
  bool _wholeChannel = false;

  @override
  Widget build(BuildContext context) {
    final infos = ref.watch(topicInfoProvider).value ?? const {};
    final q = _query.trim().toLowerCase();
    final categories = infos.values.where((t) => t.isCategory).toList()
      ..sort((a, b) => a.name.compareTo(b.name));
    List<TopicInfo> topicsOf(int catId) =>
        infos.values
            .where((t) => !t.isCategory && t.categoryId == catId)
            .where(
              (t) =>
                  q.isEmpty ||
                  t.name.toLowerCase().contains(q) ||
                  t.categoryName.toLowerCase().contains(q),
            )
            .toList()
          ..sort((a, b) => a.name.compareTo(b.name));

    void pick(int id) =>
        Navigator.of(context)
            .pop(TopicChoiceTopic(id, wholeChannel: _wholeChannel));

    Future<void> create(TopicInfo category) async {
      final name = await showDialog<String>(
        context: context,
        builder: (_) => _TextDialog(
          title: 'New topic in ${category.name}',
          label: 'Topic name',
          action: 'Create',
        ),
      );
      if (name == null || name.trim().isEmpty) return;
      final id = await ref
          .read(appDatabaseProvider)
          .createUserTopic(category.id, name);
      if (mounted) pick(id);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Choose a topic')),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchBar(
              hintText: 'Search topics',
              leading: const Icon(Icons.search),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          if (widget.channelName != null)
            CheckboxListTile(
              value: _wholeChannel,
              onChanged: (v) => setState(() => _wholeChannel = v ?? false),
              title: Text('Apply to all videos from ${widget.channelName}'),
              subtitle: const Text(
                'Your choices for single videos still take precedence.',
              ),
            ),
          ListTile(
            leading: const Icon(Icons.auto_awesome_outlined),
            title: const Text('Use automatic detection'),
            subtitle: const Text('Remove your topic for this video'),
            onTap: () =>
                Navigator.of(context).pop(const TopicChoiceAutomatic()),
          ),
          ListTile(
            leading: const Icon(Icons.block),
            title: const Text('No topic'),
            subtitle: const Text('Leave this video out of topic statistics'),
            onTap: () => Navigator.of(context).pop(const TopicChoiceNone()),
          ),
          if (widget.channelRuleActive)
            ListTile(
              leading: const Icon(Icons.link_off),
              title: const Text('Remove the rule for this channel'),
              onTap: () =>
                  Navigator.of(context)
                      .pop(const TopicChoiceRemoveChannelRule()),
            ),
          const Divider(),
          for (final cat in categories)
            if (q.isEmpty || topicsOf(cat.id).isNotEmpty)
              ExpansionTile(
                initiallyExpanded:
                    q.isNotEmpty ||
                    infos[widget.currentTopicId]?.categoryId == cat.id,
                title: Text(cat.name),
                children: [
                  ListTile(
                    title: Text('${cat.name} (general)'),
                    selected: widget.currentTopicId == cat.id,
                    onTap: () => pick(cat.id),
                  ),
                  for (final t in topicsOf(cat.id))
                    ListTile(
                      title: Text(t.name),
                      selected: widget.currentTopicId == t.id,
                      onTap: () => pick(t.id),
                    ),
                  ListTile(
                    leading: const Icon(Icons.add),
                    title: const Text('Create a topic here'),
                    onTap: () => create(cat),
                  ),
                ],
              ),
        ],
      ),
    );
  }
}

class _TextDialog extends StatefulWidget {
  const _TextDialog({
    required this.title,
    required this.label,
    required this.action,
    this.initial = '',
  });

  final String title;
  final String label;
  final String action;
  final String initial;

  @override
  State<_TextDialog> createState() => _TextDialogState();
}

class _TextDialogState extends State<_TextDialog> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    content: TextField(
      controller: _controller,
      autofocus: true,
      maxLength: 40,
      decoration: InputDecoration(labelText: widget.label),
      onSubmitted: (v) => Navigator.pop(context, v),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: () => Navigator.pop(context, _controller.text),
        child: Text(widget.action),
      ),
    ],
  );
}

/// Exposed for the tags screen.
Future<String?> showTextDialog(
  BuildContext context, {
  required String title,
  required String label,
  required String action,
  String initial = '',
}) => showDialog<String>(
  context: context,
  builder: (_) =>
      _TextDialog(title: title, label: label, action: action, initial: initial),
);
