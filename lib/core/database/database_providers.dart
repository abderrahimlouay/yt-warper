import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

/// The single app database. Tests override this with an in-memory database.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  // An import interrupted by a crash or process kill is reported as failed;
  // its committed batches remain and re-importing completes it.
  db.markInterruptedImports().ignore();
  return db;
});

final libraryStatsProvider = StreamProvider<LibraryStats>(
  (ref) => ref.watch(appDatabaseProvider).watchLibraryStats(),
);

final importsProvider = StreamProvider<List<ImportRow>>(
  (ref) => ref.watch(appDatabaseProvider).watchImports(),
);
