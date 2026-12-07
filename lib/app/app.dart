import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/database/database_providers.dart';
import '../features/ai/data/ai_store.dart';
import '../features/analytics/application/analytics_providers.dart';
import '../features/classification/application/classification_service.dart';
import 'shell.dart';
import 'theme.dart';

/// Root widget. Dark-first Material 3 theme that follows the system setting
/// unless the user picks one (docs/UI_UX_SPEC.md §2).
class YtWarperApp extends ConsumerStatefulWidget {
  const YtWarperApp({super.key});

  @override
  ConsumerState<YtWarperApp> createState() => _YtWarperAppState();
}

class _YtWarperAppState extends ConsumerState<YtWarperApp> {
  @override
  void initState() {
    super.initState();
    // Classify any videos imported or changed since the last run. Cheap when
    // nothing changed (results are cached by input hash).
    // A model test interrupted by a crash marks that model incompatible.
    unawaited(
      ref
          .read(appDatabaseProvider)
          .markCrashedModelTests()
          .catchError((Object _) {}),
    );
    Future.microtask(
      () => unawaited(
        ref
            .read(classificationRunnerProvider.notifier)
            .run()
            .catchError((Object _) {}),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mode = ref.watch(settingsProvider).value?.themeMode ?? 'system';
    return MaterialApp(
      title: 'yt-warper',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(Brightness.light),
      darkTheme: buildAppTheme(Brightness.dark),
      themeMode: switch (mode) {
        'dark' => ThemeMode.dark,
        'light' => ThemeMode.light,
        _ => ThemeMode.system,
      },
      home: const AppShell(),
    );
  }
}
