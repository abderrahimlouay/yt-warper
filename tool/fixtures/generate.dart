// Generates synthetic Takeout watch-history files for manual and performance
// testing (docs/TAKEOUT_IMPORT_SPEC.md §11). Contains no real data.
//
// Usage: dart run tool/fixtures/generate.dart <out-dir> [count ...]
// Default counts: 1000 100000 500000.
import 'dart:io';

import '../../test/support/synthetic_takeout.dart';

Future<void> main(List<String> args) async {
  if (args.isEmpty) {
    stderr.writeln(
      'Usage: dart run tool/fixtures/generate.dart <out-dir> [count ...]',
    );
    exit(64);
  }
  final out = Directory(args.first)..createSync(recursive: true);
  final counts = args.length > 1
      ? args.skip(1).map(int.parse).toList()
      : [1000, 100000, 500000];
  for (final n in counts) {
    final file = File('${out.path}/watch-history-$n.json');
    final records = SyntheticTakeout(seed: n).history(n);
    await file.writeAsString(SyntheticTakeout.encode(records));
    stdout.writeln(
      '${file.path}: $n records, ${(file.lengthSync() / 1e6).toStringAsFixed(1)} MB',
    );
  }
}
