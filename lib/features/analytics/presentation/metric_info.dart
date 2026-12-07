import '../domain/analytics_engine.dart';

/// "About this number" texts (ANALYTICS_SPEC §3–4, PRODUCT_REQUIREMENTS
/// FR-29). Plain language; every text says what is and is not measured.
abstract final class MetricInfo {
  static const String _base =
      'Ads are never counted. YouTube Music is included only if you turn it '
      'on in Settings. Days and hours use this phone\'s time zone.';

  static const watchEvents = (
    title: 'Watch events',
    body:
        'How many entries your YouTube history has in this period. Watching '
        'the same video twice counts twice. An entry only means YouTube '
        'recorded the video; it does not say how long you watched it, or '
        'whether you finished it. $_base',
  );

  static const videos = (
    title: 'Different videos',
    body:
        'How many distinct videos appear in this period. Removed or '
        'unavailable videos cannot be told apart, so they are not counted '
        'here. $_base',
  );

  static const channels = (
    title: 'Channels',
    body:
        'How many different channels the videos in this period came from. '
        'Videos without channel information are not counted. $_base',
  );

  static const activeDays = (
    title: 'Active days',
    body:
        'Days with at least one watch event. The longest streak is the '
        'longest run of consecutive active days. $_base',
  );

  static const activity = (
    title: 'Activity',
    body:
        'Watch events per day (for a month) or per month (for a year or all '
        'time). Bars start at zero. $_base',
  );

  static const rhythm = (
    title: 'Your rhythm',
    body:
        'When your watch events were recorded, by hour of the day or day of '
        'the week. If you travelled across time zones, some events may '
        'appear at unexpected hours. $_base',
  );

  static const topChannels = (
    title: 'Top channels',
    body:
        'Channels ranked by watch events; ties are broken by the number of '
        'different videos. $_base',
  );

  static const topics = (
    title: 'Topics',
    body:
        'Share of classified watch events per topic. Topics are assigned on '
        'this phone from video titles and channel names, or by you. Videos '
        'with too little information stay unclassified and are left out of '
        'the percentages; the coverage shows how many were classified. '
        '"(general)" means only the broad category was clear. $_base',
  );

  static const tags = (
    title: 'Tags',
    body:
        'The most frequent keywords found in titles of videos you watched, '
        'counted by watch events. You can add or remove tags on any video.',
  );

  static const comparison = (
    title: 'Compared with the previous period',
    body:
        'The same numbers for the period of equal length just before this '
        'one: the previous month, the previous year, or the same number of '
        'days. The current month or year may still be in progress.',
  );

  static const dynamics = (
    title: 'How interests changed',
    body:
        'New: first seen in this period, with at least '
        '${AnalyticsThresholds.newMinEvents} watch events.\n'
        'Returning: at least ${AnalyticsThresholds.returningMinEvents} watch '
        'events, after more than ${AnalyticsThresholds.returningGapDays} days '
        'without any.\n'
        'Growing / Fading: its share of classified events at least doubled '
        '(or halved) compared with the previous period, with at least '
        '${AnalyticsThresholds.trendMinEvents} events. A topic that already '
        'dominates cannot double, so it is not shown as growing.\n'
        'Regular: present in at least half of your active months over the '
        'last year.\n'
        'These describe what you watched, never who you are.',
  );
}
