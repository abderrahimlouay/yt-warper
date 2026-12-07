import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/formatting.dart';
import '../../analytics/application/analytics_providers.dart';
import '../data/corrections_store.dart';
import 'classification_editor.dart';

final tagUsageProvider = FutureProvider.autoDispose<List<TagUsage>>((ref) {
  ref.watch(analyticsRevisionProvider);
  return ref.watch(appDatabaseProvider).tagUsage();
});

/// Rename and merge tags (AI_AND_TOPIC_CLASSIFICATION §3).
class TagsScreen extends ConsumerWidget {
  const TagsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tags = ref.watch(tagUsageProvider).value ?? const <TagUsage>[];
    return Scaffold(
      appBar: AppBar(title: const Text('Tags')),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text(
              'Rename a tag to fix it everywhere. Renaming it to the name of '
              'another tag merges the two.',
            ),
          ),
          for (final t in tags)
            ListTile(
              title: Text(t.display),
              subtitle: Text(
                '${formatCount(context, t.videos)} videos · '
                '${t.origin == 'user' ? 'added by you' : 'detected'}',
              ),
              trailing: const Icon(Icons.edit_outlined),
              onTap: () async {
                final name = await showTextDialog(
                  context,
                  title: 'Rename tag',
                  label: 'New name',
                  action: 'Rename',
                  initial: t.display,
                );
                if (name != null && name.trim().isNotEmpty) {
                  await ref.read(appDatabaseProvider).renameTag(t.tagId, name);
                }
              },
            ),
        ],
      ),
    );
  }
}
