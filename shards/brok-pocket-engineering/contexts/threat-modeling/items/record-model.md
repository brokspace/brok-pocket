---
title: Keep the threat model next to the code
kind: decision
tags: [convention]
---

Store the diagram source, the threat table (threat, STRIDE category, element, rating, response, link) and
assumptions in the repository or the design doc, and link it from the ADR. Review it when a boundary, data class or
dependency changes. Why: a model in a slide deck is stale by the next sprint.
