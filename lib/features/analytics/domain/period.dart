/// A period in local calendar terms (ANALYTICS_SPEC §1, §5).
/// Start is inclusive, end exclusive; both are local midnights.
sealed class Period {
  const Period();

  /// Local calendar start (year, month, day).
  (int, int, int) get start;

  /// Local calendar end, exclusive.
  (int, int, int) get end;

  /// The immediately preceding period of equal length (ANALYTICS_SPEC M16).
  Period get previous;

  /// Whether daily (true) or monthly buckets suit this period's charts.
  bool get dailyBuckets;
}

class MonthPeriod extends Period {
  const MonthPeriod(this.year, this.month);

  final int year;
  final int month;

  @override
  (int, int, int) get start => (year, month, 1);

  @override
  (int, int, int) get end =>
      month == 12 ? (year + 1, 1, 1) : (year, month + 1, 1);

  @override
  Period get previous =>
      month == 1 ? MonthPeriod(year - 1, 12) : MonthPeriod(year, month - 1);

  MonthPeriod get next =>
      month == 12 ? MonthPeriod(year + 1, 1) : MonthPeriod(year, month + 1);

  @override
  bool get dailyBuckets => true;

  @override
  bool operator ==(Object other) =>
      other is MonthPeriod && other.year == year && other.month == month;

  @override
  int get hashCode => Object.hash('m', year, month);
}

class YearPeriod extends Period {
  const YearPeriod(this.year);

  final int year;

  @override
  (int, int, int) get start => (year, 1, 1);

  @override
  (int, int, int) get end => (year + 1, 1, 1);

  @override
  Period get previous => YearPeriod(year - 1);

  @override
  bool get dailyBuckets => false;

  @override
  bool operator ==(Object other) => other is YearPeriod && other.year == year;

  @override
  int get hashCode => Object.hash('y', year);
}

/// Everything imported. Bounds come from the data; there is no previous
/// period.
class AllTimePeriod extends Period {
  const AllTimePeriod();

  @override
  (int, int, int) get start => (1970, 1, 1);

  @override
  (int, int, int) get end => (9999, 1, 1);

  @override
  Period get previous => this;

  @override
  bool get dailyBuckets => false;

  @override
  bool operator ==(Object other) => other is AllTimePeriod;

  @override
  int get hashCode => 'all'.hashCode;
}

/// Inclusive start day to exclusive end day.
class CustomPeriod extends Period {
  const CustomPeriod(this.start, this.end);

  @override
  final (int, int, int) start;

  @override
  final (int, int, int) end;

  int get lengthInDays {
    final (y1, m1, d1) = start;
    final (y2, m2, d2) = end;
    return DateTime.utc(y2, m2, d2).difference(DateTime.utc(y1, m1, d1)).inDays;
  }

  @override
  Period get previous {
    final (y, m, d) = start;
    final days = lengthInDays;
    final s = DateTime.utc(y, m, d - days);
    return CustomPeriod((s.year, s.month, s.day), start);
  }

  @override
  bool get dailyBuckets => lengthInDays <= 62;

  @override
  bool operator ==(Object other) =>
      other is CustomPeriod && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash('c', start, end);
}
