# Product Requirements

## 1. Vision

A private, local-first Android app that turns the user's own YouTube watch history into honest analytics and an attractive periodic recap ("Wrapped"), with optional on-device AI that tags videos and discovers topics. It is useful year-round: the user imports fresh Takeout exports periodically and regenerates monthly, yearly, and all-time insights.

It is **not** a YouTube client, player, downloader, recommender, or social product.

## 2. Goals

| ID | Goal | Measure |
|----|------|---------|
| G1 | Trustworthy statistics | Every number is traceable to imported records; no watch-time claims |
| G2 | Absolute privacy | Release APK has no `INTERNET` permission; all data stays on device |
| G3 | Useful without AI | All MVP dashboards and Wrapped cards render with zero models installed |
| G4 | AI that helps, transparently | Generated tags/topics are labelled, carry provenance, and are user-correctable |
| G5 | Repeatable imports | Re-importing overlapping exports never duplicates events |
| G6 | Delightful recap | Full-screen story Wrapped for month / year / all-time / custom range |

## 3. Target users and core use cases

**Primary user:** a privacy-conscious individual (initially the project owner) who watches YouTube regularly, is willing to request a Google Takeout export, and wants to understand their viewing habits without giving data to any service.

Core use cases:

1. *Annual reflection* — at year end, generate a Wrapped recap and optionally share an image of a card.
2. *Monthly check-in* — import a newer export, see what changed this month.
3. *Interest exploration* — browse topics and channels; see how interests emerged, faded, or returned.
4. *Search my history* — find "that video about X I watched last spring".
5. *Curate classification* — correct wrong tags so analytics reflect reality.

## 4. Functional requirements

### 4.1 Import (MVP)
- FR-1 Import a Takeout watch-history file via the Android system document picker (Storage Access Framework). Accept `watch-history.json` and a Takeout `.zip` containing it (ADR-006).
- FR-2 Validate the file (size, encoding, JSON structure, recognisable records) before writing anything.
- FR-3 Show a preview: total records, valid watch events, date range, records without a video ID, ads, YouTube Music records, records that will be skipped as already imported.
- FR-4 Import only after user confirmation. Import is atomic per batch and resumable; a failed import leaves no partial, unrecorded state.
- FR-5 Re-importing an overlapping or identical export adds only new events (idempotent).
- FR-6 Keep an import log (date, file name, counts, parser version). Never keep the raw file unless the user opts in (default: not kept).
- FR-7 HTML-format Takeout files are detected and rejected with instructions to re-export as JSON (HTML support deferred).

### 4.2 Storage and data management (MVP)
- FR-8 Store events, videos, channels, imports, tags, topics, classifications, and corrections in a local SQLite database.
- FR-9 Full reset: delete all data and model files in one confirmed action.
- FR-10 Delete a single import (removes events that came only from that import).
- FR-11 Export the user's own analytics and classifications as JSON/CSV to a user-chosen location via the document picker.

### 4.3 Analytics (MVP) — definitions in [ANALYTICS_SPEC.md](ANALYTICS_SPEC.md)
- FR-12 Totals: watch events, distinct videos, distinct channels, active days, rewatched videos.
- FR-13 Time series of events by day, week, month; hour-of-day and day-of-week distribution.
- FR-14 Top channels by events and by distinct videos.
- FR-15 Top topics/tags (only when classification exists), with coverage shown.
- FR-16 Period comparison: current vs previous period of equal length.
- FR-17 Filters: period, product (YouTube / YouTube Music), include/exclude ads (ads excluded by default).

### 4.4 Classification (MVP: rules tier; later: embeddings, LLM)
- FR-18 Rules tier (no model): keyword/lexicon matching on title and channel name, plus user channel→topic mappings.
- FR-19 Each classification stores provenance: method, model id (if any), taxonomy version, schema version, timestamp, confidence category.
- FR-20 Insufficient evidence results in "Unclassified", never a guessed topic.
- FR-21 User can add/remove tags, set topic/subtopic for a video, map a whole channel to a topic, rename/merge tags. Corrections take precedence everywhere and survive re-import and reprocessing.
- FR-22 (Phase 3) Optional embedding tier: user imports a supported embedding model file; app computes embeddings locally, clusters, and suggests topics.
- FR-23 (Phase 4) Optional LLM tier: user imports a supported small LLM file; used only for ambiguous items and short neutral summaries.

### 4.5 History browsing (MVP)
- FR-24 Chronological list of events with search (title, channel) and filters (period, channel, topic, product).
- FR-25 Video detail: title(s), channel, all watch events, tags/topics with provenance, edit actions, "Open in YouTube" (an Android intent; the app itself makes no request — see ADR-011).

### 4.6 Wrapped (MVP)
- FR-26 Generate a story recap for a selected month, year, all-time, or custom range.
- FR-27 Cards: In numbers; Top channels; Top interests (if classified); Most distinctive topic (if classified); New topics; How interests changed; Rhythm (busiest month/weekday/hour); Closing summary.
- FR-28 Cards whose data is insufficient are omitted, not padded.
- FR-29 Each card has an "About this number" sheet explaining the calculation.
- FR-30 Share a card as an image via the Android share sheet (user-initiated; contents previewed first).

