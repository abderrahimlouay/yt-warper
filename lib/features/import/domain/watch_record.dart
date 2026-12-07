import 'dart:convert';

import 'package:crypto/crypto.dart';

import 'youtube_urls.dart';

/// Product a record belongs to (TAKEOUT_IMPORT_SPEC §4).
enum Product {
  youtube('youtube'),
  youtubeMusic('youtube_music');

  const Product(this.dbValue);
  final String dbValue;

  static Product fromDb(String value) =>
      Product.values.firstWhere((p) => p.dbValue == value);
}

/// A normalised watch event ready to be stored. Contains no derived duration.
class WatchRecord {
  const WatchRecord({
    required this.eventKey,
    required this.watchedAtUtcMs,
    required this.rawTime,
    required this.product,
    required this.isAd,
    this.videoId,
    this.title,
    this.channelKey,
    this.youtubeChannelId,
    this.channelName,
  });

  final String eventKey;
  final int watchedAtUtcMs;
  final String rawTime;
  final Product product;
  final bool isAd;

  /// Null for removed/unavailable videos (no usable `titleUrl`).
  final String? videoId;

  /// Video title with the localised "Watched" prefix stripped when detected.
  final String? title;
  final String? channelKey;
  final String? youtubeChannelId;
  final String? channelName;

  String? get videoKey => videoId == null ? null : 'yt:$videoId';
}

/// Why a raw record was not turned into a [WatchRecord].
enum SkipReason { notAnObject, invalidTime, notYoutube, notAVideoLink }

/// Maximum length kept for any text field (TAKEOUT_IMPORT_SPEC §8).
const int maxTextLength = 2000;

String _cap(String s) =>
    s.length > maxTextLength ? s.substring(0, maxTextLength) : s;

final RegExp _hasOffset = RegExp(
  r'(Z|[+-]\d{2}:?\d{2})$',
  caseSensitive: false,
);

/// Parses a Takeout timestamp to UTC epoch milliseconds. Timestamps without an
/// offset are treated as UTC (TAKEOUT_IMPORT_SPEC §6).
int? parseTakeoutTime(String raw) {
  final s = raw.trim();
  if (s.isEmpty) return null;
  final parsed = DateTime.tryParse(_hasOffset.hasMatch(s) ? s : '${s}Z');
  return parsed?.toUtc().millisecondsSinceEpoch;
}

String normalizeForKey(String s) =>
    s.trim().replaceAll(RegExp(r'\s+'), ' ').toLowerCase();

/// Deterministic identity of a watch event across imports (ADR-007).
///
/// With a video ID: product + UTC milliseconds + video ID. The title is left
/// out because it can differ between exports for the same event. Without a
/// video ID: product + milliseconds + normalised title.
String computeEventKey({
  required Product product,
  required int watchedAtUtcMs,
  String? videoId,
  String? rawTitle,
}) {
  final identity = videoId != null
      ? 'yt:$videoId'
      : 'none|${normalizeForKey(rawTitle ?? '')}';
  final input = 'v1|${product.dbValue}|$watchedAtUtcMs|$identity';
  return sha256.convert(utf8.encode(input)).toString();
}

String? _string(Object? v) => v is String ? v : null;

List<Object?> _list(Object? v) => v is List<Object?> ? v : const [];

/// Detects the product of a record from `header`, `products` and the URL.
Product? detectProduct(Map<String, Object?> rec, String? titleUrl) {
  final header = _string(rec['header']) ?? '';
  final products = _list(rec['products']).whereType<String>();
  if (header == 'YouTube Music' ||
      products.contains('YouTube Music') ||
      (titleUrl != null && isMusicUrl(titleUrl))) {
    return Product.youtubeMusic;
  }
  if (header.startsWith('YouTube') ||
      products.any((p) => p.startsWith('YouTube'))) {
    return Product.youtube;
  }
  return null;
}

bool _isAd(Map<String, Object?> rec) {
  for (final d in _list(rec['details'])) {
    if (d is Map<String, Object?>) {
      final name = _string(d['name']) ?? '';
      if (name.toLowerCase().contains('google ads')) return true;
    }
  }
  return false;
}

/// Result of normalising one raw record: either a record or a skip reason.
typedef NormalizeResult = ({WatchRecord? record, SkipReason? skip});

