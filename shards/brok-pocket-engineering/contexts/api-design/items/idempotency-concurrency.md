---
title: Make retries and concurrent updates safe
kind: fact
tags: [constraint, reliability]
---

Accept an `Idempotency-Key` on POSTs that create or charge and replay the stored response on a repeat. Use `ETag`
with `If-Match` for optimistic concurrency on updates and answer 412 on a mismatch. Long operations return 202 and
an operation resource to poll (AIP-151).
