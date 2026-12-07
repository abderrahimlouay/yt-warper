# Claude Code Skills and Flutter Tooling — Proposal

Checked: 2026-12-07. **Update 2026-12-07:** the three project skills in §3 were created under `.claude/skills/` (user-approved). **Update 2026-12-07:** the official `dart-flutter@dart-flutter` plugin (v1.0.7, BSD-3-Clause, user scope) was installed with user approval: 25 Dart/Flutter skills and the `dart-mcp-server` MCP server. The MCP server launches `dart`, so it cannot start until the Flutter/Dart SDK is on PATH. The plugin's `flutter-use-http-package` skill does not apply to this project: `CLAUDE.md` forbids network access.

## 1. Discovery results

| Item | Found |
|---|---|
| Project `CLAUDE.md` | None (directory was empty) |
| Project `.claude/skills/` | None |
| User-level plugins installed | `postman@claude-plugins-official` (unrelated to this project) |
| Flutter/Dart plugin installed | **No** |
| Flutter/Dart plugin in the locally cached official marketplace | **No** (the official Flutter plugin lives in a separate marketplace, below) |

## 2. Official Flutter/Dart tooling (verified from official docs)

- The Flutter docs describe an **official Claude Code plugin** that installs the Flutter and Dart agent skills plus the **Dart and Flutter MCP server**: add the `flutter/agent-plugins` marketplace, install `dart-flutter@dart-flutter`. Sources: https://docs.flutter.dev/ai/agent-skills, https://flutter.dev/blog/introducing-skills-for-dart-and-flutter, https://claude.com/marketplace/plugins/dart-and-flutter.
- The MCP server page marks it **experimental** (https://docs.flutter.dev/ai/mcp-server).
- Plugins do not auto-load rules. Copy the desired official rules into `CLAUDE.md`.
- **Privacy note:** the MCP server works over local stdio with the local SDK. The docs also mention a separate *cloud-hosted* Developer Knowledge MCP server for documentation search. That server only sends documentation queries, not app data, but it should not be enabled if you prefer no external tooling calls. This concerns the development environment only; the app itself is unaffected.
- **Recommendation:** install the official plugin at the start of Phase 0 (implementation), not during documentation. This requires your approval because it changes global Claude Code configuration. Exact commands are to be taken from the docs page at install time.

## 3. Proposed project-local skills

These now exist as `.claude/skills/<name>/SKILL.md`; the files there are the source of truth. Three small, focused skills are proposed; generic skill collections are not.

### 3.1 `documentation-first`
```markdown
---
name: documentation-first
description: Use before any planning, design or code change in yt-warper. Enforces the documentation gate and keeps docs/ADRs consistent.
---
1. Read CLAUDE.md, docs/README.md and the docs relevant to the task (DECISIONS.md always).
2. If the current phase is not approved by the user (see docs/README.md "Status"), do not create or edit
   application source (lib/, android/, test/ code). Docs, diagrams and synthetic examples only.
3. If a task conflicts with an Accepted/Proposed ADR, stop and propose an ADR change instead of deviating.
4. When a decision changes, update the affected docs and DECISIONS.md together; mark unverified claims as
   Unresolved with date checked.
5. End with: files changed, decisions affected, open questions.
```

### 3.2 `youtube-data-engineering`
```markdown
---
name: youtube-data-engineering
description: Use when working on Takeout import, parsing, deduplication, the database schema, or analytics in yt-warper.
---
- Follow docs/TAKEOUT_IMPORT_SPEC.md, DATA_MODEL.md, ANALYTICS_SPEC.md exactly; update them if behaviour changes.
- Watch events ≠ videos. Imports must be idempotent via event_key; record import provenance; keep raw timestamps.
- Identify files by content, not path or English prefixes. Handle missing IDs, removed videos, ads, Music, bad times.
- Never derive or display watch time/duration. Use "watch events" vocabulary.
- Use only synthetic fixtures (tool/fixtures). Never log or print titles, channels, URLs or IDs.
- Every parser/dedup/metric change needs tests, including idempotency and timezone/DST cases.
```

### 3.3 `ai-topic-classification`
```markdown
---
name: ai-topic-classification
description: Use when working on tagging, taxonomy, embeddings, local LLM inference or interest analysis in yt-warper.
---
- Follow docs/AI_AND_TOPIC_CLASSIFICATION.md and LOCAL_AI_EVALUATION.md.
- Analytics must never depend on a model; rules tier must keep working with NoModelEngine.
- Access inference only through LocalInferenceEngine; no runtime-specific types in the domain layer.
- Never add remote inference, API keys, model downloads or network permissions.
- Validate every model output against schema v1; treat it as untrusted text; never execute it.
- Store provenance (method, model id+sha256, taxonomy/schema/prompt versions, input_hash); cache by those keys.
- Machine classifications and user corrections live in separate tables; user always wins.
- Do not infer sensitive attributes about the user; respect is_sensitive topics.
```

## 4. Actions requiring your approval
1. ~~`git init` in the project folder~~ — done 2026-12-07.
2. ~~Installing the official `dart-flutter` Claude Code plugin~~ — done 2026-12-07 (user scope).
3. ~~Creating `/CLAUDE.md`~~ — done 2026-12-07.
4. ~~Creating the three skills~~ — done 2026-12-07.
5. Installing the Flutter SDK and Android SDK on this machine.
