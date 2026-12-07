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
