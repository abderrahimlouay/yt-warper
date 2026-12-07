import 'package:flutter_test/flutter_test.dart';
import 'package:yt_warper/features/settings/domain/privacy_status.dart';

void main() {
  group('PrivacyStatus.fromMap', () {
    test('parses a release-like payload with no network permissions', () {
      final s = PrivacyStatus.fromMap(const {
        'requestedPermissions': <Object?>[
          'io.github.abderrahimlouay.yt_warper.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION',
        ],
        'allowBackup': false,
        'debuggable': false,
      });
      expect(s.canUseInternet, isFalse);
      expect(s.requestedNetworkPermissions, isEmpty);
      expect(s.allowBackup, isFalse);
    });

    test('detects network permissions', () {
      final s = PrivacyStatus.fromMap(const {
        'requestedPermissions': <Object?>[
          'android.permission.INTERNET',
          'android.permission.ACCESS_NETWORK_STATE',
        ],
        'allowBackup': false,
        'debuggable': true,
      });
      expect(s.canUseInternet, isTrue);
      expect(s.requestedNetworkPermissions, hasLength(2));
    });

    test('rejects malformed payloads', () {
      expect(
        () => PrivacyStatus.fromMap(const {'requestedPermissions': 'x'}),
        throwsFormatException,
      );
      expect(
        () => PrivacyStatus.fromMap(const {
          'requestedPermissions': <Object?>[1],
          'allowBackup': false,
          'debuggable': false,
        }),
        throwsFormatException,
      );
      expect(
        () => PrivacyStatus.fromMap(const {
          'requestedPermissions': <Object?>[],
          'allowBackup': 'no',
          'debuggable': false,
        }),
        throwsFormatException,
      );
    });
  });
}
