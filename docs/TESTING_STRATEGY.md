# Testing Strategy

## 1. Levels

| Level | Tooling | Scope |
|---|---|---|
| Unit | `package:test` / `flutter_test` | Parser, URL/ID extraction, key derivation, analytics formulas, taxonomy normalization, AI output validator, rules classifier |
| Database | Drift in-memory (`NativeDatabase.memory()`) | DAOs, views (effective classification), dedup, deletion, migrations |
| Widget | `flutter_test`, golden tests | Screens with fake providers; empty/loading/error states; light/dark; font scale 2.0; RTL |
| Integration | `integration_test` on an emulator and a physical device | Import flow end-to-end through a test SAF document, dashboard, Wrapped, reset |
| Native | JUnit/instrumented (Kotlin) | Inference bridge with a tiny test model (Release 2+); no-network socket test |
| Manual acceptance | Checklist | Airplane mode, real device, real Takeout (user-only, local) |

## 2. Parser fixtures

Generated synthetically by `tool/fixtures/generate.dart` (see TAKEOUT_IMPORT_SPEC §11). The tests assert:
- ID extraction for every URL variant and rejection of invalid IDs.
- Removed videos become events with `video_id = null`.
- Ads are flagged; Music records are classified by product.
- Invalid `time` is skipped and counted.
- Unknown fields are ignored; field-name diagnostics contain no values.
- HTML and unsafe zips are rejected; the streaming parser keeps peak memory under a bound (measured in an isolate for the 500k fixture).

## 3. Deduplication and idempotency

- Import A twice → event count unchanged, `events_new = 0`.
- Import A then B (80% overlap) → count = |A ∪ B|, and every event has correct `event_import_sources`.
- Import B then A → same final state as A then B (order independence, compared by a canonical DB dump).
- Delete import B → only events unique to B are removed; orphan videos are removed.
- Corrections survive delete/re-import of the same events.
- Property-based test: random shuffles and splits of a fixture into k files → same final state.

## 4. Analytics

- Every metric in ANALYTICS_SPEC is tested with the §6 worked example plus edge cases: empty set, single event, DST transitions (Europe/Paris and America/New_York), timezone change, leap day, ties, partial periods.
- Interest dynamics thresholds are tested at the boundaries (n = 2/3, ratio exactly 2×).
- Dashboard and Wrapped consistency: the Wrapped card values equal the Overview values for identical filters.

## 5. Database migrations

- Schema snapshots per version (`drift_dev schema dump`) and generated migration tests (`drift_dev schema generate`) from every previous version to the latest, with data integrity checks.
- The rekey-migration test (parser version change) proves that no duplicates appear afterwards.

## 6. AI tests

- **Schema validation:** a table of malformed outputs (non-JSON, truncated, extra keys, wrong types, over-length, unknown topic slug, subtopic not under topic, injection text in the rationale, 1 MB output) → all are rejected or downgraded as specified, and none crash.
- **FakeEngine:** deterministic embeddings and generations; timeouts; exceptions; OOM simulation → the job pauses or fails gracefully, and earlier tiers' results remain.
- **NoModelEngine:** the entire app flow works, and topic UI shows the correct "unavailable" states.
- **Caching:** unchanged inputs are not reprocessed; a version bump triggers reprocessing only when chosen.
- **Precedence:** a user correction beats every tier, including after reprocessing.
- **Quality (non-blocking, tracked):** agreement of the rules and embedding tiers on a labelled synthetic set of ≥ 300 titles.

## 7. Offline and privacy tests (acceptance gate)

> The original brief mentions "rate-limit tests". There are no remote services, so rate limits do not apply. The equivalent concerns are **resource limits**: timeouts, memory pressure, thermal throttling, and battery. Those are tested here and in §8.

Automated:
1. **Merged-manifest check** (CI, every release build): the merged manifest contains no `INTERNET` or `ACCESS_NETWORK_STATE` permission.
2. **Process-group check** (on device, release APK): the app process's `Groups:` in `/proc/<pid>/status` must not include 3003 (`inet`), and `dumpsys package` must list no network permissions. This replaces the originally planned socket test: it proves the kernel-level block without the app ever attempting a connection. Done on the Pixel 6a on 2026-12-07.
3. **Dependency scan:** a script lists the permissions in each AAR's manifest and fails on network permissions not explicitly removed.
4. **Log scan test:** run the import of a fixture with unique marker strings in titles, capture `logcat`, and assert that no marker appears.
5. **Backup config test:** the manifest has `allowBackup=false`, and the extraction rules exclude all domains in both cloud-backup and device-transfer.
6. **Reset test:** after reset, the DB, WAL, models dir, cache and prefs are absent.

Manual **airplane-mode acceptance** (on a physical device, airplane mode ON, Wi-Fi OFF, before first launch):
- [ ] Fresh install from a locally built release APK (sideloaded through `adb install`, then go offline).
- [ ] First launch completes without errors or waiting.
- [ ] Import a synthetic JSON and a synthetic zip; the preview and import complete.
- [ ] Re-import the same file → 0 new events.
- [ ] Overview, History, Interests, and Wrapped all render, with rules-tier topics present.
- [ ] Import the embedding model file (Release 2+), pass the compatibility test, classify 500 items.
- [ ] Export JSON to local storage; share a Wrapped image to a local app (e.g. Files).
- [ ] Settings → Privacy shows "no internet permission"; Android App info → Permissions shows no network permission.
- [ ] Reset → first-launch state.
- [ ] Repeat with airplane mode OFF and Wi-Fi ON: behaviour is identical, and a network monitor (for example, the router log or Android "Data usage" for the app) shows 0 bytes for the app.

## 8. Performance

- Synthetic histories of 10k, 100k, and 500k events.
- Measured: import time, peak memory, DB size, Overview first paint, History scroll jank (`flutter drive` timeline summary, 99th percentile frame build < 16 ms), and Wrapped generation time.
- Targets come from PRODUCT_REQUIREMENTS NFR-3/4. Results are recorded in `docs/BENCHMARKS.md` (created in Phase 1).
- AI benchmarks follow LOCAL_AI_EVALUATION §6.

## 9. Security tests

Zip-slip, zip-bomb, a 2 GB file, deeply nested JSON, very long strings, invalid UTF-8, a model file with a wrong header, a truncated model file, and checksum mismatch. Expected outcome: rejection without crash, and no partial state.

## 10. CI

Static analysis (`flutter analyze` with strict lints), `dart format --set-exit-if-changed`, unit, DB and widget tests on each change, and the manifest/permission checks on release builds. Integration tests run on an emulator in CI where available. Physical-device and airplane-mode runs happen before each release.
