/// Converts between UTC instants and local wall-clock time for analytics
/// grouping (docs/ANALYTICS_SPEC.md §5). The device clock uses the platform
/// timezone database (DST-aware); tests inject fixed rules.
abstract interface class LocalClock {
  /// Local wall-clock fields for a UTC instant. Only the date/time fields of
  /// the result are meaningful.
  DateTime toLocal(int utcMs);

  /// UTC instant of local midnight on the given calendar day. Month and day
  /// may overflow (e.g. month 13) and are normalised like [DateTime].
  int startOfLocalDayUtcMs(int year, int month, int day);
}

class DeviceClock implements LocalClock {
  const DeviceClock();

  // All device clocks are equivalent (also across isolates).
  @override
  bool operator ==(Object other) => other is DeviceClock;

  @override
  int get hashCode => 0x6c6f63;

  @override
  DateTime toLocal(int utcMs) => DateTime.fromMillisecondsSinceEpoch(utcMs);

  @override
  int startOfLocalDayUtcMs(int year, int month, int day) =>
      DateTime(year, month, day).millisecondsSinceEpoch;
}

/// A fixed UTC offset, used in tests and as a deterministic fallback.
class FixedOffsetClock implements LocalClock {
  const FixedOffsetClock(this.offset);

  final Duration offset;

  @override
  bool operator ==(Object other) =>
      other is FixedOffsetClock && other.offset == offset;

  @override
  int get hashCode => offset.hashCode;

  @override
  DateTime toLocal(int utcMs) => DateTime.fromMillisecondsSinceEpoch(
    utcMs + offset.inMilliseconds,
    isUtc: true,
  );

  @override
  int startOfLocalDayUtcMs(int year, int month, int day) =>
      DateTime.utc(year, month, day).millisecondsSinceEpoch -
      offset.inMilliseconds;
}
