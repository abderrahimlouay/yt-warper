import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/formatting.dart';
import '../application/ai_service.dart';
import '../data/ai_store.dart';
import '../data/litert_lm_engine.dart';
import '../domain/known_models.dart';
import '../domain/local_inference_engine.dart';

String _mb(int bytes) => '${(bytes / (1024 * 1024)).round()} MB';

/// Settings → On-device AI (USER_FLOWS §4).
class AiSettingsScreen extends ConsumerWidget {
  const AiSettingsScreen({super.key});

  Future<void> _import(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final engine = ref.read(localInferenceEngineProvider);
    try {
      final file = await engine.importModelFile();
      if (file == null) return;
      // The kind comes from the file's metadata, never from its name.
      final kind = await engine.modelKind(file.path);
      if (kind == ModelKind.unknown) {
        await engine.deleteModelFile(file.path).catchError((Object _) => false);
        throw const InferenceException('unknown_kind');
      }
      final id = await ref
          .read(appDatabaseProvider)
          .addModel(file, kind: kind.name);
      final model =
          await (ref
                  .read(appDatabaseProvider)
                  .select(ref.read(appDatabaseProvider).localModels)
                ..where((t) => t.id.equals(id)))
              .getSingle();
      await ref.read(aiJobProvider.notifier).testModel(model);
    } on InferenceException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final caps = ref.watch(capabilitiesProvider).value;
    final models = ref.watch(modelsProvider).value ?? const <LocalModelRow>[];
    final job = ref.watch(aiJobProvider);
    final busy = ref.read(aiJobProvider.notifier).busy;

    return Scaffold(
      appBar: AppBar(title: const Text('On-device AI')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Optional. Small AI models running on this phone can find topics '
            'for videos whose titles were too vague for the built-in rules. '
            'They work offline; nothing is sent anywhere, and the app never '
            'downloads models. You can use either model, or both.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          if (caps != null && !caps.runtimeSupported && caps.apiLevel > 0)
            Card(
              color: theme.colorScheme.errorContainer,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'This phone has no 64-bit processor support for the AI '
                  'runtime, so on-device AI is not available. Everything else '
                  'works as before.',
                ),
              ),
            ),
          const _RecommendedCard(
            model: recommendedEmbeddingModel,
            title: 'Topic model (recommended first)',
            blurb:
                'Compares each title with your other videos. Fast: a few '
                'thousand titles take a quarter of an hour.',
          ),
          const _RecommendedCard(
            model: recommendedLlmModel,
            title: 'Language model (optional)',
            blurb:
                'Reads titles that are still without a topic and can write a '
                'short summary of a Wrapped. Large and slow: best on phones '
                'with 6 GB of memory or more, ideally while charging. It only '
                'runs when you tap Run.',
          ),
          if (caps != null && caps.totalRamMb > 0)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              child: Text(
                'This phone: ${formatCount(context, caps.totalRamMb)} MB '
                'RAM, ${formatCount(context, caps.freeStorageMb)} MB free '
                'storage.',
                style: theme.textTheme.bodySmall,
              ),
            ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: busy || (caps != null && !caps.runtimeSupported)
                ? null
                : () => _import(context, ref),
            icon: const Icon(Icons.file_open_outlined),
            label: const Text('Import model file'),
          ),
          const SizedBox(height: 16),
          _JobCard(state: job),
          for (final m in models) _ModelCard(model: m),
        ],
      ),
    );
  }
}

class _RecommendedCard extends StatelessWidget {
  const _RecommendedCard({
    required this.model,
    required this.title,
    required this.blurb,
  });

  final KnownModel model;
  final String title;
  final String blurb;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('${model.name} · ${_mb(model.sizeBytes)} · ${model.license}'),
            const SizedBox(height: 4),
            Text(blurb, style: theme.textTheme.bodySmall),
            const SizedBox(height: 8),
            const Text(
              '1. On a computer or in your browser, open the page below and '
              'download the file named below.\n'
              '2. Copy it to this phone if needed.\n'
              '3. Tap "Import model file" and choose it.',
            ),
            const SizedBox(height: 8),
            SelectableText(model.source, style: theme.textTheme.bodySmall),
            SelectableText(
              'File: ${model.fileName}',
              style: theme.textTheme.bodySmall,
            ),
            SelectableText(
              'SHA-256: ${model.sha256}',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _JobCard extends ConsumerWidget {
  const _JobCard({required this.state});

  final AiJobState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final job = ref.read(aiJobProvider.notifier);
    final theme = Theme.of(context);
    final Widget content = switch (state) {
      AiTesting() => const ListTile(
        leading: CircularProgressIndicator(),
        title: Text('Testing the model on this phone…'),
      ),
      AiEmbedding(:final done, :final total, :final stopping) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Reading titles: ${formatCount(context, done)} of '
            '${formatCount(context, total)} videos',
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: total == 0 ? null : done / total),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: stopping ? null : job.stop,
              child: Text(stopping ? 'Stopping…' : 'Stop'),
            ),
          ),
        ],
      ),
      AiAsking(:final done, :final total, :final stopping) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Language model: ${formatCount(context, done)} of '
            '${formatCount(context, total)} titles without a topic',
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: total == 0 ? null : done / total),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: stopping ? null : job.stop,
              child: Text(stopping ? 'Stopping…' : 'Stop'),
            ),
          ),
        ],
      ),
      AiSummarizing() => const ListTile(
        leading: CircularProgressIndicator(),
        title: Text('Writing a summary…'),
      ),
      AiClassifying() => const ListTile(
        leading: CircularProgressIndicator(),
        title: Text('Finding topics from similar videos…'),
      ),
      AiPaused(:final reason) => ListTile(
        leading: const Icon(Icons.pause_circle_outline),
        title: Text(reason),
        trailing: TextButton(
          onPressed: () => unawaited(job.run(includeLlm: true)),
          child: const Text('Resume'),
        ),
      ),
      AiFailed(:final message) => ListTile(
        leading: Icon(Icons.error_outline, color: theme.colorScheme.error),
        title: Text(message),
      ),
      AiIdle(:final lastClassified, :final lastEmbedded, :final lastAsked) =>
        ListTile(
          leading: const Icon(Icons.auto_awesome_outlined),
          title: Text(
            lastClassified == null && lastAsked == null
                ? 'Ready'
                : [
                    if (lastClassified != null)
                      'Topic model: a topic for '
                          '${countNoun(context, lastClassified, 'video')}',
                    if (lastAsked != null)
                      'Language model: ${countNoun(context, lastAsked, 'new topic')}',
                  ].join('\n'),
          ),
          subtitle: lastEmbedded == null
              ? null
              : Text(
                  '${countNoun(context, lastEmbedded, 'title')} read by the '
                  'topic model this time',
                ),
          trailing: TextButton(
            onPressed: () => unawaited(job.run(includeLlm: true)),
            child: const Text('Run'),
          ),
        ),
    };
    return Card(
      child: Padding(padding: const EdgeInsets.all(12), child: content),
    );
  }
}

