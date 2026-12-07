import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/empty_state.dart';

class WrappedScreen extends StatelessWidget {
  const WrappedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.auto_awesome_outlined,
      title: 'Your recap',
      message:
          'Create a story-style recap for a month, a year, or all time once '
          'your history is imported.',
    );
  }
}
