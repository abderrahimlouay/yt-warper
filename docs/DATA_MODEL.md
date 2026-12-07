# Data Model

Database: SQLite via Drift (ADR-004), file `yt_warper.db` in the app's private `databases/` directory (`/data/data/<package>/databases/`, inaccessible to other apps). This is a **non-executable design**; the Drift table definitions will be written only after approval.

## 1. Core distinctions

- A **watch event** is one history record at one instant. A **video** is the thing watched. One video → many events.
- A video can have many tags and one primary topic assignment *per source* (rules / embedding / LLM / user); the **effective** assignment is resolved by precedence: user correction > LLM > embedding > rules.
- AI output and user corrections live in **separate tables**. Reprocessing never touches user corrections.

## 2. ER diagram

```mermaid
erDiagram
  imports ||--o{ event_import_sources : "provided"
  watch_events ||--o{ event_import_sources : "seen in"
  videos ||--o{ watch_events : "watched as"
  channels ||--o{ videos : "publishes"
  videos ||--o{ video_titles : "titled"
  videos ||--o{ classifications : "classified by"
  classifications ||--o{ classification_tags : "has"
  tags ||--o{ classification_tags : ""
  topics ||--o{ classifications : "primary/sub topic"
  topics ||--o{ topics : "parent"
  tags ||--o{ tag_aliases : "aliases"
  videos ||--o{ user_video_corrections : "corrected"
  channels ||--o{ user_channel_rules : "mapped"
  videos ||--o| video_embeddings : "embedded"
  local_models ||--o{ classifications : "produced"
  local_models ||--o{ video_embeddings : "produced"
```

## 3. Tables

Types: `INT` = INTEGER, `TEXT`, `REAL`, `BOOL` = INTEGER 0/1. Times are UTC epoch milliseconds.

### imports
| Column | Type | Notes |
|---|---|---|
| id | INT PK | autoincrement |
| started_at, finished_at | INT | |
| source_display_name | TEXT | file name as reported by the picker (no full URI stored) |
| source_sha256 | TEXT | hash of the input file; used to warn "already imported" |
| parser_version | TEXT | e.g. `takeout-json/1` |
| status | TEXT | `previewed` / `running` / `completed` / `failed` / `cancelled` |
| records_total, events_new, events_existing, skipped_invalid, ads, no_id_events | INT | counters |
| diagnostics_json | TEXT | field-name/category counters only, never content |

### channels
| id INT PK | youtube_channel_id TEXT UNIQUE NULL | channel_key TEXT UNIQUE NOT NULL (`c:<UC id>` or `h:<handle>` or `n:<sha(name)>`) | name TEXT | first_seen_at INT | last_seen_at INT |

### videos
| Column | Type | Notes |
|---|---|---|
| id | INT PK | |
| video_key | TEXT UNIQUE NOT NULL | `yt:<id>` or `t:<sha256>` (TAKEOUT_IMPORT_SPEC §7) |
| youtube_video_id | TEXT NULL UNIQUE | |
| identity_confidence | TEXT | `strong` / `weak` |
| channel_id | INT FK NULL | |
| current_title | TEXT | most recent title seen |
| product | TEXT | `youtube` / `youtube_music` |
| content_hash | TEXT | sha256(title + channel name); classification cache key |

### video_titles
| video_id FK | title TEXT | first_seen_at INT | — PK(video_id, title) |

### watch_events
| Column | Type | Notes |
|---|---|---|
| id | INT PK | |
| event_key | TEXT UNIQUE NOT NULL | dedup key |
| video_id | INT FK NULL | NULL = unavailable/removed video |
| watched_at_utc | INT NOT NULL | |
| raw_time | TEXT | original string |
| product | TEXT NOT NULL | |
| is_ad | BOOL NOT NULL | |
| first_import_id | INT FK | |

Indexes: `(watched_at_utc)`, `(video_id, watched_at_utc)`, `(product, is_ad, watched_at_utc)`.

### event_import_sources
`(event_id FK, import_id FK)` PK both. Supports "delete an import": delete events with no remaining source.

