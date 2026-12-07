import 'dart:math' as math;
import 'dart:typed_data';

/// Brute-force cosine search over L2-normalised vectors stored row-major in
/// one Float32List. 30k videos × 256 dims is ~30 MB and a full scan is a few
/// milliseconds to tens of milliseconds, so no approximate index is needed.
class VectorIndex {
  VectorIndex(this.ids, this.data, this.dims)
    : assert(data.length == ids.length * dims);

  factory VectorIndex.fromVectors(Map<int, Float32List> vectors, int dims) {
    final ids = Int32List(vectors.length);
    final data = Float32List(vectors.length * dims);
    var i = 0;
    for (final MapEntry(:key, :value) in vectors.entries) {
      if (value.length != dims) continue;
      ids[i] = key;
      data.setRange(i * dims, (i + 1) * dims, value);
      i++;
    }
    return VectorIndex(
      Int32List.sublistView(ids, 0, i),
      Float32List.sublistView(data, 0, i * dims),
      dims,
    );
  }

  final Int32List ids;
  final Float32List data;
  final int dims;

  int get length => ids.length;

  late final Map<int, int> _rowById = {
    for (var i = 0; i < ids.length; i++) ids[i]: i,
  };

  Float32List? vectorOf(int id) {
    final row = _rowById[id];
    return row == null
        ? null
        : Float32List.sublistView(data, row * dims, (row + 1) * dims);
  }

  double _dot(Float32List q, int row) {
    var s = 0.0;
    final base = row * dims;
    for (var j = 0; j < dims; j++) {
      s += q[j] * data[base + j];
    }
    return s;
  }

  /// The [k] most similar rows to [query], excluding [exclude] ids and rows
  /// not accepted by [where].
  List<({int id, double score})> nearest(
    Float32List query,
    int k, {
    Set<int> exclude = const {},
    bool Function(int id)? where,
  }) {
    final out = <({int id, double score})>[];
    var worst = -2.0;
    for (var row = 0; row < ids.length; row++) {
      final id = ids[row];
      if (exclude.contains(id) || (where != null && !where(id))) continue;
      final s = _dot(query, row);
      if (out.length < k) {
        out.add((id: id, score: s));
        if (out.length == k) {
          out.sort((a, b) => b.score.compareTo(a.score));
          worst = out.last.score;
        }
      } else if (s > worst) {
        out[k - 1] = (id: id, score: s);
        out.sort((a, b) => b.score.compareTo(a.score));
        worst = out.last.score;
      }
    }
    if (out.length < k) out.sort((a, b) => b.score.compareTo(a.score));
    return out;
  }
}

Uint8List encodeVector(Float32List v) {
  final b = ByteData(v.length * 4);
  for (var i = 0; i < v.length; i++) {
    b.setFloat32(i * 4, v[i], Endian.little);
  }
  return b.buffer.asUint8List();
}

Float32List decodeVector(Uint8List bytes) {
  final b = ByteData.sublistView(bytes);
  return Float32List.fromList([
    for (var i = 0; i < bytes.length ~/ 4; i++)
      b.getFloat32(i * 4, Endian.little),
  ]);
}

/// Validates an embedding coming from the model: finite values, unit length
/// (within tolerance). Model output is untrusted (AI_AND_TOPIC §7).
bool isValidEmbedding(Float32List v, int dims) {
  if (v.length != dims) return false;
  var norm = 0.0;
  for (final x in v) {
    if (!x.isFinite) return false;
    norm += x * x;
  }
  return (math.sqrt(norm) - 1).abs() < 0.05;
}

/// Result of neighbour voting for one video.
typedef NeighborVote = ({
  int topicId,
  double share,
  int supporters,
  double meanSimilarity,
});

/// k-nearest-neighbour label propagation (AI_AND_TOPIC_CLASSIFICATION §4,
/// Tier 1): an unclassified video takes the topic most of its most similar
/// *already classified* videos share — only when they clearly agree.
class NeighborClassifier {
  const NeighborClassifier({
    this.k = 10,
    this.minShare = 0.6,
    this.minSupporters = 4,
    this.minSimilarity = 0.35,
  });

  final int k;

  /// Similarity-weighted share of the winning topic among neighbours.
  final double minShare;

  /// Neighbours that must carry the winning topic.
  final int minSupporters;

  /// Neighbours below this cosine similarity are ignored.
  final double minSimilarity;

  NeighborVote? classify(
    Float32List query,
    VectorIndex index,
    Map<int, int> labels, {
    int? self,
  }) {
    final neighbors = index.nearest(
      query,
      k,
      exclude: {?self},
      where: labels.containsKey,
    );
    final weights = <int, double>{};
    final counts = <int, int>{};
    final sims = <int, double>{};
    var total = 0.0;
    for (final n in neighbors) {
      if (n.score < minSimilarity) continue;
      final topic = labels[n.id]!;
      weights.update(topic, (w) => w + n.score, ifAbsent: () => n.score);
      counts.update(topic, (c) => c + 1, ifAbsent: () => 1);
      sims.update(topic, (s) => s + n.score, ifAbsent: () => n.score);
      total += n.score;
    }
    if (total == 0) return null;
    int? best;
    var bestW = 0.0;
    weights.forEach((t, w) {
      if (w > bestW || (w == bestW && best != null && t < best!)) {
        bestW = w;
        best = t;
      }
    });
    final share = bestW / total;
    final supporters = counts[best]!;
    if (share < minShare || supporters < minSupporters) return null;
    return (
      topicId: best!,
      share: share,
      supporters: supporters,
      meanSimilarity: sims[best]! / supporters,
    );
  }
}