/// Converts one raw Takeout record into a [WatchRecord].
///
/// [titlePrefix] is the localised prefix detected for the whole file (see
/// `detectTitlePrefix`); it is stripped from video titles when present.
NormalizeResult normalizeRecord(Object? raw, {String? titlePrefix}) {
  if (raw is! Map<String, Object?>) {
    return (record: null, skip: SkipReason.notAnObject);
  }
  final rawTime = _string(raw['time']);
  final ms = rawTime == null ? null : parseTakeoutTime(rawTime);
  if (rawTime == null || ms == null) {
    return (record: null, skip: SkipReason.invalidTime);
  }
  final titleUrl = _string(raw['titleUrl']);
  final product = detectProduct(raw, titleUrl);
  if (product == null) return (record: null, skip: SkipReason.notYoutube);

  String? videoId;
  if (titleUrl != null) {
    switch (classifyUrl(titleUrl)) {
      case YoutubeUrlKind.video:
        videoId = extractVideoId(titleUrl);
      case YoutubeUrlKind.other:
      case YoutubeUrlKind.notYoutube:
        return (record: null, skip: SkipReason.notAVideoLink);
    }
  }

  final rawTitle = _string(raw['title']);
  String? title;
  if (videoId != null && rawTitle != null) {
    title = _cap(stripTitlePrefix(rawTitle, titlePrefix));
  }

  String? channelKey;
  String? youtubeChannelId;
  String? channelName;
  final subtitles = _list(raw['subtitles']);
  if (videoId != null && subtitles.isNotEmpty) {
    final first = subtitles.first;
    if (first is Map<String, Object?>) {
      final name = _string(first['name']);
      final url = _string(first['url']);
      final fromUrl = url == null ? null : channelKeyFromUrl(url);
      if (fromUrl != null) {
        channelKey = fromUrl.key;
        youtubeChannelId = fromUrl.youtubeChannelId;
      } else if (name != null && name.trim().isNotEmpty) {
        channelKey = 'n:${sha256.convert(utf8.encode(normalizeForKey(name)))}';
      }
      if (name != null && name.trim().isNotEmpty) channelName = _cap(name);
    }
  }

  return (
    record: WatchRecord(
      eventKey: computeEventKey(
        product: product,
        watchedAtUtcMs: ms,
        videoId: videoId,
        rawTitle: rawTitle,
      ),
      watchedAtUtcMs: ms,
      rawTime: _cap(rawTime),
      product: product,
      isAd: _isAd(raw),
      videoId: videoId,
      title: title,
      channelKey: channelKey,
      youtubeChannelId: youtubeChannelId,
      channelName: channelName,
    ),
    skip: null,
  );
}

/// Removes [prefix] (plus the following space) from the start of [title].
String stripTitlePrefix(String title, String? prefix) {
  if (prefix == null || prefix.isEmpty) return title;
  final withSpace = '$prefix ';
  return title.startsWith(withSpace)
      ? title.substring(withSpace.length)
      : title;
}

/// Prefixes confirmed for known locales. English "Watched" is
/// community-observed (TAKEOUT_IMPORT_SPEC §2); extend only with evidence.
const Set<String> knownTitlePrefixes = {'Watched'};

/// Accumulates title statistics to detect the localised action prefix
/// ("Watched", "A regardé", …) without depending on a language table: a one-
/// or two-word prefix shared by at least [threshold] of video titles.
///
/// Rules, in order:
/// 1. A known single-word prefix ([knownTitlePrefixes]) that reaches the
///    threshold wins, so "Watched Minecraft …" never becomes a prefix.
/// 2. Otherwise a two-word prefix reaching the threshold (e.g. "A regardé").
/// 3. Otherwise a one-word prefix reaching the threshold.
/// 4. With fewer than [minSamples] titles, only a known prefix is used, and
///    only if every sampled title starts with it.
class TitlePrefixDetector {
  TitlePrefixDetector({this.threshold = 0.9, this.minSamples = 5});

  final double threshold;
  final int minSamples;
  int _total = 0;
  final Map<String, int> _one = {};
  final Map<String, int> _two = {};

  void add(String title) {
    final words = title.trim().split(RegExp(r'\s+'));
    if (words.length < 2) return;
    _total++;
    _one.update(words[0], (n) => n + 1, ifAbsent: () => 1);
    if (words.length >= 3) {
      final two = '${words[0]} ${words[1]}';
      _two.update(two, (n) => n + 1, ifAbsent: () => 1);
    }
  }

  String? get prefix {
    if (_total == 0) return null;
    if (_total < minSamples) {
      for (final known in knownTitlePrefixes) {
        if (_one[known] == _total) return known;
      }
      return null;
    }
    bool reaches(int count) => count >= threshold * _total;
    for (final known in knownTitlePrefixes) {
      if (reaches(_one[known] ?? 0)) return known;
    }
    String? best(Map<String, int> counts) {
      String? key;
      var max = 0;
      counts.forEach((k, v) {
        if (v > max) {
          max = v;
          key = k;
        }
      });
      return key != null && reaches(max) ? key : null;
    }

    return best(_two) ?? best(_one);
  }
}