### topics (evolvable taxonomy)
| id INT PK | slug TEXT UNIQUE (`technology/digital-privacy`) | parent_id FK NULL | level TEXT (`category`/`topic`/`subtopic`) | display_name TEXT | origin TEXT (`seed`/`user`/`suggested`) | taxonomy_version INT | is_sensitive BOOL | deprecated_by INT NULL |

`is_sensitive` marks topics (health, religion, politics, sexuality) excluded from Wrapped highlight cards by default (PRIVACY_AND_SECURITY §2).

### topic_relations
`(topic_a, topic_b, relation TEXT ('related'|'overlaps'), weight REAL, origin)`.

### tags
| id INT PK | normalized TEXT UNIQUE (lowercase, NFKC, trimmed, collapsed spaces) | display TEXT | origin (`rules`/`model`/`user`) | merged_into INT NULL |

### tag_aliases
`(alias_normalized TEXT PK, tag_id FK)` — handles merges, renames, synonyms and localised forms.

### classifications (machine output, append-only per version)
| Column | Type | Notes |
|---|---|---|
| id | INT PK | |
| video_id | INT FK | |
| method | TEXT | `rules` / `embedding` / `llm` |
| local_model_id | INT FK NULL | |
| taxonomy_version, schema_version, prompt_version | INT | |
| input_hash | TEXT | hash of exactly the inputs used |
| topic_id, subtopic_id | INT FK NULL | |
| confidence | TEXT | `high`/`medium`/`low` (+ optional `score REAL`) |
| insufficient_evidence | BOOL | |
| rationale | TEXT NULL | ≤ 200 chars, display only |
| summary | TEXT NULL | ≤ 280 chars, LLM tier only |
| created_at | INT | |
| is_current | BOOL | one current row per (video_id, method) |

Unique: `(video_id, method, input_hash, taxonomy_version, schema_version, prompt_version, local_model_id)` — the reprocessing cache.

### classification_tags
`(classification_id FK, tag_id FK, score REAL NULL)` PK both.

### user_video_corrections
| id | video_id FK | topic_id NULL | subtopic_id NULL | tags_added_json | tags_removed_json | mark_unclassified BOOL | created_at | updated_at |

Keyed by `video_id`, which is resolved from `video_key`, so corrections survive re-import (keys are deterministic).

### user_channel_rules
`(channel_id FK PK, topic_id FK, tags_json, created_at)` — "everything from this channel is about X".

### video_embeddings
`(video_id FK, local_model_id FK, input_hash, dims INT, vector BLOB (float32 LE or int8), created_at)` PK `(video_id, local_model_id)`.

### local_models (no credentials of any kind)
| id | kind (`embedding`/`llm`) | runtime (`litert-lm`/`llama.cpp`/…) | display_name | file_name (in app-private `models/`) | size_bytes | sha256 | declared_license | user_acknowledged_license BOOL | enabled BOOL | compatibility_status | imported_at |

### jobs (resumable processing)
| id | type (`classify_rules`/`embed`/`classify_llm`/`recompute`) | status | cursor TEXT | total | done | last_error_category | updated_at |

### settings
Key/value: analysis timezone, include Music, include ads, theme, dynamic color, hide sensitive topics.

## 4. Effective classification (view)

`effective_video_topics` and `effective_video_tags` are SQL views that apply precedence:
1. `user_video_corrections` (including explicit "unclassified").
2. `user_channel_rules` for the video's channel.
3. Current `classifications` row with the highest tier available (`llm` > `embedding` > `rules`), excluding `insufficient_evidence`.
4. Otherwise unclassified.

All analytics query these views, never raw `classifications`.

## 5. Deduplication summary

