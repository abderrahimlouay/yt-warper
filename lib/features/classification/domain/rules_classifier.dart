import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../../import/domain/watch_record.dart';
import 'seed_taxonomy.dart';

/// Result of the rules tier for one video (AI_AND_TOPIC_CLASSIFICATION §4,
/// Tier 0). Deterministic: the same inputs always give the same output.
class RulesResult {
  const RulesResult({
    required this.topicSlug,
    required this.confidence,
    required this.score,
    required this.tags,
    required this.rationale,
  });

  /// Null means insufficient evidence; no topic is guessed.
  final String? topicSlug;

  /// high / medium / low
  final String confidence;
  final double score;

  /// Up to [RulesClassifier.maxTags] display tags.
  final List<String> tags;
  final String rationale;

  bool get insufficientEvidence => topicSlug == null;
}

/// Keyword/lexicon classifier over title and channel name.
class RulesClassifier {
  RulesClassifier([List<SeedCategory> taxonomy = seedTaxonomy]) {
    void index(String slug, String raw) {
      final kw = normalizeText(raw);
      if (kw.isEmpty) return;
      final entry = (slug: slug, keyword: kw, display: raw);
      if (kw.contains(' ')) {
        _phrases.add(entry);
      } else {
        (_words[kw] ??= []).add(entry);
      }
    }

    for (final category in taxonomy) {
      _categoryTopics[category.slug] = [
        for (final t in category.topics) t.slug,
      ];
      for (final raw in category.keywords) {
        index(category.slug, raw);
      }
      for (final topic in category.topics) {
        _categoryOf[topic.slug] = category.slug;
        for (final raw in topic.keywords) {
          index(topic.slug, raw);
        }
      }
    }
  }

  final Map<String, String> _categoryOf = {};
  final Map<String, List<String>> _categoryTopics = {};

  /// Share of a category keyword's weight credited to each of its topics.
  static const double categorySupport = 0.5;

  static const int maxTags = 5;

  /// Weight of a keyword found in the title / the channel name.
  static const double titleWeight = 1;
  static const double channelWeight = 0.6;

  /// Minimum score for a topic, and minimum lead over the runner-up.
  static const double minScore = 1;
  static const double minMargin = 0.5;

  final Map<String, List<({String slug, String keyword, String display})>>
  _words = {};
  final List<({String slug, String keyword, String display})> _phrases = [];

  static final RegExp _token = RegExp(
    r"[\p{L}\p{M}\p{N}+#.'&-]+",
    unicode: true,
  );
  static final RegExp _trimPunct = RegExp(r"^[.'&#-]+|[.'&-]+$");

  /// Lowercase, collapse whitespace, keep letters/digits and a few joiners
  /// used in keywords (c++, c#, node.js, al-andalus, q&a).
  static String normalizeText(String s) => _token
      .allMatches(s.toLowerCase())
      .map((m) => m.group(0)!.replaceAll(_trimPunct, ''))
      .where((t) => t.isNotEmpty)
      .join(' ');

  /// Cache key for the rules tier: inputs plus lexicon and taxonomy versions.
  static String inputHash({
    required String? title,
    required String? channelName,
    required Product product,
  }) => sha256
      .convert(
        utf8.encode(
          'rules|$lexiconVersion|$taxonomyVersion|${product.dbValue}|'
          '${title ?? ''}|${channelName ?? ''}',
        ),
      )
      .toString();

