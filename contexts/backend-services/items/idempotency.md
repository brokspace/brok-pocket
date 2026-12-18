---
title: Writes that can be retried take an idempotency key
kind: fact
tags: [constraint, api, reliability]
---

POST endpoints that create money movements, orders or messages accept an `Idempotency-Key` header, store the key
with the response for at least 24 hours and return the stored response on a repeat. Why: clients, gateways and
queues retry; without a key a retry duplicates the effect.
