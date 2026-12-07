# Glossary

| Term | Meaning |
|---|---|
| **Watch event** | One record in Takeout watch history: YouTube recorded the video in history at a given instant. It does not imply the video was watched fully or for any duration. |
| **Video** | A distinct video, identified by `video_key`. One video can have many watch events. |
| **Unavailable video event** | A watch event with no recoverable video identity (e.g. "a video that has been removed"). |
| **Strong / weak identity** | Strong means a YouTube video ID is known. Weak means the identity was derived from title + channel because no ID was available. |
| **Event key** | A deterministic hash that identifies a watch event across imports (dedup). |
| **Import** | One user-initiated ingestion of a Takeout file, with provenance and counters. |
| **Analysis timezone** | The single IANA timezone used to bucket events into days, hours and months. |
| **Active day** | A local date with at least one watch event. |
| **Coverage** | The share of filtered events whose video has an effective topic. |
| **Tier 0 / 1 / 2** | Rules / local embeddings / local LLM classification. |
| **Effective classification** | The topic and tags after applying precedence: user > channel rule > LLM > embedding > rules. |
| **Insufficient evidence** | An explicit result meaning the classifier could not determine a topic. It is not an error. |
| **LocalInferenceEngine** | The Dart interface for on-device inference runtimes. |
| **Wrapped** | A story-style recap for a chosen period. |
| **Takeout** | Google's user data export service (takeout.google.com). |
| **SAF** | Storage Access Framework, Android's system document picker and URI grant mechanism. |
| **qa build type** | A build that is debuggable for instrumented tests but uses the release manifest (no INTERNET). |
