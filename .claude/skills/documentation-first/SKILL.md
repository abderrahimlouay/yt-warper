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
