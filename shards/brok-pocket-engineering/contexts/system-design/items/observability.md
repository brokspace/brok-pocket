---
title: Define SLOs and make the system observable
kind: fact
tags: [convention, operations]
---

Set SLOs on user-visible signals (latency, errors, availability) and alert on error-budget burn, not on causes.
Emit structured logs, RED or USE metrics and distributed traces with a propagated trace id. A design review asks:
how will we know it is broken, and how will we roll back?
