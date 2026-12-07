/// Parsing of YouTube URLs found in Takeout records
/// (docs/TAKEOUT_IMPORT_SPEC.md §5). Pure functions, no I/O.
library;

final RegExp _videoIdPattern = RegExp(r'^[A-Za-z0-9_-]{11}$');
final RegExp _channelIdPattern = RegExp(r'^UC[A-Za-z0-9_-]{22}$');

const Set<String> _youtubeHosts = {
  'youtube.com',
  'www.youtube.com',
  'm.youtube.com',
  'music.youtube.com',
  'youtu.be',
  'www.youtu.be',
};

bool isValidVideoId(String id) => _videoIdPattern.hasMatch(id);

Uri? _parse(String url) {
  final uri = Uri.tryParse(url.trim());
  if (uri == null || !uri.hasAuthority) return null;
  if (!_youtubeHosts.contains(uri.host.toLowerCase())) return null;
  return uri;
}

/// Kind of YouTube URL, used to tell watch history apart from e.g. search
/// history records, which link to result pages instead of videos.
enum YoutubeUrlKind { video, other, notYoutube }

YoutubeUrlKind classifyUrl(String url) {
  final uri = _parse(url);
  if (uri == null) return YoutubeUrlKind.notYoutube;
  return extractVideoId(url) != null
      ? YoutubeUrlKind.video
      : YoutubeUrlKind.other;
}

/// Extracts the 11-character video ID, or null.
///
/// Accepts `/watch?v=`, `youtu.be/<id>`, `/shorts/<id>`, `/live/<id>`,
/// `/embed/<id>` on youtube.com, m.youtube.com and music.youtube.com.
String? extractVideoId(String url) {
  final uri = _parse(url);
  if (uri == null) return null;
  final host = uri.host.toLowerCase();
  final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
  String? candidate;
  if (host.endsWith('youtu.be')) {
    candidate = segments.isNotEmpty ? segments.first : null;
  } else if (segments.isNotEmpty && segments.first == 'watch') {
    candidate = uri.queryParameters['v'];
  } else if (segments.length >= 2 &&
      const {'shorts', 'live', 'embed'}.contains(segments.first)) {
    candidate = segments[1];
  }
  if (candidate == null || !isValidVideoId(candidate)) return null;
  return candidate;
}

/// Whether the URL points at YouTube Music.
bool isMusicUrl(String url) =>
    _parse(url)?.host.toLowerCase() == 'music.youtube.com';

/// Identity of a channel derived from its URL (TAKEOUT_IMPORT_SPEC §4):
/// `c:<UC id>` for channel IDs, `h:<handle>` for @handles. Returns null if the
/// URL carries neither.
({String key, String? youtubeChannelId})? channelKeyFromUrl(String url) {
  final uri = _parse(url);
  if (uri == null) return null;
  final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
  if (segments.length >= 2 && segments.first == 'channel') {
    final id = segments[1];
    if (_channelIdPattern.hasMatch(id)) {
      return (key: 'c:$id', youtubeChannelId: id);
    }
  }
  if (segments.isNotEmpty && segments.first.startsWith('@')) {
    final handle = segments.first.substring(1).toLowerCase();
    if (handle.isNotEmpty) return (key: 'h:$handle', youtubeChannelId: null);
  }
  return null;
}
