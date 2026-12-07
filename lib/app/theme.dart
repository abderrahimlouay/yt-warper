import 'package:material_ui/material_ui.dart';

/// Brand seed: a deep red-coral. Deliberately not YouTube's brand red
/// (docs/UI_UX_SPEC.md §2).
const Color brandSeedColor = Color(0xFFD9573F);

/// Builds the app theme for [brightness] from the brand seed.
///
/// Android dynamic color is deferred until the `dynamic_color` package has
/// been verified (docs/TECHNICAL_ARCHITECTURE.md §5).
ThemeData buildAppTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: brandSeedColor,
    brightness: brightness,
  );
  return ThemeData(
    colorScheme: scheme,
    cardTheme: CardThemeData(
      elevation: 0,
      color: scheme.surfaceContainer,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}
