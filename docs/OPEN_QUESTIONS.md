# Open Questions

Only questions that block or materially affect implementation are listed. Each has a recommended default that will be used if the user does not answer.

## Blocking (before Phase 1 parser work)

### Q1 — Confirm the real Takeout watch-history structure
The record shape is community-observed (TAKEOUT_IMPORT_SPEC §2). Official docs give field names but not optionality, the YouTube `subtitles` shape, or file paths.
- **Ask:** Can you request (or use an existing) Takeout export of YouTube history in **JSON** and run a local, content-free structure summary? The summary would list field names, value types, URL host/path patterns, and the time format, with no titles, channels, or IDs. The script would be provided for review before you run it, and its output would contain no personal data.
- **Tool (written 2026-12-07):** `tool/takeout_structure/takeout_structure.py` uses only the Python standard library and makes no network calls. It accepts `watch-history.json` or the Takeout `.zip`. It was tested on a synthetic export with marker strings and leaked none of them. This is a development analysis tool, not application code.
- **Default if not answered:** implement against the community-observed shape with a maximally tolerant parser, and treat a real-export smoke test as a Phase 1 DoD item.
- **Trade-off:** without confirmation there is a risk of parser bugs on localized or variant exports.

## Non-blocking (defaults applied)

### Q2 — Git repository location — **Resolved (2026-12-07)**
The project has its own repository (`main` branch, remote `abderrahimlouay/yt-warpper` on GitHub; renamed from `yt-warper` on 2026-12-09, the old URL redirects).

### Q3 — YouTube Music in statistics
- **Default:** stored, but excluded from default metrics and Wrapped. A toggle includes it.
- **Trade-off:** music replays would otherwise dominate the top channels and event counts.

### Q4 — Reference test devices — **Partly resolved (2026-12-07)**
- Primary device: **Google Pixel 6a** (Android 17 / API 37, ~6 GB RAM, arm64-v8a, Tensor G1). A low-RAM device for graceful-degradation checks is still useful in Phase 3.

### Q5 — UI languages and taxonomy localization
- **Default:** English UI with externalized strings and RTL-safe layouts. The taxonomy keeps English names with an optional localized-name field. Arabic and French lexicon entries are included in the rules tier for better classification of multilingual titles.
- **Trade-off:** full Arabic/French UI localization adds work but is cheap later because strings are externalized.

### Q6 — LiteRT-LM minimum API level, ABIs, and license — **Resolved (2026-12-07)**
minSdk 24, arm64-v8a and x86_64, Apache-2.0 (LOCAL_AI_EVALUATION §10).

Not found on the fetched official pages.
- **Default:** verify from the GitHub repository and Maven metadata at the start of Phase 3. If it is incompatible with API 24, AI features are gated by API level, and the app's minSdk stays at 24.

### Q7 — Database encryption
- **Default:** none in the MVP (ADR-012). Reconsider with an app-lock feature.

### Q8 — Minimum Wrapped data threshold and dynamics thresholds
- **Default:** values in ANALYTICS_SPEC §4 and USER_FLOWS §7 (20 events minimum), versioned and tunable.

### Q9 — Project skills and Flutter plugin installation
- **Resolved (2026-12-07):** `CLAUDE.md`, the three project skills, and the official `dart-flutter` plugin are in place. The plugin's MCP server needs the Dart SDK on PATH.
