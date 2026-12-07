import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/formatting.dart';
import '../../ai/data/ai_store.dart';
import '../../ai/data/litert_lm_engine.dart';
import '../../import/data/takeout_files.dart';
import '../../import/presentation/import_screen.dart';
import '../data/csv_export.dart';

/// Settings → Your data (FR-9, FR-10, FR-11).
class DataSection extends ConsumerWidget {
  const DataSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imports = ref.watch(importsProvider).value ?? const [];
    final error = Theme.of(context).colorScheme.error;
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.upload_file_outlined),
          title: const Text('Import watch history'),
          onTap: () => Navigator.of(
            context,
          ).push(MaterialPageRoute<void>(builder: (_) => const ImportScreen())),
        ),
        ListTile(
          leading: const Icon(Icons.inventory_2_outlined),
          title: const Text('Imports'),
          subtitle: Text(
            imports.isEmpty
                ? 'None yet'
                : '${formatCount(context, imports.length)} imports',
          ),
          enabled: imports.isNotEmpty,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const ImportsScreen()),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.download_outlined),
          title: const Text('Export watch events (CSV)'),
          subtitle: const Text('Save a copy of your library where you choose.'),
          enabled: imports.isNotEmpty,
          onTap: () => _export(context, ref),
        ),
        ListTile(
          leading: Icon(Icons.delete_forever_outlined, color: error),
          title: Text('Delete all data', style: TextStyle(color: error)),
          subtitle: const Text('Erase your history from this phone.'),
          onTap: () => _deleteAll(context, ref),
        ),
      ],
    );
  }

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final proceed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Export watch events'),
        content: const Text(
          'The file contains your full watch history. If you save it to a '
          'cloud folder, that service will receive a copy.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
    if (!(proceed ?? false)) return;
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/export/yt-warper-watch-events.csv');
    try {
      await writeEventsCsv(ref.read(appDatabaseProvider), file);
      final saved = await ref
          .read(takeoutFilesApiProvider)
          .exportFile(file.path, 'yt-warper-watch-events.csv', 'text/csv');
      messenger.showSnackBar(
        SnackBar(content: Text(saved ? 'Export saved' : 'Export cancelled')),
      );
    } on Exception {
      messenger.showSnackBar(
        const SnackBar(content: Text('The export could not be saved')),
      );
    } finally {
      if (file.existsSync()) await file.delete();
    }
  }

  Future<void> _deleteAll(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => const _TypeToConfirmDialog(),
    );
    if (!(confirmed ?? false)) return;
    final db = ref.read(appDatabaseProvider);
    final engine = ref.read(localInferenceEngineProvider);
    for (final m in await db.select(db.localModels).get()) {
      await engine.deleteModelFile(m.filePath).catchError((Object _) => false);
      await db.deleteModelRow(m.id);
    }
    await db.deleteAllData();
    await ref.read(takeoutFilesApiProvider).clearImportCache();
    messenger.showSnackBar(
      const SnackBar(content: Text('All data was deleted from this phone')),
    );
  }
}

class _TypeToConfirmDialog extends StatefulWidget {
  const _TypeToConfirmDialog();

  @override
  State<_TypeToConfirmDialog> createState() => _TypeToConfirmDialogState();
}

class _TypeToConfirmDialogState extends State<_TypeToConfirmDialog> {
  static const _word = 'DELETE';
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final error = Theme.of(context).colorScheme.error;
    return AlertDialog(
      title: const Text('Delete all data?'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Every imported watch event, video and channel, your corrections '
            'and any imported AI model are erased from this phone. This '
            'cannot be undone. Type $_word to confirm.',
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            autofocus: true,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(border: OutlineInputBorder()),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: error),
          onPressed: _controller.text.trim() == _word
              ? () => Navigator.pop(context, true)
              : null,
          child: const Text('Delete'),
        ),
      ],
    );
  }
}

/// List of past imports with per-import deletion (FR-10).
class ImportsScreen extends ConsumerWidget {
  const ImportsScreen({super.key});

  static String statusLabel(String status) => switch (status) {
    'completed' => 'Completed',
    'cancelled' => 'Stopped',
    'failed' => 'Interrupted',
    'running' => 'Running',
    _ => status,
  };

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    ImportRow row,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove this import?'),
        content: const Text(
          'Watch events that appear only in this import are removed. Events '
          'also found in other imports are kept.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (!(ok ?? false)) return;
    final removed = await ref.read(appDatabaseProvider).deleteImport(row.id);
    messenger.showSnackBar(
      SnackBar(content: Text('$removed watch events removed')),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imports = ref.watch(importsProvider).value ?? const [];
    return Scaffold(
      appBar: AppBar(title: const Text('Imports')),
      body: ListView(
        children: [
          for (final row in imports)
            ListTile(
              title: Text(row.sourceDisplayName),
              subtitle: Text(
                '${formatDateTime(context, row.startedAt)} · '
                '${statusLabel(row.status)}\n'
                '${formatCount(context, row.eventsNew)} new · '
                '${formatCount(context, row.eventsExisting)} already present',
              ),
              isThreeLine: true,
              trailing: IconButton(
                tooltip: 'Remove import',
                icon: const Icon(Icons.delete_outline),
                onPressed: row.status == 'running'
                    ? null
                    : () => _delete(context, ref, row),
              ),
            ),
        ],
      ),
    );
  }
}
