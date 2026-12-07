import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';
import '../../ai/presentation/ai_settings_screen.dart';
import '../../analytics/application/analytics_providers.dart';
import '../../classification/application/classification_service.dart';
import '../../classification/data/classification_store.dart';
import '../../classification/presentation/tags_screen.dart';

/// Settings → Appearance, Statistics, Topics (PRODUCT_REQUIREMENTS FR-31).
class PreferencesSection extends ConsumerWidget {
  const PreferencesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider).value ?? const StatsSettings();
    final db = ref.read(appDatabaseProvider);
    final running = ref.watch(classificationRunnerProvider).running;
    final theme = Theme.of(context);

    Widget header(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        text,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        header('Appearance'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SegmentedButton<String>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: 'system', label: Text('System')),
              ButtonSegment(value: 'dark', label: Text('Dark')),
              ButtonSegment(value: 'light', label: Text('Light')),
            ],
            selected: {s.themeMode},
            onSelectionChanged: (v) => db.setSetting('theme_mode', v.first),
          ),
        ),
        header('Statistics'),
        SwitchListTile(
          title: const Text('Include YouTube Music'),
          subtitle: const Text(
            'Count YouTube Music in statistics and Wrapped. Off by default '
            'because repeated songs can outweigh everything else.',
          ),
          value: s.includeMusic,
          onChanged: (v) => db.setSetting('include_music', '$v'),
        ),
        SwitchListTile(
          title: const Text('Show personal topics in Wrapped'),
          subtitle: const Text(
            'News and politics, religion and health are left out of Wrapped '
            'highlights and shared images unless you turn this on. They '
            'always appear in your own statistics.',
          ),
          value: s.showSensitiveInWrapped,
          onChanged: (v) => db.setSetting('show_sensitive_in_wrapped', '$v'),
        ),
        header('Topics'),
        ListTile(
          leading: const Icon(Icons.refresh),
          title: const Text('Detect topics again'),
          subtitle: Text(
            running
                ? 'Running…'
                : 'Re-reads every title with the on-device rules. Your own '
                      'corrections are kept.',
          ),
          enabled: !running,
          onTap: () => unawaited(
            ref
                .read(classificationRunnerProvider.notifier)
                .run(force: true)
                .catchError((Object _) {}),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.memory_outlined),
          title: const Text('On-device AI'),
          subtitle: const Text(
            'Optional model that finds topics for vague titles. Offline.',
          ),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const AiSettingsScreen()),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.sell_outlined),
          title: const Text('Manage tags'),
          subtitle: const Text('Rename or merge tags'),
          onTap: () => Navigator.of(
            context,
          ).push(MaterialPageRoute<void>(builder: (_) => const TagsScreen())),
        ),
      ],
    );
  }
}
