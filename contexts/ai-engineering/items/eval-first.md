---
title: Change prompts or models only against an evaluation set
kind: decision
tags: [convention, evaluation]
---

Keep a versioned set of real inputs with expected properties (cited source, refusal, format). Run it before and
after a prompt, model or retrieval change and report both numbers. Why: LLM regressions are silent.