- Events: `UNIQUE(event_key)` + `ON CONFLICT DO NOTHING`; provenance appended to `event_import_sources`.
- Videos: `UNIQUE(video_key)` upsert; `current_title` updated if a newer event shows a different title; old titles kept in `video_titles`.
- Channels: `UNIQUE(channel_key)` upsert; name updated to latest.
- Weak identities can later be upgraded (e.g. a removed video's title matched to a strong ID is **not** attempted automatically; manual merge only — later).

## 6. Migrations

- Drift `schemaVersion` starts at 1; every change adds a numbered migration step and a schema snapshot (`drift_dev schema dump`) with generated migration tests (TESTING_STRATEGY §5).
- Parser version changes that alter `event_key` derivation require an explicit rekey migration that recomputes keys from stored fields; never silently.
- Taxonomy updates increment `taxonomy_version`; old classifications stay but become non-current when reprocessed.

## 7. Retention and deletion

- Data is kept until the user deletes it. No automatic expiry.
- Delete import: removes events whose only source is that import; orphan videos/channels without events are removed. Corrections on orphaned videos are deleted too (after a warning listing the count), to avoid hidden retention.
- Full reset: close DB, delete DB file, WAL/SHM files, `models/`, caches, and shared-preferences; verified by a test.
- `VACUUM` after large deletions.

## 8. Implementation status (schema v1, Phase 1, 2026-12-07)

Implemented in `lib/core/database/app_database.dart` (Drift, `schemaVersion = 1`): `imports`, `channels`, `videos`, `video_titles`, `watch_events`, `event_import_sources`. Classification, taxonomy, correction, embedding, model and job tables arrive in **schema v2 (Phase 2)** through the first tested migration.

Differences from §3:
- `imports`: has `source_kind`, `title_prefix`, `records_total`, `events_new`, `events_existing`, `skipped`. There is no `source_sha256` (see TAKEOUT_IMPORT_SPEC §12) and no `diagnostics_json` yet.
- `videos`: adds `last_seen_at`, the time of the most recent event, which decides `current_title`. There is no `content_hash` yet; it arrives with classification in v2.
- `watch_events.first_import_id` is nullable with `ON DELETE SET NULL`, so deleting the first import of a shared event keeps the event.
- Weak (`t:`) video identities are not created yet; see TAKEOUT_IMPORT_SPEC §12.
- `PRAGMA foreign_keys = ON` at open.
- Location: `drift_flutter`'s default, the app-private `app_flutter/yt_warper.sqlite` under `/data/data/<package>/`. It is not in shared storage, and backup is excluded.
- Full reset deletes all rows and runs `VACUUM`. It does not delete the file. `pm clear` or uninstalling removes the file.
- Batched writes use raw SQL upserts for speed, then call `markTablesUpdated` so live queries refresh. This was found missing during on-device testing; a regression test now covers it.

## 9. Implementation status (schema v2, Phase 2, 2026-12-07)

Added through the first migration (`from1To2` in `app_database.dart`, snapshots in `drift_schemas/`, tests in `test/drift/`): `topics`, `tags`, `tag_aliases`, `classifications`, `classification_tags`, `user_video_corrections`, `user_video_tags`, `user_channel_rules`, `app_settings`, index `idx_class_video_current`, and the views `effective_video_topics` and `effective_video_tags` (`lib/core/database/views.drift`).

Differences from §3:
- User tag corrections are rows in `user_video_tags(video_id, tag_id, action ∈ add|remove)` rather than JSON columns, so the effective-tags view is plain SQL.
- `user_channel_rules` holds a topic only (no tags).
- `tags.merged_into` is not used. A merge rewrites references to the surviving tag and records the old name in `tag_aliases`.
- `topics.deprecated_by` is not implemented yet; it arrives with the first taxonomy revision.
- A classification may point to a **category** node when only the category is clear ("History (general)").
- `video_embeddings`, `local_models` and `jobs` arrive with Phase 3.
- `effective_video_topics` also exposes `source` and `confidence`.
- "Delete all data" also clears classifications, corrections, tags and user topics; the seed taxonomy and settings stay.

## 10. Implementation status (schema v4, Phase 4, 2026-12-07)

`local_models` gains `bench_ms` (latency of the LLM compatibility batch) and `test_correct` (synthetic titles answered correctly), added by `from3To4`. `kind` is now `embedding` or `llm`, detected from the file. Classifications with method `llm` are linked through `local_model_id` and removed with their model. Wrapped summaries are cached in `app_settings` under `ai_summary:<hash>` and removed with any LLM model.
