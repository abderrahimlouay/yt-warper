import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/privacy_status.dart';

/// Reads the app's own privacy-relevant configuration.
abstract interface class PrivacyStatusSource {
  Future<PrivacyStatus> load();
}

/// Reads the status from the Android package manager via a platform channel
/// (see MainActivity.kt). No network access is involved.
class MethodChannelPrivacyStatusSource implements PrivacyStatusSource {
  const MethodChannelPrivacyStatusSource();

  static const MethodChannel _channel = MethodChannel('yt_warper/privacy');

  @override
  Future<PrivacyStatus> load() async {
    final result = await _channel.invokeMapMethod<Object?, Object?>(
      'getPrivacyStatus',
    );
    if (result == null) {
      throw const FormatException('Empty privacy status payload');
    }
    return PrivacyStatus.fromMap(result);
  }
}

final privacyStatusSourceProvider = Provider<PrivacyStatusSource>(
  (ref) => const MethodChannelPrivacyStatusSource(),
);

final privacyStatusProvider = FutureProvider<PrivacyStatus>(
  (ref) => ref.watch(privacyStatusSourceProvider).load(),
);