class _ModelCard extends ConsumerStatefulWidget {
  const _ModelCard({required this.model});

  final LocalModelRow model;

  @override
  ConsumerState<_ModelCard> createState() => _ModelCardState();
}

class _ModelCardState extends ConsumerState<_ModelCard> {
  bool _ack = false;

  @override
  Widget build(BuildContext context) {
    final m = widget.model;
    final theme = Theme.of(context);
    final db = ref.read(appDatabaseProvider);
    final job = ref.read(aiJobProvider.notifier);
    final busy = job.busy;
    final recognized = m.recognizedAs != null;
    final compatible = m.status == 'compatible';
    final llm = m.kind == 'llm';
    final count = llm ? 0 : ref.watch(embeddingCountProvider(m.id)).value ?? 0;
    String secs(int ms) => (ms / 1000).toStringAsFixed(1);
    final statusText = switch (m.status) {
      'compatible' when llm =>
        'Works on this phone'
            '${m.loadMs == null ? '' : ' (loads in ${secs(m.loadMs!)} s)'}'
            '${m.benchMs == null ? '' : '. Test: 8 titles in ${secs(m.benchMs!)} s, ${m.testCorrect ?? 0} of 8 as expected.'}',
      'compatible' =>
        'Works on this phone'
            '${m.loadMs == null ? '' : ' (loads in ${secs(m.loadMs!)} s)'}',
      'incompatible' =>
        m.lastError == 'crashed'
            ? 'The app closed while loading this model; it was disabled.'
            : InferenceException(m.lastError ?? '').message,
      'testing' => 'Testing…',
      _ => 'Not tested yet',
    };

    Future<void> delete() async {
      final ok = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Delete this model?'),
          content: const Text(
            'The model file and the topics it found are removed. Your own '
            'corrections and the built-in topics stay.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete'),
            ),
          ],
        ),
      );
      if (!(ok ?? false)) return;
      await ref
          .read(localInferenceEngineProvider)
          .deleteModelFile(m.filePath)
          .catchError((Object _) => false);
      await db.deleteModelRow(m.id);
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(m.displayName, style: theme.textTheme.titleMedium),
            Text(
              llm ? 'Language model' : 'Topic model (embeddings)',
              style: theme.textTheme.labelMedium,
            ),
            const SizedBox(height: 4),
            Text(
              '${_mb(m.sizeBytes)} · SHA-256 ${m.sha256.substring(0, 12)}…',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  recognized ? Icons.verified_outlined : Icons.help_outline,
                  size: 18,
                  color: recognized
                      ? theme.colorScheme.primary
                      : theme.colorScheme.error,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    recognized
                        ? 'Recognised: matches the published file '
                              '(license ${m.license}).'
                        : 'Not recognised. Only use model files from '
                              'sources you trust.',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(statusText),
            if (compatible && !llm)
              Text(
                '${countNoun(context, count, 'video')} read so far',
                style: theme.textTheme.bodySmall,
              ),
            if (!recognized && !m.licenseAcknowledged && compatible)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: _ack,
                onChanged: (v) => setState(() => _ack = v ?? false),
                title: const Text(
                  'I obtained this model myself and accept its license.',
                ),
              ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Use this model'),
              value: m.enabled,
              onChanged:
                  !compatible ||
                      busy ||
                      (!recognized && !m.licenseAcknowledged && !_ack)
                  ? null
                  : (v) async {
                      if (!recognized && _ack) {
                        await db.updateModel(
                          m.id,
                          const LocalModelsCompanion(
                            licenseAcknowledged: Value(true),
                          ),
                        );
                      }
                      await db.setModelEnabled(m.id, v);
                      // The language model starts only from Run.
                      if (v && !llm) unawaited(job.run());
                    },
            ),
            Row(
              children: [
                TextButton(
                  onPressed: busy ? null : () => job.testModel(m),
                  child: const Text('Test again'),
                ),
                const Spacer(),
                TextButton(
                  onPressed: busy ? null : delete,
                  style: TextButton.styleFrom(
                    foregroundColor: theme.colorScheme.error,
                  ),
                  child: const Text('Delete'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
