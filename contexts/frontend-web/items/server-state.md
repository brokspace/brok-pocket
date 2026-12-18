---
title: Server state lives in a query cache, not in global stores
kind: decision
tags: [convention, frontend]
---

Data from APIs goes through a query cache (TanStack Query, SWR, Angular resource) with explicit keys and
invalidation. Global stores hold UI state only. Why: one source of truth for loading, errors and refetching.
