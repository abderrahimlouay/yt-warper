import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/empty_state.dart';

class InterestsScreen extends StatelessWidget {
  const InterestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.category_outlined,
      title: 'Topics and channels',
      message:
          'See which topics and channels you watch most and how your '
          'interests change over time. Topics are assigned on this device.',
    );
  }
}
