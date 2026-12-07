import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../ai/application/ai_service.dart';
import '../../ai/domain/local_inference_engine.dart';
import '../domain/wrapped_builder.dart';
import '../domain/wrapped_facts.dart';

/// True when a compatible language model is enabled.
final llmEnabledProvider = Provider<bool>((ref) {
  final models = ref.watch(modelsProvider).value ?? const [];
  return models.any(
    (m) => m.kind == 'llm' && m.enabled && m.status == 'compatible',
  );
});

/// Shows an AI-written summary of a Wrapped (ADR-018). The text is plain,
/// validated, labelled as AI-generated, and never part of shared images.
Future<void> showAiSummary(
  BuildContext context,
  List<WrappedCard> cards,
  String periodLabel,
) => showModalBottomSheet<void>(
  context: context,
  showDragHandle: true,
  isScrollControlled: true,
  builder: (_) =>
      _AiSummarySheet(facts: wrappedSummaryFacts(cards, periodLabel)),
);

class _AiSummarySheet extends ConsumerStatefulWidget {
  const _AiSummarySheet({required this.facts});

  final Map<String, Object?> facts;

  @override
  ConsumerState<_AiSummarySheet> createState() => _AiSummarySheetState();
}

class _AiSummarySheetState extends ConsumerState<_AiSummarySheet> {
  late final Future<String?> _summary = ref
      .read(aiJobProvider.notifier)
      .summarize(widget.facts);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: FutureBuilder<String?>(
          future: _summary,
          builder: (context, snap) {
            final Widget body;
            if (snap.connectionState != ConnectionState.done) {
              body = const Row(
                children: [
                  SizedBox.square(
                    dimension: 24,
                    child: CircularProgressIndicator(),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'Writing a summary on this phone. This can take a '
                      'minute.',
                    ),
                  ),
                ],
              );
            } else if (snap.error is InferenceException) {
              body = Text((snap.error! as InferenceException).message);
            } else if (snap.hasError || snap.data == null) {
              body = const Text(
                'The model did not write a summary that matches your '
                'numbers, so none is shown.',
              );
            } else {
              body = Semantics(
                label: 'AI-generated summary',
                child: Text(snap.data!, style: theme.textTheme.bodyLarge),
              );
            }
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Summary', style: theme.textTheme.titleLarge),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.auto_awesome_outlined,
                      size: 16,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'AI-generated on this phone from the numbers in this '
                        'recap. It may be wrong, and it is not included when '
                        'you share a card.',
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                body,
              ],
            );
          },
        ),
      ),
    );
  }
}
