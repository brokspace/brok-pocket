---
title: Design for partial failure
kind: fact
tags: [constraint, reliability]
---

Every remote call has a timeout, bounded retries with exponential backoff and jitter, and only retries idempotent
operations. Add circuit breakers and bulkheads around dependencies, degrade gracefully, and shed load before
collapse. Remove single points of failure for components inside the SLO. Why: one slow dependency cascades.
