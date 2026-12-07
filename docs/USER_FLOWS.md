# User Flows

## 1. First launch

```mermaid
flowchart TD
  A[Launch] --> B[Welcome: what the app does]
  B --> C[Privacy card: no internet permission, data stays on device, no watch-time claims]
  C --> D[How to get your data: Takeout steps, choose JSON]
  D --> E{Have an export?}
  E -- Yes --> F[Import flow]
  E -- Not yet --> G[Empty Overview with 'Import history' CTA]
```
- No account, no sign-in, and no permission prompts (the document picker needs no permission).
- The Takeout instructions are static text in the app. The app shows the URL `takeout.google.com` as copyable text and also offers to open it with an `ACTION_VIEW` intent, so the user's browser (not the app) makes the request (ADR-011).

## 2. Takeout import

```mermaid
sequenceDiagram
  actor U as User
  participant P as System picker (SAF)
  participant A as App
  participant I as Import isolate
  participant DB as SQLite
  U->>A: Tap Import
  A->>P: ACTION_OPEN_DOCUMENT (json, zip)
  P-->>A: content:// URI (read grant)
  A->>I: validate + preview (stream)
  I-->>A: counts, date range, duplicates, warnings
  A-->>U: Preview sheet
  U->>A: Confirm
  A->>I: import (stream, batches of 2k)
  I->>DB: upsert channels/videos, insert events ON CONFLICT DO NOTHING
  I-->>A: progress (bytes, events)
  A->>DB: recompute aggregates
  A-->>U: Summary: N new, M already present, K skipped (expand for reasons)
  A->>A: enqueue rules classification for new videos
```
- Cancel at any time: the current batch transaction rolls back; completed batches remain and the import is marked `cancelled`. Re-running the import completes it idempotently.
- Errors: categories are invalid format, HTML export, too large, zip unsafe, read error, and storage full. Each comes with a plain-language fix.

## 3. Re-import and deduplication
- The same flow is used. If `source_sha256` matches a completed import, the preview says "This exact file was already imported" and still allows continuing, which is harmless.
- The preview shows "X new events since your last import (latest event: date)".

## 4. Local model import and AI settings

```mermaid
flowchart TD
  S[Settings → On-device AI] --> L[Explanation: optional, what each tier does, storage/RAM needs, no downloads]
  L --> P[Pick model file via SAF]
  P --> V1{Extension/format header recognised?}
  V1 -- No --> X[Reject: unsupported format]
  V1 -- Yes --> V2{Size ≤ free storage and ≤ limit?}
  V2 -- No --> X2[Reject: not enough storage]
  V2 -- Yes --> C[Copy into app-private models/ with SHA-256 computed while copying]
  C --> K{User supplied expected checksum?}
  K -- Yes, mismatch --> X3[Delete copy, reject]
  K -- Match or none --> LIC[Show model name, size, hash, license acknowledgement]
  LIC --> T[Compatibility test: load + 1 tiny inference with timeout]
  T -- Fail/OOM/timeout --> X4[Mark incompatible, keep or delete]
  T -- OK --> E[Enable: choose scope - new videos only / all videos]
  E --> J[Resumable job with progress, pause, cancel]
```
- Device capability notice: if RAM is below the model's guidance, warn before the test.
- Disable keeps the classifications already produced. Delete removes the file, and the user chooses whether to keep or remove that model's classifications.

## 5. Tag review and correction
1. From a video, a tag, or a topic screen, open "Edit classification".
2. The sheet shows the current effective topic, subtopic and tags, each with a source chip ("Rules", "Embedding", "AI model", "You") and confidence.
3. The user can change the topic (taxonomy picker with search), add or remove tags, mark the video unclassified, or "Apply to all videos from this channel" (creates a `user_channel_rules` row).
4. Saving writes to the correction tables. Analytics update immediately.
5. Tag management screen: rename, merge (creates aliases), or delete a tag. Topic management: rename, move under a parent, or create.
6. Review queue (later): low-confidence classifications sorted by number of events.

## 6. Dashboard exploration
- Overview: period selector (This month / This year / All time / Custom). Shows totals, time series, top channels, top topics with a coverage badge, and the comparison with the previous period.
- Tapping a chart element drills into History, filtered to that bucket, channel, or topic.

## 7. Wrapped generation

```mermaid
flowchart LR
  W[Wrapped tab] --> R[Pick range: month / year / all-time / custom]
  R --> G[Compute card data locally]
  G --> Q{Enough data per card?}
  Q -- No --> O[Omit card]
  Q -- Yes --> C[Card]
  C --> V[Full-screen story: tap/swipe, pause on hold]
  V --> I[About this number sheet]
  V --> SH[Share card image: preview → Android share sheet]
```
- Minimum data: at least 20 events in the range; otherwise the app explains that there is not enough data.
- Sharing preview: the user sees the exact image first. Sensitive topics are excluded by default.

## 8. Data export and deletion
- Export: choose JSON or CSV and a scope (aggregates only / events + classifications). The file is written to a user-picked location via `ACTION_CREATE_DOCUMENT`.
- Delete one import: confirm with the counts that will be removed.
- Full reset: type-to-confirm, then wipe the DB, models, and prefs, and return to first launch.
