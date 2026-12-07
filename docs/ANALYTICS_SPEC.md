# Analytics Specification

All metrics are computed locally from `watch_events` joined with `videos`, `channels`, and the effective-classification views (DATA_MODEL §4).

## 1. Base filter

Unless the user changes it, every metric applies the **base filter**:
- `is_ad = false` (ads excluded by default)
- `product = 'youtube'` (YouTube Music shown only if enabled — OPEN_QUESTIONS Q3)
- `watched_at_utc` within the selected period, where period bounds are computed in the **analysis timezone** (default: device timezone).

Let E be the filtered event set.

## 2. Vocabulary rules (UI must follow)

| Allowed | Forbidden |
|---|---|
| "watch events", "times watched (recorded)", "videos", "channels", "active days" | "hours watched", "time spent", "minutes", "you watched X fully" |

A watch event means YouTube recorded the video in watch history. It does not mean the video was watched to the end, or for any particular length of time. Video duration is not available from Takeout and is not fetched (ADR-011), so no duration metric exists.

## 3. Metric definitions

| ID | Metric | Formula | Caveats |
|---|---|---|---|
| M1 | Watch events | \|E\| | Includes rewatches; includes removed videos |
| M2 | Distinct videos | \|{video_id ∈ E, not null}\| | Weak-identity videos may merge/split (TAKEOUT §7) |
| M3 | Unavailable-video events | \|{e ∈ E : video_id is null}\| | Shown separately |
| M4 | Distinct channels | \|{channel_id of videos in E}\| | Videos without channel info excluded |
| M5 | Active days | number of distinct local dates in E | Depends on analysis timezone |
| M6 | Events per active day | M1 / M5 | Average, not "daily habit" |
| M7 | Longest streak | longest run of consecutive local dates with ≥1 event | |
| M8 | Rewatched videos | videos with ≥2 events in E | Takeout may record resumed sessions as separate events (unverified); labelled "watched more than once (recorded)" |
| M9 | Busiest day / month / weekday / hour | argmax of event counts per bucket; ties → earliest | Hour-of-day depends on timezone caveat |
| M10 | Time series | counts per day / ISO week (Monday start) / month | Empty buckets shown as 0 |
| M11 | Top channels by events | rank channels by event count; tiebreak distinct videos, then name | |
| M12 | Top channels by distinct videos | rank by distinct videos | Shown as alternative view |
| M13 | Classification coverage | events whose video has an effective topic / \|E\| | **Always displayed next to any topic metric** |
| M14 | Topic share | events with topic T / classified events in E | Denominator excludes unclassified; multi-tag counts each tag once per event |
| M15 | Top tags | rank tags by events | |
| M16 | Period change | Δ = value(P) − value(P_prev), %Δ = Δ / value(P_prev) (undefined if prev = 0) | P_prev = immediately preceding period of equal length |

## 4. Interest dynamics

Computed over monthly buckets for topic T with smoothing to avoid overclaiming. Let `s(T, m)` = topic share in month m (M14), `n(T, m)` = events with T in month m.

| Label | Definition (defaults; constants are versioned) |
|---|---|
| **New** in period P | first event with T ever is inside P, and n(T, P) ≥ 3 |
| **Returning** | n(T, P) ≥ 3, T had events before P, and no events in the 90 days before P's start |
| **Emerging** | log-ratio r = ln((n_P + 1)/(N_P + K)) − ln((n_prev + 1)/(N_prev + K)) ≥ ln(2), with n_P ≥ 5. N = classified events in the window, K = number of topics (Laplace smoothing). |
| **Declining** | r ≤ −ln(2), with n_prev ≥ 5 |
| **Recurring** | events with T in ≥ 50% of months in the last 12 months that have any events |
| **Distinctive** (Wrapped) | lift = s(T, P) / s(T, all-time-before-and-including-P); highest lift with n(T, P) ≥ 5 and s(T, P) ≥ 3% |
| **Related topics** | topics co-occurring on the same video, or via `topic_relations`; Jaccard on video sets ≥ 0.2 |

All thresholds are shown in "About this number" and stored with `analytics_version` so that recaps are reproducible.

Statements about the user are limited to viewing behaviour ("You watched more History videos than in 2025"). The app never states personality, mood, beliefs, or other sensitive attributes, and `is_sensitive` topics are excluded from highlight cards unless the user opts in.

## 5. Time grouping and timezone

- Events are stored in UTC. Bucket boundaries are computed by converting each event to the analysis timezone (IANA zone, DST-aware via the platform timezone database).
- Changing the analysis timezone recomputes all aggregates. Cached aggregates are keyed by (filter, timezone, analytics_version, data_revision).
- Weeks use ISO-8601 (Monday start); this is configurable later.

## 6. Worked example (synthetic)

Events (analysis TZ = UTC, base filter applied):

| # | time | video | channel | topic |
|---|---|---|---|---|
| 1 | 2026-01-03 20:00 | v1 | A | AI |
| 2 | 2026-01-03 21:00 | v1 | A | AI |
| 3 | 2026-01-05 08:00 | v2 | B | History |
| 4 | 2026-02-10 19:00 | v3 | A | AI |
| 5 | 2026-02-11 19:30 | null (removed) | — | — |
| 6 | 2026-02-12 22:00 | v4 | C | unclassified |

- M1 = 6; M2 = 4; M3 = 1; M4 = 3 (A, B, C).
- M5 = 5 active days (Jan 3, Jan 5, Feb 10, Feb 11, Feb 12); M6 = 1.2; M7 = 3 (Feb 10–12).
- M8 = 1 (v1).
- M11: A (3 events, 2 videos), B (1), C (1) → B before C by name.
- M13 = 4 classified events / 6 = 66.7%.
- M14: AI = 3/4 = 75%, History = 1/4 = 25%.
- M16 (Feb vs Jan): events 3 vs 3 → Δ = 0.

## 7. Limitations to disclose in the UI

1. Watch history only contains what YouTube recorded (paused history, deleted entries, incognito, signed-out viewing, and other accounts are absent).
2. Events are not watch time.
3. Removed videos have no title/channel.
4. Topic metrics depend on classification coverage and quality.
5. Hour/day statistics assume a single timezone.
6. Each Takeout export contains the full history; deleted history entries remain in yt-warper unless the user deletes them here.

## 8. Implementation notes (Phase 2, 2026-12-07)

Code: `lib/features/analytics/domain/analytics_engine.dart` (pure Dart, run in a background isolate), tests in `test/features/analytics/`.

- **Timezone:** the device timezone is used (DST-aware through the platform). A separate analysis-timezone setting is deferred. Local calendar fields are computed once per data load (`AnalyticsFacts.localize`).
- **Base filter:** ads are always excluded. YouTube Music is included only when the "Include YouTube Music" setting is on (default off, OPEN_QUESTIONS Q3).
- **Topic metrics** use the effective topic node. A video classified only at category level appears as "<Category> (general)". Category shares sum all topics in the category.
- **Series:** daily for month and custom ranges up to 62 days, otherwise monthly. Zero buckets are included.
- **Emerging limit:** a topic that already holds a large share cannot double under the smoothed ratio (for example, 50% → 95% gives ln(39/21) = 0.62 < ln 2), so it is not marked as growing. This is a property of the formula and is stated in the About text.
- **Thresholds** live in `AnalyticsThresholds` (version 1).
- **Comparison periods:** previous month, previous year, or the custom range shifted back. All-time has no comparison.
