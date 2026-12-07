import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether a screen reader (touch exploration) is on. Flutter's
/// `accessibleNavigation` is also set by unrelated accessibility services
/// such as screen-time apps, so it is not used to switch layouts.
final screenReaderProvider = FutureProvider<bool>((ref) async {
  try {
    return await const MethodChannel('yt_warper/privacy')
            .invokeMethod<bool>('isTouchExplorationEnabled') ??
        false;
  } on MissingPluginException {
    return false;
  } on PlatformException {
    return false;
  }
});
