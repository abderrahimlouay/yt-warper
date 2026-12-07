/// What the installed package declares, as reported by Android's package
/// manager. Used to show the user the app's network and backup status
/// (PRODUCT_REQUIREMENTS FR-33, US-7).
class PrivacyStatus {
  const PrivacyStatus({
    required this.requestedPermissions,
    required this.allowBackup,
    required this.debuggable,
  });

  /// Parses the platform-channel payload. Throws [FormatException] on any
  /// unexpected shape rather than guessing.
  factory PrivacyStatus.fromMap(Map<Object?, Object?> map) {
    final permissions = map['requestedPermissions'];
    final allowBackup = map['allowBackup'];
    final debuggable = map['debuggable'];
    if (permissions is! List<Object?> ||
        !permissions.every((p) => p is String) ||
        allowBackup is! bool ||
        debuggable is! bool) {
      throw const FormatException('Unexpected privacy status payload');
    }
    return PrivacyStatus(
      requestedPermissions: List.unmodifiable(permissions.cast<String>()),
      allowBackup: allowBackup,
      debuggable: debuggable,
    );
  }

  /// Permissions that would let the app use the network (ADR-002).
  static const Set<String> networkPermissions = {
    'android.permission.INTERNET',
    'android.permission.ACCESS_NETWORK_STATE',
    'android.permission.ACCESS_WIFI_STATE',
    'android.permission.CHANGE_NETWORK_STATE',
  };

  final List<String> requestedPermissions;
  final bool allowBackup;
  final bool debuggable;

  Set<String> get requestedNetworkPermissions =>
      requestedPermissions.where(networkPermissions.contains).toSet();

  bool get canUseInternet =>
      requestedPermissions.contains('android.permission.INTERNET');
}