### 4.7 Settings
- FR-31 Theme (system/dark/light), dynamic color toggle, timezone used for grouping (default: device), product inclusion defaults.
- FR-32 AI section: installed models, compatibility status, enable/disable, delete, re-run classification.
- FR-33 Privacy section: statement of what is stored, network status ("This app has no internet permission"), reset, export.

## 5. Non-functional requirements

| ID | Requirement |
|----|-------------|
| NFR-1 | **No network**: release manifest has no `INTERNET` permission; CI fails if any dependency adds it. |
| NFR-2 | All features work in airplane mode. |
| NFR-3 | Import of 100,000 records completes in < 60 s on the reference mid-range device (target; to be measured — see TESTING_STRATEGY). |
| NFR-4 | Dashboard loads in < 1 s for 100,000 events after import (target; measured). |
| NFR-5 | UI never blocks: parsing and inference run off the UI isolate/thread. |
| NFR-6 | App size without models: target < 40 MB APK per ABI (target; measured). |
| NFR-7 | No logging of titles, channel names, URLs, or other history content in release builds. |
| NFR-8 | Android backup of the database disabled (ADR-012, PRIVACY_AND_SECURITY §5). |
| NFR-9 | Accessibility: TalkBack labels, 48 dp touch targets, WCAG AA contrast, respects font scale and reduced motion. |
| NFR-10 | Minimum Android version: API 24 (Flutter 3.50 minimum, verified) unless the chosen AI runtime requires higher for AI features only — AI features degrade gracefully on unsupported devices. |
| NFR-11 | Database migrations are versioned and tested; no data loss across upgrades. |

## 6. Out of scope (all releases unless re-decided)

- Reading YouTube's app storage, Accessibility Service monitoring, notification listeners, screen scraping, or any passive tracking.
- YouTube Data API or any network metadata enrichment (titles/thumbnails/durations/descriptions).
- Video playback or downloading.
- Accounts, cloud sync, backend, telemetry, crash upload, remote AI, in-app model download.
- Precise watch-time analytics (no verified source exists).
- iOS, desktop, web.
- Social feeds, public profiles, recommendation engines.
- Inferring sensitive attributes (health, religion, politics, sexuality) or psychological traits.

## 7. User stories and acceptance criteria

**US-1 Import.** As a user I can import my Takeout watch history so that I can see my statistics.
- AC: Given a valid `watch-history.json`, the preview shows record count and date range; after confirming, the Overview shows the same event count (minus ads/skipped, which are itemised).
- AC: Given an HTML export, the app shows a clear message on how to re-export as JSON.
- AC: Given a corrupt file, nothing is written and an error with a reason category is shown.

**US-2 Re-import.** As a user I can import a newer export without duplicates.
- AC: Importing the same file twice reports "0 new events" the second time and totals are unchanged.
- AC: Importing an export that overlaps by 80% adds only the 20% new events.

**US-3 Honest numbers.** As a user I understand what each number means.
- AC: No screen displays "hours watched" or "time watched".
- AC: Every Wrapped card has an "About this number" explanation.

**US-4 No-AI usefulness.** As a user without a model I still get a full dashboard and Wrapped.
- AC: With no model installed, all non-topic cards render; topic cards appear only if rules-tier classification produced results; otherwise they are omitted.

**US-5 Correct tags.** As a user I can correct a video's tags/topic.
- AC: After correction, analytics reflect the change immediately; after re-import and re-classification, the correction persists.

**US-6 Local model.** As a user I can import a compatible model file and enable AI.
- AC: The app validates format, size, and checksum (if provided) before enabling; incompatible files are rejected with a reason; the app never attempts a network call.

**US-7 Offline guarantee.** As a user I can confirm the app cannot use the internet.
- AC: Settings → Privacy states the app has no internet permission; Android's app-info permissions screen lists no network access.

**US-8 Wrapped.** As a user I can generate and view a recap for any period.
- AC: Choosing "2026" produces cards consistent with dashboard values for the same filters.

**US-9 Reset.** As a user I can erase everything.
- AC: After reset, the database file and model files are deleted and the app returns to first-launch state.

## 8. MVP versus later releases

| Release | Contents |
|---------|----------|
| **MVP (Phases 0–2)** | JSON/zip import, dedup, history, dashboard, rules-tier tagging with corrections, Wrapped, privacy/reset/export, no-INTERNET guarantee |
| Release 2 (Phase 3) | Optional local embedding model import; similarity search; clustering-based topic suggestions |
| Release 3 (Phase 4) | Optional small local LLM for ambiguous items and neutral summaries |
| Later | HTML Takeout parsing; search-history import; optional database encryption; home-screen widget; WorkManager background processing |
