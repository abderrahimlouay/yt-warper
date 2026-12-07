# Proposed root CLAUDE.md

Status: **created as `/CLAUDE.md` on 2026-12-07** (user-approved). The root file is now the source of truth; this document records the original proposal. The official Flutter docs note that Claude Code plugins do not load plugin "rules" automatically, so any official Flutter rules we adopt would be pasted into this file ([source](https://docs.flutter.dev/ai/agent-skills), checked 2026-12-07).

---

```markdown
# yt-warper — project rules

Personal, fully local YouTube Wrapped for Android (Flutter). Docs live in /docs; start with docs/README.md.

## Gate
- Documentation-first. Do not write or modify application code until the user has explicitly approved the
  current docs/phase. When a decision changes, update the relevant doc and docs/DECISIONS.md in the same change.
- Read the docs and ADRs relevant to a task before changing anything. Never silently contradict an Accepted/approved ADR.

## Non-negotiables
- Local and offline only. No INTERNET permission in release, no backend, proxy, remote AI/LLM API, hosted
  embeddings, telemetry, crash upload, cloud sync, API keys, or in-app/remote model downloads. Models are
  user-imported files only.
- The app must stay fully useful with no model installed.
- Never claim or compute "time watched". A watch event ≠ watch duration; video length ≠ time watched.
- Never read YouTube's private app storage or use Accessibility/notification/scraping workarounds.
- Treat imported files, model files and model output as untrusted. Validate AI output against the schema; never
  execute it.
- Never log titles, channels, URLs, prompts, model output or other history content. Use synthetic fixtures only;
  never put real Takeout data in the repo, tests, docs or logs.

## Engineering
- Tests are required for parser, dedup/idempotency, DB migrations, analytics formulas, AI output validation and the
  no-network checks. Run `flutter analyze` and tests before declaring work done.
- Before adding a dependency: check maintenance, version compatibility, license, added Android permissions and
  any networking code; record it in docs/DEPENDENCIES.md. Prefer fewer dependencies.
- Keep the domain layer pure Dart; inference only via LocalInferenceEngine.
- Do not overwrite or delete existing user work or docs without approval. Do not commit unless asked.
```
