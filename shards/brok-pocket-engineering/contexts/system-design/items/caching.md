---
title: Cache with an explicit invalidation and staleness budget
kind: fact
tags: [convention, performance]
---

State what is cached, the key, the TTL and the tolerated staleness. Prefer cache-aside with TTLs; invalidate or
version keys on writes. Guard against stampedes (request coalescing, jittered TTLs) and plan for a cold cache: the
database must survive a cache outage, or you need load shedding.
