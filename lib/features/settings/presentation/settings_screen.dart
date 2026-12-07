import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/privacy_status_source.dart';
import '../domain/privacy_status.dart';
import 'data_section.dart';
import 'preferences_section.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: const [
          PreferencesSection(),
          _SectionHeader('Privacy'),
          _PrivacySection(),
          _SectionHeader('Your data'),
          DataSection(),
          _SectionHeader('About'),
          ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('yt-warper'),
            subtitle: Text(
              'A private recap of your YouTube watch history. '
              'No account, no cloud, no tracking.',
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        text,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}

class _PrivacySection extends ConsumerWidget {
  const _PrivacySection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(privacyStatusProvider);
    return status.when(
      loading: () => const ListTile(
        leading: Icon(Icons.shield_outlined),
        title: Text('Checking privacy status…'),
      ),
      error: (_, _) => const ListTile(
        leading: Icon(Icons.error_outline),
        title: Text('Privacy status unavailable'),
        subtitle: Text('The app could not read its own configuration.'),
      ),
      data: (s) => Column(
        children: [
          _networkTile(context, s),
          _backupTile(context, s),
          const ListTile(
            leading: Icon(Icons.phone_android_outlined),
            title: Text('Stored only on this device'),
            subtitle: Text(
              'Your history, statistics and topics never leave this phone '
              'unless you export or share them yourself.',
            ),
          ),
        ],
      ),
    );
  }

  Widget _networkTile(BuildContext context, PrivacyStatus s) {
    final error = Theme.of(context).colorScheme.error;
    if (!s.canUseInternet && s.requestedNetworkPermissions.isEmpty) {
      return const ListTile(
        leading: Icon(Icons.wifi_off_outlined),
        title: Text('No internet permission'),
        subtitle: Text(
          'Android does not allow this app to use the network at all.',
        ),
      );
    }
    if (s.debuggable) {
      return const ListTile(
        leading: Icon(Icons.developer_mode_outlined),
        title: Text('Developer build'),
        subtitle: Text(
          'This debug build has network permission for Flutter developer '
          'tools only. Release builds have none.',
        ),
      );
    }
    return ListTile(
      leading: Icon(Icons.warning_amber_outlined, color: error),
      title: Text('Network permission present', style: TextStyle(color: error)),
      subtitle: const Text(
        'This build should not have network access. Please report it.',
      ),
    );
  }

  Widget _backupTile(BuildContext context, PrivacyStatus s) {
    if (!s.allowBackup) {
      return const ListTile(
        leading: Icon(Icons.cloud_off_outlined),
        title: Text('Backup disabled'),
        subtitle: Text(
          'Your history is never copied to cloud backup or to a new device.',
        ),
      );
    }
    final error = Theme.of(context).colorScheme.error;
    return ListTile(
      leading: Icon(Icons.warning_amber_outlined, color: error),
      title: Text('Backup enabled', style: TextStyle(color: error)),
      subtitle: const Text('This build should have backup disabled.'),
    );
  }
}
