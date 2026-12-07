import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/empty_state.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.history,
      title: 'Your watch events will appear here',
      message:
          'After an import you can search and browse every recorded watch '
          'event, newest first.',
    );
  }
}
