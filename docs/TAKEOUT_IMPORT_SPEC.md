# Takeout Import Specification

Checked: 2026-12-07. Evidence levels as defined in [README.md](README.md#6-evidence-conventions).

## 1. Verified facts about Google Takeout

| Fact | Evidence |
|------|----------|
| Takeout offers one-time archives or **scheduled exports "every 2 months for one year"** | Verified — [Takeout help](https://support.google.com/accounts/answer/3024190) |
| Archive type is **.zip or .tgz**; large exports are split into multiple archives up to a chosen maximum size | Verified — same page |
| Archives "expire in about 7 days" and can be downloaded 5 times | Verified — same page |
| **Exporting a specific time range is not supported** ("we do not currently support exporting data for certain time frames") | Verified — same page. Consequence: every export contains the *full* history, so idempotent import is mandatory. |
| Activity records are exported as **HTML or JSON** | Verified — [My Activity schema reference](https://developers.google.com/data-portability/schema-reference/my_activity) |
| Activity record fields: `header`, `title`, `titleUrl`, `subtitles`, `description`, `time`, `products`, `details`, `activityControls`, `locationInfos`, attachment fields | Verified (names and descriptions) — same page. Optionality is **not** documented; the [google/takeout README](https://github.com/google/takeout) says fields "vary by service and user action". |
| `activityControls` examples include "YouTube watch history" and "YouTube search history" | Verified — schema reference |
| `details` example "From Google Ads" | Verified — schema reference |
| `time` example format `2023-08-23T03:49:28.734Z` (ISO-8601, UTC, milliseconds) | Verified as an example (Maps). Not formally specified for YouTube. |

## 2. Community-observed facts (must be confirmed against a real file — see OPEN_QUESTIONS Q1)

| Observation | Sources |
|-------------|---------|
| Path `Takeout/YouTube and YouTube Music/history/watch-history.json` (also `.html`); one guide reports `Takeout/YouTube/history/…` | [FreeTube docs](https://docs.freetubeapp.io/usage/importing-history/), [youtube-history-viewer](https://github.com/PierreBeur/youtube-history-viewer), [takeoutday guide](https://takeoutday.org/guides/how-to-export-youtube-data) |
| Default history format may be HTML; JSON must be selected under "Multiple formats → History" | [jam53 gist](https://gist.github.com/jam53/b7394d1e4a40b19c689326c198bcc624), takeoutday guide |
| `title` is the localised verb plus the video title at watch time (e.g. "Watched …") | Community scripts; localisation of the prefix is **unresolved** |
| Removed/unavailable videos appear **without `titleUrl`** | Community scripts that skip entries lacking `titleUrl` |
| `subtitles[0]` holds `{name, url}` of the channel | Schema reference describes subtitles as channel info for YouTube; array-of-objects shape is community-observed |
| Folder name ("YouTube and YouTube Music", "history") is localised in non-English accounts | **Unresolved** — assumed possible |

**Design consequence:** the importer must not depend on file paths or the English "Watched " prefix. It identifies candidate files by **content** (a top-level JSON array of objects with `time` and `header`/`products`), and it reads the video ID from `titleUrl`, not from `title`.

## 3. Synthetic record shapes (not personal data)

Normal watch event:
```json
{
  "header": "YouTube",
  "title": "Watched Introduction to Deep Learning",
  "titleUrl": "https://www.youtube.com/watch?v=AAAAAAAAAAA",
  "subtitles": [{ "name": "Example Channel", "url": "https://www.youtube.com/channel/UCxxxxxxxxxxxxxxxxxxxxxx" }],
  "time": "2026-03-14T18:22:05.123Z",
  "products": ["YouTube"],
  "activityControls": ["YouTube watch history"]
}
```
Removed video (no `titleUrl`, no `subtitles`):
```json
{ "header": "YouTube", "title": "Watched a video that has been removed",
  "time": "2026-03-15T09:00:00.000Z", "products": ["YouTube"],
  "activityControls": ["YouTube watch history"] }
```
Ad impression:
```json
{ "header": "YouTube", "title": "Watched Example Advert",
  "titleUrl": "https://www.youtube.com/watch?v=BBBBBBBBBBB",
  "time": "2026-03-15T09:01:00.000Z", "products": ["YouTube"],
  "details": [{ "name": "From Google Ads" }],
  "activityControls": ["YouTube watch history"] }
```
YouTube Music: as normal event with `"header": "YouTube Music"` and a `music.youtube.com` URL (community-observed).

## 4. Field mapping

| Source | Target | Rule |
|--------|--------|------|
| `time` | `watch_events.watched_at_utc` (int ms epoch) | Parse ISO-8601 with offset; normalise to UTC. Reject record if missing/unparseable. Keep the raw string in `raw_time`. |
| `titleUrl` | `videos.youtube_video_id` | Extract ID from URL variants (§5). |
| `title` | `video_titles.title` | Strip a known localised prefix **only** if a prefix table matches; else store full string and set `title_prefix_stripped=false`. Store per-import title (titles change over time). |
| `subtitles[0].name` | `channels.name` (latest seen) | Optional. |
| `subtitles[0].url` | `channels.youtube_channel_id` | Extract `UC…` id or handle (`/@name`); optional. |
| `header` / `products` | `watch_events.product` | `youtube`, `youtube_music`, or `other`. |
| `details[].name == "From Google Ads"` | `watch_events.is_ad = true` | Matching string list is versioned and locale-extensible. |
| `activityControls` | used for filtering | Accept records whose control indicates watch history; records indicating search history are ignored with a counter. |
| everything else | ignored | Counted in preview as "unknown fields present" for diagnostics (field *names* only, never values). |

## 5. Video ID extraction

Accept, case-insensitive host, after URL-decoding:
- `https://www.youtube.com/watch?v=<id>` (also `m.`, `music.`, no `www`)
- `https://youtu.be/<id>`
- `https://www.youtube.com/shorts/<id>`, `/live/<id>`, `/embed/<id>`

A valid ID matches `^[A-Za-z0-9_-]{11}$`. If extraction fails, the record is a "no-ID event".

## 6. Timestamps and timezones

- Store UTC epoch milliseconds. Takeout provides no per-event local timezone.
- Grouping into days/hours uses one **analysis timezone** (default: current device zone, configurable). Caveat shown in UI: travel or zone changes shift historical hour/day buckets.
- If a timestamp has no offset (unexpected), treat as UTC and count it in diagnostics.

## 7. Identity and deduplication

**Video identity** (`videos.video_key`):
1. `yt:<11-char id>` when available.
2. Otherwise `t:<sha256(normalized_title + "\u0000" + channel_key)>` when a title other than the "removed" sentinel exists — flagged `identity_confidence = 'weak'`. Limitation: different videos with identical titles on the same channel merge; the same video retitled splits.
3. Otherwise no video row; the event has `video_id = NULL` and counts as an "unavailable video" event.

**Event identity** (`watch_events.event_key`): `sha256(product | watched_at_utc_ms | video_key_or_"none" | normalized_title)`.
- Re-imports produce the same key, so `INSERT … ON CONFLICT(event_key) DO NOTHING` makes import idempotent.
- Two genuinely distinct events of the same video at the identical millisecond are indistinguishable; they are merged and counted in diagnostics (expected to be vanishingly rare).
- Every insertion records `import_id` in `event_import_sources` so deleting an import removes only events seen exclusively in it.

**Unresolved risk:** if Google changes timestamp precision or the title between exports for the same event, the key changes and duplicates appear. Mitigation: a secondary near-duplicate check (same `video_key`, same product, |Δt| ≤ 1 s) runs during preview; detected pairs are reported, and a parser-version migration can rekey.

## 8. Validation and invalid data

| Condition | Behaviour |
|-----------|-----------|
| File > 1 GB | Reject (configurable limit) |
| Not UTF-8 / BOM issues | Strip BOM; reject invalid UTF-8 |
| Top level not a JSON array | Reject with "not a watch-history JSON file" |
| HTML detected (`<html` in the first KB) | Reject with re-export instructions |
| Record not an object | Skip, count |
| Missing/invalid `time` | Skip, count |
| Missing `titleUrl` | Keep as no-ID event |
| String fields > 2,000 chars | Truncate, count |
| Nesting deeper than expected / unexpected types | Skip field, count |
| Zip: entries with `..`, absolute paths, > 10,000 entries, or compression ratio > 100:1 | Reject (zip-slip / zip-bomb defence); only matching JSON entries are streamed, nothing is extracted to disk |

## 9. Performance

- A heavy user may have hundreds of thousands of records; file sizes of tens to hundreds of MB are plausible (**to be measured** with synthetic fixtures).
- Parse in a background isolate with a **streaming** JSON tokenizer (record-by-record), not a whole-document `jsonDecode`, to bound memory. Package choice is deferred until measured; a small hand-written array-of-objects streaming parser is acceptable.
- Write in transactions of ~2,000 rows; report progress by bytes read.
- Preview pass and import pass both stream; the preview can cache parsed keys in a temporary table to avoid a second parse.

## 10. Incremental/recurring workflow

There is no API an offline app can use to fetch history. The supported workflow:
1. User requests a Takeout (optionally the scheduled every-2-months export) for "YouTube and YouTube Music → history" in JSON.
2. User downloads the archive to the phone.
3. User imports it in yt-warper; only new events are added.
The app may show a reminder of the last import date; it cannot automate retrieval.

## 11. Test fixture plan

All fixtures are synthetic and generated by a script committed with the tests.
- `minimal.json` — 3 normal events.
- `edge_cases.json` — removed video, no subtitles, ad, YouTube Music, shorts URL, youtu.be URL, invalid time, non-object entry, long title, emoji/RTL (Arabic) titles, unknown extra fields.
- `overlap_a.json` / `overlap_b.json` — 80% overlap for idempotency tests.
- `identical_twice` — same file imported twice.
- `large_100k.json`, `large_500k.json` — generated for performance.
- `html_export.html` — rejection test.
- `zip_valid.zip`, `zip_slip.zip`, `zip_bomb.zip`, `zip_no_history.zip`.
- `localized_fr.json` — French-style prefix (synthetic; real prefix unresolved).
- A structural fixture derived from the user's real file **only** as a shape description (field names, types, URL patterns) — never real values (OPEN_QUESTIONS Q1).

## 12. Implementation notes (Phase 1, 2026-12-07)

The implementation in `lib/features/import/` follows this spec, with these deliberate refinements. Each is covered by tests in `test/features/import/`.

| Topic | Spec above | Implemented | Why |
|---|---|---|---|
| Event key | `sha256(product \| ms \| video_key \| normalized_title)` | With a video ID: `sha256("v1\|" product \| ms \| "yt:"id)`. Without: `… \| "none\|" normalized_title`. | Titles can differ between exports for the same event (videos get renamed); leaving them out of the key when an ID exists removes the main duplicate risk in §7. |
| Title prefix | Strip only via a prefix table | Per-import detection: a one- or two-word prefix shared by ≥ 90% of video titles. The known prefix "Watched" wins first; with fewer than 5 titles only a known prefix shared by all is used. The detected prefix is stored on the import row. | Locale-independent without guessing translations. |
| Missing video ID | Weak `t:` identity from title + channel | **Deferred.** Every record without a video link is an "unavailable video" event (`video_id = NULL`). | No evidence yet that such records carry usable titles; revisit after Q1. |
| Which files are watch history | Content sniffing | Content sniffing **plus** link ratio: a JSON array is accepted when its video links outnumber its other YouTube links. This rejects search history (links to `/results`) without reading file names or localised text. | |
| Zip handling | Stream, nothing extracted to disk | The Android side streams the zip and writes only matching `.json` entries to app-private `cache/import/<n>.json` under fixed names (entry names are never used as paths). Caps: 20,000 entries, 2 GB total. The cache is cleared after every import or cancel. | Dart needs a seekable file to stream. Writing under fixed names keeps zip-slip impossible. |
| `.tgz` | Not supported | Not supported. | |
| Already-imported warning | `source_sha256` of the file | Not stored. The preview shows "newer than your latest imported event" instead, and the summary gives exact new and already-present counts. | Hashing very large files on the phone adds time for little benefit; re-import is harmless. |
| Ads | `details[].name == "From Google Ads"` | Case-insensitive substring "google ads" | Tolerates small wording changes. |
| Records parsed | Every record | Records whose product is not YouTube or YouTube Music are skipped (`notYoutube`). Non-video YouTube links are skipped (`notAVideoLink`). | |

**On-device result (Pixel 6a, release build, synthetic 100k-record file):** copy and preview ~6 s, import ~15 s. Re-importing the same file: 0 new, 100,000 already present. See `docs/BENCHMARKS.md`.
