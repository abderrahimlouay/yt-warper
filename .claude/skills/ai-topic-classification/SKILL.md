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
