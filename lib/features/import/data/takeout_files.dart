import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A Takeout file the user picked, copied into app-private cache by the
/// Android side (TakeoutFiles.kt). [paths] are the candidate JSON files.
class PickedTakeout {
  const PickedTakeout({
    required this.displayName,
    required this.sizeBytes,
    required this.kind,
    required this.paths,
    required this.htmlHistoryEntries,
  });

  factory PickedTakeout.fromMap(Map<Object?, Object?> map) {
    final files = map['files'];
    final kind = map['kind'];
    if (files is! List<Object?> ||
        !files.every((f) => f is String) ||
        kind is! String) {
      throw const FormatException('Unexpected picker payload');
    }
    final size = map['sizeBytes'];
    final html = map['htmlHistoryEntries'];
    final name = map['displayName'];
    return PickedTakeout(
      displayName: name is String && name.isNotEmpty ? name : 'Takeout file',
      sizeBytes: size is int ? size : null,
      kind: kind,
      paths: files.cast<String>(),
      htmlHistoryEntries: html is int ? html : 0,
    );
  }

  final String displayName;
  final int? sizeBytes;

  /// `zip` or `file`.
  final String kind;
  final List<String> paths;
  final int htmlHistoryEntries;
}

/// Platform file operations. Every call is user-initiated and local.
abstract interface class TakeoutFilesApi {
  /// Opens the system document picker. Null when the user cancels.
  Future<PickedTakeout?> pickTakeout();

  /// Deletes the copied import files from cache.
  Future<void> clearImportCache();

  /// Lets the user choose where to save [path]. False when cancelled.
  Future<bool> exportFile(String path, String suggestedName, String mimeType);

  /// Hands a watch URL to another app (YouTube or a browser) via an Android
  /// intent. This app makes no request itself (ADR-011).
  Future<bool> openYouTubeVideo(String videoId);

  /// Opens the Android share sheet for a PNG in the app's cache/share/.
  Future<bool> shareImage(String path);
}

class MethodChannelTakeoutFiles implements TakeoutFilesApi {
  const MethodChannelTakeoutFiles();

  static const MethodChannel _channel = MethodChannel('yt_warper/files');

  @override
  Future<PickedTakeout?> pickTakeout() async {
    final result = await _channel.invokeMapMethod<Object?, Object?>(
      'pickTakeout',
    );
    return result == null ? null : PickedTakeout.fromMap(result);
  }

  @override
  Future<void> clearImportCache() =>
      _channel.invokeMethod<void>('clearImportCache');

  @override
  Future<bool> exportFile(
    String path,
    String suggestedName,
    String mimeType,
  ) async =>
      await _channel.invokeMethod<bool>('exportFile', {
        'path': path,
        'suggestedName': suggestedName,
        'mimeType': mimeType,
      }) ??
      false;

  @override
  Future<bool> shareImage(String path) async =>
      await _channel.invokeMethod<bool>('shareImage', {'path': path}) ?? false;

  @override
  Future<bool> openYouTubeVideo(String videoId) async =>
      await _channel.invokeMethod<bool>('openYouTubeVideo', {
        'videoId': videoId,
      }) ??
      false;
}

final takeoutFilesApiProvider = Provider<TakeoutFilesApi>(
  (ref) => const MethodChannelTakeoutFiles(),
);
