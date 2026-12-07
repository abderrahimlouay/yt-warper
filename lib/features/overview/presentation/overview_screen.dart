import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/empty_state.dart';

class OverviewScreen extends StatelessWidget {
  const OverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.upload_file_outlined,
      title: 'No viewing history yet',
      message:
          'Import your Google Takeout watch history to see your statistics. '
          'Everything stays on this device.',
      footnote: 'Import is not available in this build yet.',
    );
  }
}
