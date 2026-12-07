import 'dart:convert';
import 'dart:math';

/// Deterministic synthetic Takeout watch-history records
/// (docs/TAKEOUT_IMPORT_SPEC.md §3, §11). Never use real exports in tests.
///
/// Record shapes follow the community-observed format; see OPEN_QUESTIONS Q1.
class SyntheticTakeout {
  SyntheticTakeout({int seed = 42, this.prefix = 'Watched'})
    : _rng = Random(seed);

  final Random _rng;
  final String prefix;

  static const _alphabet =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_';

  static const _topics = [
    'Introduction to Deep Learning',
    'History of Al-Andalus',
    'Linux Privacy Guide',
    'تاريخ الأندلس',
    'Cooking pasta 🍝 at home',
    'Morning run vlog',
    'Quantum computing explained',
    'Chess endgame [Official Video] 4K',
  ];

  String _id(int length) => List.generate(
    length,
    (_) => _alphabet[_rng.nextInt(_alphabet.length)],
  ).join();

  late final List<({String name, String url})> _channels = [
    for (var i = 0; i < 40; i++)
      i.isEven
          ? (
              name: 'Synthetic Channel $i',
              url: 'https://www.youtube.com/channel/UC${_id(22)}',
            )
          : (
              name: 'Synthetic Handle $i',
              url: 'https://www.youtube.com/@synthetic$i',
            ),
  ];

  late final List<String> _videos = [for (var i = 0; i < 600; i++) _id(11)];

  static String isoUtc(int ms) =>
      DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true).toIso8601String();

  /// A normal watch record.
  Map<String, Object?> watch({
    required int ms,
    String? videoId,
    String? title,
    int? channel,
    String urlStyle = 'watch',
    bool music = false,
    bool ad = false,
  }) {
    final id = videoId ?? _videos[_rng.nextInt(_videos.length)];
    final ch = _channels[channel ?? _rng.nextInt(_channels.length)];
    final host = music ? 'music.youtube.com' : 'www.youtube.com';
    final url = switch (urlStyle) {
      'shorts' => 'https://www.youtube.com/shorts/$id',
      'youtu.be' => 'https://youtu.be/$id',
      _ => 'https://$host/watch?v=$id',
    };
    return {
      'header': music ? 'YouTube Music' : 'YouTube',
      'title': '$prefix ${title ?? _topics[_rng.nextInt(_topics.length)]}',
      'titleUrl': url,
      'subtitles': [
        {'name': ch.name, 'url': ch.url},
      ],
      'time': isoUtc(ms),
      'products': ['YouTube'],
      if (ad)
        'details': [
          {'name': 'From Google Ads'},
        ],
      'activityControls': ['YouTube watch history'],
    };
  }

  Map<String, Object?> removed({required int ms}) => {
    'header': 'YouTube',
    'title': '$prefix a video that has been removed',
    'time': isoUtc(ms),
    'products': ['YouTube'],
    'activityControls': ['YouTube watch history'],
  };

  Map<String, Object?> search({required int ms}) => {
    'header': 'YouTube',
    'title': 'Searched for synthetic query ${_rng.nextInt(1000)}',
    'titleUrl':
        'https://www.youtube.com/results?search_query=synthetic+${_rng.nextInt(1000)}',
    'time': isoUtc(ms),
    'products': ['YouTube'],
    'activityControls': ['YouTube search history'],
  };

  /// [count] records, newest first like Takeout, with a realistic mix:
  /// ~8% removed videos, ~3% ads, ~5% Music, some Shorts and youtu.be links.
  List<Map<String, Object?>> history(
    int count, {
    int endMs = 1798761600000, // 2027-01-01T00:00:00Z
    int stepMs = 17 * 60 * 1000,
  }) {
    final out = <Map<String, Object?>>[];
    for (var i = 0; i < count; i++) {
      final ms = endMs - i * stepMs - _rng.nextInt(60000);
      final roll = _rng.nextInt(100);
      if (roll < 8) {
        out.add(removed(ms: ms));
      } else if (roll < 11) {
        out.add(watch(ms: ms, ad: true));
      } else if (roll < 16) {
        out.add(watch(ms: ms, music: true));
      } else if (roll < 21) {
        out.add(watch(ms: ms, urlStyle: 'shorts'));
      } else if (roll < 23) {
        out.add(watch(ms: ms, urlStyle: 'youtu.be'));
      } else {
        out.add(watch(ms: ms));
      }
    }
    return out;
  }

  static String encode(List<Object?> records) => jsonEncode(records);
}
