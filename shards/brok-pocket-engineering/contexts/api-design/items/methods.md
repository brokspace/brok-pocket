---
title: Use HTTP methods by their semantics
kind: fact
tags: [constraint, http]
---

GET reads and is safe (no side effects, cacheable). PUT replaces and DELETE removes; both are idempotent. PATCH
partially updates (JSON Merge Patch or a field mask). POST creates or runs a non-idempotent action. Never change
state on GET. Why: caches, proxies and retries rely on these semantics (RFC 9110, section 9).
