import 'dart:async';
import 'dart:isolate';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../ai/application/ai_service.dart';
import '../data/classification_store.dart';
import '../domain/rules_classifier.dart';

/// Runs the rules tier over every video whose inputs changed, then channel
/// propagation. Works with no model installed (ADR-008).
class ClassificationService {
  ClassificationService(this._db);

  final AppDatabase _db;

  static const int _writeChunk = 1000;

  Future<({int classified, int propagated})> runRules({
    bool force = false,
  }) async {
    final inputs = await _db.videosForRules();
    final writes = await Isolate.run(
      () => computeRulesWrites(inputs, force: force),
      debugName: 'rules-classifier',
    );
    final now = DateTime.now().millisecondsSinceEpoch;
    for (var i = 0; i < writes.length; i += _writeChunk) {
      final end = i + _writeChunk > writes.length
          ? writes.length
          : i + _writeChunk;
      await _db.writeRulesResults(writes.sublist(i, end), now);
    }
    final propagated = await _db.propagateChannelTopics();
    return (classified: writes.length, propagated: propagated);
  }
}

/// Pure computation, run in a background isolate.
List<RulesWrite> computeRulesWrites(
  List<VideoClassInput> inputs, {
  bool force = false,
}) {
  final classifier = RulesClassifier();
  final out = <RulesWrite>[];
  for (final v in inputs) {
    final hash = RulesClassifier.inputHash(
      title: v.title,
      channelName: v.channelName,
      product: v.product,
    );
    if (!force && hash == v.currentHash) continue;
    final r = classifier.classify(
      title: v.title,
      channelName: v.channelName,
      product: v.product,
    );
    out.add((
      videoId: v.videoId,
      inputHash: hash,
      topicSlug: r.topicSlug,
      confidence: r.confidence,
      score: r.score,
      tags: r.tags,
      rationale: r.rationale,
    ));
  }
  return out;
}

/// Status of the background topic detection.
class ClassificationStatus {
  const ClassificationStatus({this.running = false, this.lastClassified});

  final bool running;
  final int? lastClassified;
}

class ClassificationRunner extends Notifier<ClassificationStatus> {
  @override
  ClassificationStatus build() => const ClassificationStatus();

  /// Runs the rules tier; concurrent calls are coalesced.
  Future<void> run({bool force = false}) async {
    if (state.running) return;
    state = ClassificationStatus(
      running: true,
      lastClassified: state.lastClassified,
    );
    try {
      final result = await ClassificationService(ref.read(appDatabaseProvider))
          .runRules(force: force);
      state = ClassificationStatus(lastClassified: result.classified);
      // Then the optional embedding tier, if a model is enabled.
      unawaited(
        ref.read(aiJobProvider.notifier).run().catchError((Object _) {}),
      );
    } on Object {
      state = ClassificationStatus(lastClassified: state.lastClassified);
      rethrow;
    }
  }
}

final classificationRunnerProvider =
    NotifierProvider<ClassificationRunner, ClassificationStatus>(
      ClassificationRunner.new,
    );
