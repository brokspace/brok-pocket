---
title: Model resources as nouns with stable identifiers
kind: decision
tags: [convention]
---

Use plural collection nouns and IDs: `/orders`, `/orders/{order_id}/items`. Keep nesting shallow (at most one
parent). Use opaque string IDs, not database sequence numbers. Name fields consistently (one case style, units in
names like `timeout_ms`, timestamps in RFC 3339 UTC). Actions that are not CRUD become a sub-resource or a custom
method (`POST /orders/{id}:cancel`, AIP-136).
