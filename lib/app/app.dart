import 'package:material_ui/material_ui.dart';

import 'shell.dart';
import 'theme.dart';

/// Root widget. Dark-first Material 3 theme that follows the system setting
/// (docs/UI_UX_SPEC.md §2).
class YtWarperApp extends StatelessWidget {
  const YtWarperApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'yt-warper',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(Brightness.light),
      darkTheme: buildAppTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      home: const AppShell(),
    );
  }
}
