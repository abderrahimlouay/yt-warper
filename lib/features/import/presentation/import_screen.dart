import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/formatting.dart';
import '../application/import_controller.dart';
import '../domain/watch_record.dart';

/// Import flow (docs/USER_FLOWS.md §2).
class ImportScreen extends ConsumerWidget {
  const ImportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(importControllerProvider);
    final controller = ref.read(importControllerProvider.notifier);
    final busy =
        state is ImportRunning ||
        state is ImportScanning ||
        state is ImportReading;
    return PopScope(
      canPop: !busy,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop && state is! ImportRunning) controller.reset();
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Import watch history')),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: switch (state) {
              ImportIdle() => [_Instructions(onPick: controller.pick)],
              ImportReading() => const [
                _Busy(label: 'Reading the selected file…'),
              ],
              ImportScanning(:final displayName) => [
                _Busy(label: 'Checking $displayName…'),
              ],
              ImportPreviewReady() => [
                _PreviewCard(
                  state: state,
                  onConfirm: controller.confirm,
                  onCancel: controller.cancel,
                ),
              ],
              ImportRunning() => [
                _Progress(state: state, onCancel: controller.cancel),
              ],
              ImportFinished() => [
                _Summary(
                  state: state,
                  onDone: () {
                    controller.reset();
                    Navigator.of(context).maybePop();
                  },
                ),
              ],
              ImportFailed(:final failure) => [
                _Failure(failure: failure, onRetry: controller.pick),
              ],
            },
          ),
        ),
      ),
    );
  }
}

class _Instructions extends StatelessWidget {
  const _Instructions({required this.onPick});

  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget step(int n, String text) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(radius: 12, child: Text('$n')),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Get your data from Google', style: theme.textTheme.titleMedium),
        const SizedBox(height: 12),
        step(
          1,
          'On takeout.google.com, deselect everything, then select '
          '"YouTube and YouTube Music".',
        ),
        step(
          2,
          'Under "All YouTube data included", keep only "history". '
          'Under "Multiple formats", set History to JSON.',
        ),
        step(3, 'Create the export and download the .zip to this phone.'),
        step(4, 'Choose the .zip (or the watch-history.json inside it) below.'),
        const SizedBox(height: 4),
        const SelectableText('takeout.google.com'),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: onPick,
          icon: const Icon(Icons.upload_file),
          label: const Text('Choose file'),
        ),
        const SizedBox(height: 16),
        Text(
          'The file is read on this device only. Importing the same or a '
          'newer export again never creates duplicates.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _Busy extends StatelessWidget {
  const _Busy({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 48),
    child: Column(
      children: [
        const CircularProgressIndicator(),
        const SizedBox(height: 16),
        Text(label, textAlign: TextAlign.center),
      ],
    ),
  );
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value, {this.emphasis = false});

  final String label;
  final String value;
  final bool emphasis;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = emphasis
        ? theme.textTheme.titleMedium
        : theme.textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(value, style: style),
        ],
      ),
    );
  }
}

String skipReasonLabel(SkipReason reason) => switch (reason) {
  SkipReason.notAnObject => 'Unreadable entries',
  SkipReason.invalidTime => 'Missing or invalid date',
  SkipReason.notYoutube => 'Not YouTube activity',
  SkipReason.notAVideoLink => 'Not a video (e.g. a search)',
};

class _PreviewCard extends StatelessWidget {
  const _PreviewCard({
    required this.state,
    required this.onConfirm,
    required this.onCancel,
  });

  final ImportPreviewReady state;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final p = state.preview;
    final theme = Theme.of(context);
    String n(int v) => formatCount(context, v);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(state.source.displayName, style: theme.textTheme.titleMedium),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _Row('Watch events found', n(p.events), emphasis: true),
                if (p.earliestMs != null && p.latestMs != null)
                  _Row(
                    'Period',
                    '${formatDate(context, p.earliestMs!)} – '
                        '${formatDate(context, p.latestMs!)}',
                  ),
                const Divider(height: 24),
                _Row('YouTube Music', n(p.musicEvents)),
                _Row('Ads (kept apart from your statistics)', n(p.ads)),
                _Row(
                  'Unavailable or removed videos',
                  n(p.unavailableVideoEvents),
                ),
                for (final MapEntry(:key, :value) in p.skippedByReason.entries)
                  _Row('Skipped: ${skipReasonLabel(key)}', n(value)),
                if (state.latestExistingMs != null) ...[
                  const Divider(height: 24),
                  _Row(
                    'Newer than your latest imported event',
                    n(p.newerThanLatest),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Events already in your library are recognised and not added again.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 24),
        FilledButton(onPressed: onConfirm, child: const Text('Import')),
        const SizedBox(height: 8),
        OutlinedButton(onPressed: onCancel, child: const Text('Cancel')),
      ],
    );
  }
}

class _Progress extends StatelessWidget {
  const _Progress({required this.state, required this.onCancel});

  final ImportRunning state;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final fraction = state.total == 0 ? null : state.processed / state.total;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LinearProgressIndicator(value: fraction),
          const SizedBox(height: 16),
          Text(
            '${formatCount(context, state.processed)} of '
            '${formatCount(context, state.total)} watch events processed',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: state.cancelling ? null : onCancel,
            child: Text(state.cancelling ? 'Stopping…' : 'Cancel'),
          ),
        ],
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({required this.state, required this.onDone});

  final ImportFinished state;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    String n(int v) => formatCount(context, v);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(
          state.cancelled ? Icons.pause_circle_outline : Icons.check_circle,
          size: 56,
          color: theme.colorScheme.primary,
        ),
        const SizedBox(height: 12),
        Text(
          state.cancelled ? 'Import stopped' : 'Import complete',
          style: theme.textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _Row('New watch events', n(state.added), emphasis: true),
                _Row('Already in your library', n(state.existing)),
                _Row('Records skipped', n(state.skipped)),
              ],
            ),
          ),
        ),
        if (state.cancelled) ...[
          const SizedBox(height: 8),
          Text(
            'Events imported so far are kept. Import the same file again to '
            'finish; nothing will be duplicated.',
            style: theme.textTheme.bodySmall,
          ),
        ],
        const SizedBox(height: 24),
        FilledButton(onPressed: onDone, child: const Text('Done')),
      ],
    );
  }
}

String failureMessage(ImportFailure f) => switch (f) {
  ImportFailure.htmlExport =>
    'This export is in HTML format. In Google Takeout, open "Multiple '
        'formats" for YouTube, set History to JSON, and export again.',
  ImportFailure.noWatchHistory =>
    'No YouTube watch history was found in this file. Choose the Takeout '
        '.zip or the watch-history.json inside it.',
  ImportFailure.invalidFile =>
    'The file could not be read as Takeout watch history. It may be '
        'damaged or incomplete. Events imported before the problem are kept.',
  ImportFailure.tooLarge => 'The file is larger than 2 GB.',
  ImportFailure.unsafeArchive =>
    'The archive has an unusual structure and was not opened, for safety.',
  ImportFailure.storageFull =>
    'There is not enough free storage on this phone to read the file.',
  ImportFailure.readFailed => 'The file could not be read.',
  ImportFailure.internal => 'Something went wrong. Nothing was imported.',
};

class _Failure extends StatelessWidget {
  const _Failure({required this.failure, required this.onRetry});

  final ImportFailure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(Icons.error_outline, size: 56, color: theme.colorScheme.error),
        const SizedBox(height: 12),
        Text(
          failureMessage(failure),
          style: theme.textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        FilledButton(
          onPressed: onRetry,
          child: const Text('Choose another file'),
        ),
      ],
    );
  }
}
