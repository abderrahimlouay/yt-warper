import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/widgets/empty_state.dart';
import '../../analytics/domain/period.dart';
import 'wrapped_story_screen.dart';

/// Wrapped tab: choose a period, then play its story (USER_FLOWS §7).
class WrappedScreen extends ConsumerWidget {
  const WrappedScreen({super.key});

  void _open(BuildContext context, Period p) => Navigator.of(context).push(
    MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) => WrappedStoryScreen(period: p),
    ),
  );

  Future<void> _pickMonth(
    BuildContext context,
    DateTime first,
    DateTime last,
  ) async {
    final picked = await showDialog<MonthPeriod>(
      context: context,
      builder: (_) => _MonthPicker(first: first, last: last),
    );
    if (picked != null && context.mounted) _open(context, picked);
  }

  Future<void> _pickRange(
    BuildContext context,
    DateTime first,
    DateTime last,
  ) async {
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(first.year, first.month, first.day),
      lastDate: DateTime(last.year, last.month, last.day),
    );
    if (range == null || !context.mounted) return;
    final end = range.end.add(const Duration(days: 1));
    _open(
      context,
      CustomPeriod(
        (range.start.year, range.start.month, range.start.day),
        (end.year, end.month, end.day),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(libraryStatsProvider).value;
    if (stats == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (stats.isEmpty || stats.earliestMs == null) {
      return const EmptyState(
        icon: Icons.auto_awesome_outlined,
        title: 'Your recap',
        message:
            'Create a story-style recap for a month, a year, or all time once '
            'your history is imported.',
      );
    }
    final first = DateTime.fromMillisecondsSinceEpoch(stats.earliestMs!);
    final last = DateTime.fromMillisecondsSinceEpoch(stats.latestMs!);
    final now = DateTime.now();
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Create a recap', style: theme.textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(
          'A story of what you watched, made on this phone. Every number has '
          'an explanation on its card.',
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        for (var y = last.year; y >= first.year; y--)
          Card(
            child: ListTile(
              leading: const Icon(Icons.auto_awesome),
              title: Text('$y'),
              subtitle: Text(y == now.year ? 'Year so far' : 'Full year'),
              trailing: const Icon(Icons.play_arrow),
              onTap: () => _open(context, YearPeriod(y)),
            ),
          ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.all_inclusive),
            title: const Text('All time'),
            trailing: const Icon(Icons.play_arrow),
            onTap: () => _open(context, const AllTimePeriod()),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.calendar_month),
            title: const Text('A month'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _pickMonth(context, first, last),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.date_range),
            title: const Text('Custom range'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _pickRange(context, first, last),
          ),
        ),
      ],
    );
  }
}

class _MonthPicker extends StatefulWidget {
  const _MonthPicker({required this.first, required this.last});

  final DateTime first;
  final DateTime last;

  @override
  State<_MonthPicker> createState() => _MonthPickerState();
}

class _MonthPickerState extends State<_MonthPicker> {
  late int _year = widget.last.year;

  bool _enabled(int month) {
    final key = _year * 12 + month;
    return key >= widget.first.year * 12 + widget.first.month &&
        key <= widget.last.year * 12 + widget.last.month;
  }

  @override
  Widget build(BuildContext context) {
    final loc = MaterialLocalizations.of(context);
    return AlertDialog(
      title: Row(
        children: [
          IconButton(
            tooltip: 'Previous year',
            onPressed: _year > widget.first.year
                ? () => setState(() => _year--)
                : null,
            icon: const Icon(Icons.chevron_left),
          ),
          Expanded(child: Text('$_year', textAlign: TextAlign.center)),
          IconButton(
            tooltip: 'Next year',
            onPressed: _year < widget.last.year
                ? () => setState(() => _year++)
                : null,
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
      content: SizedBox(
        width: 300,
        child: GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          childAspectRatio: 2,
          children: [
            for (var m = 1; m <= 12; m++)
              TextButton(
                onPressed: _enabled(m)
                    ? () => Navigator.pop(context, MonthPeriod(_year, m))
                    : null,
                child: Text(
                  loc.formatMonthYear(DateTime(_year, m)).split(' ').first,
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}
