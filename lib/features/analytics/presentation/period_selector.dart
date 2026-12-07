import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';
import '../application/analytics_providers.dart';
import '../domain/period.dart';

String periodLabel(BuildContext context, Period p) => switch (p) {
  MonthPeriod(:final year, :final month) => MaterialLocalizations.of(
    context,
  ).formatMonthYear(DateTime(year, month)),
  YearPeriod(:final year) => '$year',
  AllTimePeriod() => 'All time',
  CustomPeriod() => 'Custom range',
};

/// Month / Year / All time with previous-next navigation, bounded by the
/// imported data (UI_UX_SPEC §5).
class PeriodSelector extends ConsumerWidget {
  const PeriodSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final period = ref.watch(selectedPeriodProvider);
    final notifier = ref.read(selectedPeriodProvider.notifier);
    final stats = ref.watch(libraryStatsProvider).value;
    final first = stats?.earliestMs == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(stats!.earliestMs!);
    final last = stats?.latestMs == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(stats!.latestMs!);

    final kind = switch (period) {
      MonthPeriod() => 'month',
      YearPeriod() => 'year',
      _ => 'all',
    };

    Period? prev;
    Period? next;
    if (period is MonthPeriod && first != null && last != null) {
      final p = period.previous as MonthPeriod;
      final n = period.next;
      if (p.year * 12 + p.month >= first.year * 12 + first.month) prev = p;
      if (n.year * 12 + n.month <= last.year * 12 + last.month) next = n;
    } else if (period is YearPeriod && first != null && last != null) {
      if (period.year - 1 >= first.year) prev = YearPeriod(period.year - 1);
      if (period.year + 1 <= last.year) next = YearPeriod(period.year + 1);
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        children: [
          SegmentedButton<String>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: 'month', label: Text('Month')),
              ButtonSegment(value: 'year', label: Text('Year')),
              ButtonSegment(value: 'all', label: Text('All time')),
            ],
            selected: {kind},
            onSelectionChanged: (s) {
              final anchor = switch (period) {
                MonthPeriod(:final year, :final month) => DateTime(year, month),
                YearPeriod(:final year) =>
                  last != null && last.year == year ? last : DateTime(year, 12),
                _ => last ?? DateTime.now(),
              };
              notifier.set(switch (s.first) {
                'month' => MonthPeriod(anchor.year, anchor.month),
                'year' => YearPeriod(anchor.year),
                _ => const AllTimePeriod(),
              });
            },
          ),
          if (kind != 'all')
            Row(
              children: [
                IconButton(
                  tooltip: 'Previous',
                  icon: const Icon(Icons.chevron_left),
                  onPressed: prev == null ? null : () => notifier.set(prev!),
                ),
                Expanded(
                  child: Text(
                    periodLabel(context, period),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  tooltip: 'Next',
                  icon: const Icon(Icons.chevron_right),
                  onPressed: next == null ? null : () => notifier.set(next!),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