  RulesResult classify({
    required String? title,
    required String? channelName,
    required Product product,
  }) {
    final scores = <String, double>{};
    final matched = <String, List<String>>{};

    void scan(String? text, double weight) {
      if (text == null || text.trim().isEmpty) return;
      final norm = normalizeText(text);
      final seen = <String>{};
      final tokens = norm.split(' ');
      for (final t in tokens) {
        for (final e in _words[t] ?? const <Never>[]) {
          if (seen.add('${e.slug}|${e.keyword}')) {
            scores.update(e.slug, (v) => v + weight, ifAbsent: () => weight);
            (matched[e.slug] ??= []).add(e.display);
          }
        }
      }
      final padded = ' $norm ';
      for (final e in _phrases) {
        if (padded.contains(' ${e.keyword} ') &&
            seen.add('${e.slug}|${e.keyword}')) {
          // Phrases are more specific than single words.
          final w = weight * 1.5;
          scores.update(e.slug, (v) => v + w, ifAbsent: () => w);
          (matched[e.slug] ??= []).add(e.display);
        }
      }
    }

    scan(title, titleWeight);
    scan(channelName, channelWeight);

    // `scores` holds raw evidence per slug; slugs without '/' are categories.
    final topicScores = <String, double>{};
    final categoryScores = <String, double>{};
    for (final MapEntry(key: slug, value: v) in scores.entries) {
      final category = _categoryOf[slug];
      if (category == null) {
        categoryScores.update(slug, (x) => x + v, ifAbsent: () => v);
        for (final t in _categoryTopics[slug] ?? const <String>[]) {
          final w = v * categorySupport;
          topicScores.update(t, (x) => x + w, ifAbsent: () => w);
        }
      } else {
        topicScores.update(slug, (x) => x + v, ifAbsent: () => v);
        categoryScores.update(category, (x) => x + v, ifAbsent: () => v);
      }
    }

    List<MapEntry<String, double>> rank(Map<String, double> m) =>
        m.entries.toList()..sort((a, b) {
          final c = b.value.compareTo(a.value);
          return c != 0 ? c : a.key.compareTo(b.key);
        });
    final rankedTopics = rank(topicScores);
    final rankedCategories = rank(categoryScores);

    List<String> tagsFor(Iterable<String> slugs) {
      final out = <String>[];
      final seen = <String>{};
      for (final slug in slugs) {
        for (final t in matched[slug] ?? const <String>[]) {
          if (out.length >= maxTags) return out;
          if (seen.add(t.toLowerCase())) out.add(_displayTag(t));
        }
      }
      return out;
    }

    // Tags in order of relevance: best topic, its category, then the rest.
    Iterable<String> tagOrder(String? first) sync* {
      if (first != null) {
        yield first;
        final cat = _categoryOf[first] ?? first;
        if (cat != first) yield cat;
      }
      for (final e in rankedTopics) {
        yield e.key;
        yield _categoryOf[e.key]!;
      }
      yield* rankedCategories.map((e) => e.key);
    }

    if (product == Product.youtubeMusic) {
      return RulesResult(
        topicSlug: musicTopicSlug,
        confidence: 'medium',
        score: rankedTopics.isEmpty ? 0 : rankedTopics.first.value,
        tags: tagsFor(tagOrder(null)),
        rationale: 'YouTube Music',
      );
    }

    if (rankedTopics.isEmpty && rankedCategories.isEmpty) {
      return const RulesResult(
        topicSlug: null,
        confidence: 'low',
        score: 0,
        tags: [],
        rationale: 'No known keywords',
      );
    }

    ({String slug, double score, double margin})? decide(
      List<MapEntry<String, double>> ranked,
    ) {
      if (ranked.isEmpty) return null;
      final best = ranked.first;
      final second = ranked.length > 1 ? ranked[1].value : 0.0;
      final margin = best.value - second;
      if (best.value < minScore || margin < minMargin) return null;
      return (slug: best.key, score: best.value, margin: margin);
    }

    // 1. A specific topic when the evidence clearly points to one.
    final topic = decide(rankedTopics);
    if (topic != null) {
      final words = [
        ...?matched[topic.slug],
        ...?matched[_categoryOf[topic.slug]],
      ];
      return RulesResult(
        topicSlug: topic.slug,
        confidence: topic.score >= 2 && topic.margin >= 1 ? 'high' : 'medium',
        score: topic.score,
        tags: tagsFor(tagOrder(topic.slug)),
        rationale: 'Keywords: ${words.take(3).join(', ')}',
      );
    }

    // 2. Otherwise the category alone, if it is clear ("History documentary").
    final category = decide(rankedCategories);
    if (category != null) {
      return RulesResult(
        topicSlug: category.slug,
        confidence: 'low',
        score: category.score,
        tags: tagsFor(tagOrder(category.slug)),
        rationale:
            'Broad keywords: '
            '${(matched[category.slug] ?? matched.values.expand((x) => x)).take(3).join(', ')}',
      );
    }

    // 3. No guess.
    final best = rankedTopics.isEmpty
        ? rankedCategories.first.value
        : rankedTopics.first.value;
    return RulesResult(
      topicSlug: null,
      confidence: 'low',
      score: best,
      tags: tagsFor(tagOrder(null)),
      rationale: best < minScore
          ? 'Too little evidence'
          : 'Several topics match equally',
    );
  }

  static String _displayTag(String raw) {
    // Keep non-Latin scripts and stylised names (c++, node.js) as written.
    if (!RegExp(r'^[a-z][a-z ]*$').hasMatch(raw)) return raw;
    return raw
        .split(' ')
        .map(
          (w) => w.length <= 2
              ? w.toUpperCase()
              : '${w[0].toUpperCase()}${w.substring(1)}',
        )
        .join(' ');
  }
}
