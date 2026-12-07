# Privacy and Security

Checked: 2026-12-07.

## 1. Defaults (non-negotiable)

No account. No backend. No telemetry or crash upload. No cloud sync. No remote AI. No API keys. No in-app downloads. **No `INTERNET` permission in the release build.** Backup of history is disabled.

## 2. Data classification

| Class | Examples | Handling |
|---|---|---|
| **Highly sensitive** | Watch events, titles, channels, search terms, topics, tags, embeddings, summaries | DB only; never logged; exported only by explicit user action |
| Sensitive derived | Aggregates, Wrapped cards | Same as above. Shareable images are previewed and exclude `is_sensitive` topics by default |
| Operational | Counters, error categories, durations, settings | May be logged locally in debug builds |
| Model files | `.litertlm` and similar | App-private storage; integrity hashed |

Viewing history can reveal health, religion, politics, sexuality, and other sensitive matters. The app classifies *videos*. It never labels the *user* with such attributes.

## 3. Threat model

| Threat | In scope? | Mitigation | Residual risk |
|---|---|---|---|
| App or dependency silently sends data off-device | Yes | No `INTERNET` permission; merged-manifest build check; dependency review; runtime test that sockets fail | A different app the user shares data with |
| Other apps reading our data | Yes | App sandbox (`/data/data/<pkg>`); no world-readable files; no exported components except the launcher activity | Rooted device or malware with root |
| Cloud backup or device transfer exposing history | Yes | `allowBackup=false` + `dataExtractionRules` excluding everything (§5) | Some OEMs may still perform device-to-device transfer (documented Android caveat) |
| Physical access to an unlocked phone | Partly | Optional app lock (later, via device credential/biometric) | Unlocked phone gives access to the UI |
| Physical access, locked phone, forensic extraction | Partly | Android file-based encryption at rest (credential-encrypted storage) | Advanced forensic attacks; SQLCipher would add little against an attacker who has the unlocked device |
| Malicious import file (zip bomb, zip slip, huge JSON, deep nesting) | Yes | Limits in TAKEOUT_IMPORT_SPEC §8; streaming parser; no extraction to disk | DoS of the app only |
| Malicious model file | Yes | App-private copy; hashing; load in a guarded step; treat output as untrusted; never execute output | Native runtime memory-safety bugs could crash the app or be exploited. Recommend only known model sources and checksums |
| Prompt injection via video titles | Yes | Titles are data; closed-set outputs; schema validation; no tools/actions available to the model | Misclassification only |
| Screenshots/recents thumbnail leakage | Optional | Setting to enable `FLAG_SECURE` (off by default; it blocks the user's own screenshots) | — |

## 4. Local storage

- Database: `databases/yt_warper.db` (+ `-wal`, `-shm`) in app-internal storage.
- Models: `files/models/`. Temporary import data goes to `cache/import/` and is deleted after every import or cancel (ADR-015). A CSV export is written to `cache/export/` and deleted after the user saves it.
- Implemented database path (Phase 1): `app_flutter/yt_warper.sqlite` in app-internal storage (the `drift_flutter` default).
- No writes to shared storage except user-initiated exports via `ACTION_CREATE_DOCUMENT`.
- **Encryption (ADR-012):** the MVP relies on Android file-based encryption plus the app sandbox. SQLCipher (`sqlcipher_flutter_libs`, status unverified) is deferred. Its trade-offs: key storage via Android Keystore adds complexity, a performance cost, and a larger APK. Its protection over FBE is limited to scenarios where the attacker obtains files without the device's unlocked state, such as some backup or root extraction paths, which backup exclusion already addresses. Revisit if an app-lock feature is added.

## 5. Android backup (verified from [Auto Backup docs](https://developer.android.com/identity/data/autobackup))

- `android:allowBackup` defaults to `true`; the app sets it to **`false`**.
- On Android 12+ (API 31+), the docs state that on some manufacturers' devices `allowBackup="false"` disables cloud backup "but doesn't disable device-to-device transfers". Therefore the app also sets `android:dataExtractionRules` with **`<cloud-backup>` and `<device-transfer>` sections that exclude all domains** (database, file, sharedpref, root). The docs state that a missing section means that mode is fully enabled, so both sections must be present.
- For Android 11 and lower, `android:fullBackupContent` excludes all domains as a further safeguard.
- Consequence for users: reinstalling or moving to a new phone loses data. The recommended path is the app's own export, followed by re-import of Takeout on the new phone. A full-database export and import (encrypted with a user passphrase) is a later feature.

## 6. Network-access inventory and offline verification

| Path | Network? | Notes |
|---|---|---|
| App process (release) | **Impossible** | No `INTERNET` permission. Verified by test §TESTING 7 |
| Flutter engine | No (enforced) | Not relied upon: whatever any library attempts, the missing permission blocks it. Debug/profile builds keep `INTERNET` for tooling only |
| Fonts | No | Fonts are bundled. `google_fonts` runtime fetching is forbidden |
| Images/thumbnails | No | No thumbnails are loaded (ADR-011) |
| Inference runtime | No | Local file; disqualified otherwise |
| "Open in YouTube" / "Open Takeout" | Other app | `ACTION_VIEW` intent, user-initiated. The receiving app (YouTube or a browser) makes the request under its own permissions. A confirmation states this |
| Share card image | Other app | Android share sheet, user-initiated, preview first |
| Export file | Other app/provider | User chooses the destination; a cloud provider such as Drive could upload it — warned in the UI |

**Enforcement:**
1. A Gradle task after `processReleaseManifest` fails if the merged manifest contains `android.permission.INTERNET` or `ACCESS_NETWORK_STATE`.
2. `tools:node="remove"` entries in the main manifest for those permissions.
3. Dependency review checklist (TECHNICAL_ARCHITECTURE §5): list networking classes and permissions per dependency.
4. Instrumented test: attempts a socket connection and expects failure. Run with Wi-Fi on, so that the failure proves the permission is missing rather than that there is no connectivity.
5. Manual airplane-mode acceptance run (TESTING_STRATEGY §7).

## 7. Local model import and enablement

Covered in LOCAL_AI_EVALUATION §7. AI is **off** until the user imports a model and explicitly enables it. There are no cloud model settings, no API-key fields, and no "remote endpoint" options anywhere in the UI or code.

The optional language model (Phase 4, ADR-018) runs in the same process with the same restrictions. It receives only titles and channel names of videos that still lack a topic, or the facts already shown on Wrapped cards; never search history, URLs or other events. Its output is validated and shown as plain text, never logged, and never executed. Wrapped summaries are labelled "AI-generated", stay out of shared images, and are deleted with the model.

## 8. Logging

- Release builds: no `print`/`debugPrint` of content. A logging wrapper accepts only enumerated event names, counts, and durations.
- No titles, URLs, channel names, file names, or model prompts or outputs in logs, in either release or debug. Debug builds may log synthetic fixture content during tests only.
- Exceptions are mapped to categories before display or logging.

## 9. Deletion and export

- Deletion and reset: see DATA_MODEL §7. A reset also clears `cache/`, model files, and shared preferences, and is verified by an instrumented test that the files no longer exist.
- Export: JSON/CSV via `ACTION_CREATE_DOCUMENT`. Users choose aggregates-only or full detail. The UI warns that the destination may sync to the cloud.

## 10. Import-file safety

Size caps, UTF-8 validation, streaming parse with depth/length caps, zip-slip and zip-bomb checks, no extraction to disk, no evaluation of any content, and HTML never rendered (only sniffed). Imported strings are displayed as plain text only (no HTML or Markdown rendering).

## 11. Permissions requested

None at runtime. Manifest: no dangerous permissions. Possible later: `FOREGROUND_SERVICE` + `FOREGROUND_SERVICE_DATA_SYNC` if background processing via WorkManager is added (deferred, requires an ADR). `POST_NOTIFICATIONS` only if that feature ships.
