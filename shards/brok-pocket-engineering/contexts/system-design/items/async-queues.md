---
title: Use queues to decouple and absorb bursts, with idempotent consumers
kind: fact
tags: [convention, messaging]
---

Move slow or failure-prone work off the request path into a queue or log. Delivery is at least once, so consumers
are idempotent and keyed by message id; use a dead-letter queue with alerting, bounded retries with backoff, and
the transactional outbox to publish reliably. Monitor queue age, not just depth.
